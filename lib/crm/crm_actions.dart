/// What an Operator can do to a report: update its status, hide or show it,
/// link it to an original or unlink it. Each action goes through the
/// gateway, so the resident app sees the change at once.
library;

import 'package:flutter/material.dart';

import '../data/report_gateway.dart';
import '../data/report_repository.dart';
import '../domain/models.dart';
import '../domain/rules.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/screens/operator_screens.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import '../ui/glass_button.dart';

/// Runs [action], turning the known failures into a message.
Future<bool> _guard(
  BuildContext context,
  Future<void> Function() action,
) async {
  final s = AppScope.read(context).strings;
  try {
    await action();
    return true;
  } on RepoException catch (e) {
    if (context.mounted) {
      showMessage(
        context,
        e.error == RepoError.staleReport
            ? s.t('op.stale')
            : s.t('common.notAllowed'),
      );
    }
  } on GatewayOfflineException {
    if (context.mounted) showMessage(context, s.t('common.offline'));
  }
  return false;
}

/// Chooses the next status, with a note (and a reason for Rejected).
/// [seenVersion] is the version the Operator saw when the page opened
/// (FR-50); the server refuses the change if the report moved on since.
/// Returns the saved report, or null when nothing was saved.
Future<Report?> showStatusDialog(
  BuildContext context,
  Report report, {
  int? seenVersion,
}) async {
  final state = AppScope.read(context);
  final s = state.strings;
  final options = nextStatuses(report.status);
  if (options.isEmpty) {
    showMessage(context, s.t('op.final'));
    return null;
  }
  final result = await showDialog<_StatusChoice>(
    context: context,
    builder: (_) => _StatusDialog(options: options, strings: s),
  );
  if (result == null || !context.mounted) return null;
  Report? saved;
  final ok = await _guard(context, () async {
    saved = await state.gateway.changeStatus(
      state.user!,
      report.id,
      seenVersion: seenVersion ?? report.version,
      to: result.status,
      note: result.note,
      reason: result.reason,
    );
  });
  if (ok && context.mounted) showMessage(context, s.t('op.saved'));
  return saved;
}

class _StatusChoice {
  const _StatusChoice(this.status, this.note, this.reason);
  final ReportStatus status;
  final String note;
  final String reason;
}

class _StatusDialog extends StatefulWidget {
  const _StatusDialog({required this.options, required this.strings});
  final List<ReportStatus> options;
  final Strings strings;

  @override
  State<_StatusDialog> createState() => _StatusDialogState();
}

class _StatusDialogState extends State<_StatusDialog> {
  final _note = TextEditingController();
  final _reason = TextEditingController();
  ReportStatus? _next;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    return AlertDialog(
      title: Text(s.t('op.update')),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.t('crm.nextStatus')),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final o in widget.options)
                    GlassPill(
                      label: s.status(o),
                      selected: _next == o,
                      onSelected: () => setState(() {
                        _next = o;
                        _error = null;
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _note,
                maxLength: maxTextLength,
                maxLines: 2,
                decoration: InputDecoration(labelText: s.t('upd.note')),
              ),
              if (_next == ReportStatus.rejected)
                TextField(
                  controller: _reason,
                  maxLength: maxTextLength,
                  maxLines: 2,
                  decoration: InputDecoration(labelText: s.t('upd.reason')),
                ),
              if (_error != null) FieldError(_error!),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.t('common.cancel')),
        ),
        FilledButton(
          onPressed: () {
            final next = _next;
            if (next == null) {
              setState(() => _error = s.t('upd.chooseNext'));
              return;
            }
            if (next == ReportStatus.rejected && !hasText(_reason.text)) {
              setState(() => _error = s.t('op.reasonRequired'));
              return;
            }
            Navigator.pop(
              context,
              _StatusChoice(next, _note.text, _reason.text),
            );
          },
          child: Text(s.t('common.save')),
        ),
      ],
    );
  }
}

/// FR-70: hide from or show in City Reports.
Future<void> hideOrShow(BuildContext context, Report report) async {
  final state = AppScope.read(context);
  String? reason;
  if (!report.hidden) {
    reason = await showDialog<String>(
      context: context,
      builder: (_) => const HideReasonDialog(),
    );
    if (reason == null || !context.mounted) return;
  }
  await _guard(context, () async {
    await state.gateway.setHidden(
      state.user!,
      report.id,
      hidden: !report.hidden,
      reason: reason,
    );
  });
}

/// "Link #FM-1061 as a duplicate of #FM-1042?" with what will change.
Future<bool> confirmLink(
  BuildContext context, {
  required List<Report> reports,
  required Report original,
}) async {
  final state = AppScope.read(context);
  final s = state.strings;
  final before = original.duplicateCount;
  final after = before + reports.length;
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialog) => _ConfirmDialog(
      icon: Icons.link,
      title: reports.length == 1
          ? s.t('crm.linkTitle')
          : s.t('crm.linkTitleMany', {'n': reports.length}),
      question: s.t('crm.linkQuestion', {
        'ids': reports.map((r) => reportLabel(r.id)).join(', '),
        'orig': reportLabel(original.id),
      }),
      effects: [
        s.t('crm.linkEffect1'),
        s.t('crm.linkEffect2', {'id': reportLabel(original.id), 'n': after}),
        s.t('crm.linkEffect3', {'n': after + 1}),
      ],
      confirmLabel: s.t('crm.confirmLink'),
      confirmColor: Palette.blue,
      strings: s,
    ),
  );
  if (ok != true || !context.mounted) return false;
  return _guard(context, () async {
    for (final r in reports) {
      await state.gateway.linkDuplicate(
        state.user!,
        r.id,
        originalId: original.id,
      );
    }
  });
}

/// "Unlink #FM-1061 from #FM-1042?" with what will change.
Future<bool> confirmUnlink(
  BuildContext context, {
  required List<Report> reports,
  required Report original,
}) async {
  final state = AppScope.read(context);
  final s = state.strings;
  final after = (original.duplicateCount - reports.length).clamp(0, 9999);
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialog) => _ConfirmDialog(
      icon: Icons.link_off,
      title: s.t('crm.unlinkTitle'),
      question: s.t('crm.unlinkQuestion', {
        'ids': reports.map((r) => reportLabel(r.id)).join(', '),
        'orig': reportLabel(original.id),
      }),
      effects: [
        s.t('crm.unlinkEffect1'),
        s.t('crm.linkEffect2', {'id': reportLabel(original.id), 'n': after}),
        s.t('crm.linkEffect3', {'n': after + 1}),
      ],
      confirmLabel: s.t('crm.confirmUnlink'),
      confirmColor: Palette.error,
      warning: true,
      strings: s,
    ),
  );
  if (ok != true || !context.mounted) return false;
  return _guard(context, () async {
    for (final r in reports) {
      await state.gateway.unlinkDuplicate(state.user!, r.id);
    }
  });
}

class _ConfirmDialog extends StatelessWidget {
  const _ConfirmDialog({
    required this.icon,
    required this.title,
    required this.question,
    required this.effects,
    required this.confirmLabel,
    required this.confirmColor,
    required this.strings,
    this.warning = false,
  });

  final IconData icon;
  final String title;
  final String question;
  final List<String> effects;
  final String confirmLabel;
  final Color confirmColor;
  final Strings strings;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final s = strings;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: IconButton(
                  tooltip: s.t('common.cancel'),
                  onPressed: () => Navigator.pop(context, false),
                  icon: const Icon(Icons.close),
                ),
              ),
              Icon(icon, size: 40, color: confirmColor),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(question, textAlign: TextAlign.center),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsetsDirectional.all(14),
                decoration: BoxDecoration(
                  color: warning ? const Color(0xFFFFF1D6) : Palette.tint,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.t('crm.afterLinking'),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    for (final e in effects) Text('•  $e'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text(s.t('common.cancel')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: confirmColor,
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(confirmLabel),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Picks the original a report should be linked to.
Future<Report?> pickOriginal(
  BuildContext context, {
  required Report report,
  required List<Report> all,
}) {
  final s = AppScope.read(context).strings;
  final roots =
      [
        for (final o in all)
          if (o.id != report.id && !o.isDuplicate) o,
      ]..sort(
        (a, b) => (a.category == report.category ? 0 : 1).compareTo(
          b.category == report.category ? 0 : 1,
        ),
      );
  return showDialog<Report>(
    context: context,
    builder: (dialog) => SimpleDialog(
      title: Text(s.t('crm.pickOriginal')),
      children: [
        for (final o in roots)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialog, o),
            child: Text(
              '${reportLabel(o.id)} · ${s.category(o.category)} · '
              '${userText(o.streetOrArea)}',
            ),
          ),
      ],
    ),
  );
}
