/// SCR-12 Operator Reports (MK-06), SCR-13 Operator Report Detail (MK-07)
/// and SCR-14 Update Status (MK-08): FR-43 to FR-51 and FR-70.
library;

import 'package:flutter/material.dart';

import '../../data/report_gateway.dart';
import '../../data/report_repository.dart';
import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../state/app_state.dart';
import '../priority_widgets.dart';
import '../theme.dart';
import '../widgets.dart';
import 'report_detail_screen.dart';

class OperatorReportsScreen extends StatelessWidget {
  const OperatorReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) return const SizedBox.shrink(); // signed out
    final groups = state.repository.issuesByPriority(user);
    return PageShell(
      title: s.t('nav.operator'),
      showBack: false,
      actions: [
        SecondaryButton(
          compact: true,
          icon: Icons.refresh,
          label: s.t('common.refresh'),
          onPressed: state.reportsChanged,
        ),
      ],
      children: [
        if (groups.isEmpty)
          EmptyState(text: s.t('op.empty'))
        else
          InfoBox(text: s.t('op.priorityHint'), icon: Icons.priority_high),
        for (final g in groups)
          AppCard(
            padding: const EdgeInsetsDirectional.all(12),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    OperatorReportDetailScreen(reportId: g.original.id),
              ),
            ),
            child: Row(
              children: [
                PhotoTile(photo: g.original.photos.first, size: 64),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.category(g.original.category),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${userText(g.original.locationText ?? g.original.streetOrArea)} · '
                        '${s.date(g.original.submittedAt)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        children: [
                          StatusChip(g.original.status),
                          PriorityBadge(group: g),
                          if (g.original.hidden)
                            const Icon(
                              Icons.visibility_off_outlined,
                              size: 20,
                              color: Palette.textSecondary,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Palette.outline),
              ],
            ),
          ),
      ],
    );
  }
}

class OperatorReportDetailScreen extends StatefulWidget {
  const OperatorReportDetailScreen({super.key, required this.reportId});
  final String reportId;

  @override
  State<OperatorReportDetailScreen> createState() =>
      _OperatorReportDetailScreenState();
}

class _OperatorReportDetailScreenState
    extends State<OperatorReportDetailScreen> {
  /// The version the Operator has seen on this screen (FR-50). Captured
  /// when the screen opens and again after the Operator's own changes.
  int? _seenVersion;

  Future<void> _openUpdate(Report report) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UpdateStatusScreen(
          reportId: report.id,
          seenVersion: _seenVersion ?? report.version,
        ),
      ),
    );
    // Back on this screen the Operator sees the current state again.
    if (mounted) setState(() => _seenVersion = null);
  }

  Future<void> _hideOrShow(BuildContext context, Report report) async {
    final state = AppScope.read(context);
    final s = state.strings;
    String? reason;
    if (!report.hidden) {
      reason = await showDialog<String>(
        context: context,
        builder: (_) => const HideReasonDialog(),
      );
      if (reason == null) return;
    }
    try {
      final updated = await state.gateway.setHidden(
        state.user!,
        report.id,
        hidden: !report.hidden,
        reason: reason,
      );
      _seenVersion = updated.version; // the Operator's own change
    } on RepoException {
      if (context.mounted) showMessage(context, s.t('common.notAllowed'));
    } on GatewayOfflineException {
      if (context.mounted) showMessage(context, s.t('common.offline'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) return const SizedBox.shrink(); // signed out
    // FR-45: opening the report changes nothing about it.
    final report = state.repository.reportFor(user, widget.reportId);
    _seenVersion ??= report.version;
    final ai = report.ai;
    return PageShell(
      title: s.t('detail.title'),
      children: [
        IssueSummaryCard(
          report: report,
          onOpen: (id) => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => OperatorReportDetailScreen(reportId: id),
            ),
          ),
        ),
        ReportPhotos(report: report),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailRow(
                icon: Icons.category_outlined,
                label: s.t('detail.category'),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(s.category(report.category)),
                    if (ai.accepted)
                      Chip(
                        visualDensity: VisualDensity.compact,
                        avatar: const Icon(Icons.auto_awesome, size: 16),
                        label: Text(s.t('op.aiSuggested')),
                      ),
                  ],
                ),
              ),
              DetailRow(
                icon: Icons.auto_awesome_outlined,
                label: s.t('ai.title'),
                value: ai.suggested == null
                    ? s.t('op.aiNone')
                    : s.t('op.aiWas', {'cat': s.category(ai.suggested!)}),
              ),
              DetailRow(
                icon: Icons.person_outline,
                label: s.t('op.reportedBy'),
                value: userText(report.ownerName), // FR-44: display name only
              ),
              LocationRows(report: report, operator: true),
              DetailRow(
                icon: Icons.notes,
                label: s.t('detail.description'),
                value: report.description.isEmpty
                    ? s.t('detail.noDescription')
                    : userText(report.description),
              ),
              DetailRow(
                icon: Icons.flag_outlined,
                label: s.t('detail.status'),
                child: StatusChip(report.status),
              ),
              DetailRow(
                icon: Icons.public,
                label: s.t('op.public'),
                value: report.hidden ? s.t('common.no') : s.t('common.yes'),
              ),
            ],
          ),
        ),
        if (isFinal(report.status))
          InfoBox(text: s.t('op.final'), icon: Icons.lock_outline)
        else
          PrimaryButton(
            label: s.t('op.update'),
            icon: Icons.edit_note,
            onPressed: () => _openUpdate(report),
          ),
        const SizedBox(height: 10),
        SecondaryButton(
          icon: report.hidden
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          label: report.hidden ? s.t('op.show') : s.t('op.hide'),
          onPressed: () => _hideOrShow(context, report),
        ),
        const SizedBox(height: 8),
        SectionLabel(s.t('detail.history')),
        HistoryList(report: report),
      ],
    );
  }
}

class HideReasonDialog extends StatefulWidget {
  const HideReasonDialog({super.key});

  @override
  State<HideReasonDialog> createState() => _HideReasonDialogState();
}

class _HideReasonDialogState extends State<HideReasonDialog> {
  final _reason = TextEditingController();
  bool _empty = false;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return AlertDialog(
      title: Text(s.t('op.hide')),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _reason,
            maxLength: maxTextLength,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: s.t('op.hideReason'),
              hintText: s.t('op.hideReasonHint'),
            ),
          ),
          if (_empty) FieldError(s.t('op.reasonRequired')),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.t('common.cancel')),
        ),
        FilledButton(
          onPressed: () {
            if (!hasText(_reason.text)) {
              setState(() => _empty = true);
              return;
            }
            Navigator.pop(context, _reason.text.trim());
          },
          child: Text(s.t('common.save')),
        ),
      ],
    );
  }
}

class UpdateStatusScreen extends StatefulWidget {
  const UpdateStatusScreen({
    super.key,
    required this.reportId,
    required this.seenVersion,
  });

  final String reportId;

  /// The version the Operator saw when opening the report (FR-50).
  final int seenVersion;

  @override
  State<UpdateStatusScreen> createState() => _UpdateStatusScreenState();
}

class _UpdateStatusScreenState extends State<UpdateStatusScreen> {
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

  bool _saving = false;

  Future<void> _save() async {
    if (_saving) return;
    final state = AppScope.read(context);
    final s = state.strings;
    if (_next == null) {
      setState(() => _error = s.t('upd.chooseNext'));
      return;
    }
    if (_next == ReportStatus.rejected && !hasText(_reason.text)) {
      setState(() => _error = s.t('op.reasonRequired'));
      return;
    }
    setState(() => _saving = true);
    try {
      await state.gateway.changeStatus(
        state.user!,
        widget.reportId,
        seenVersion: widget.seenVersion,
        to: _next!,
        note: _note.text,
        reason: _reason.text,
      );
      if (!mounted) return;
      showMessage(context, s.t('op.saved'));
      Navigator.pop(context);
    } on RepoException catch (e) {
      if (!mounted) return;
      final message = e.error == RepoError.staleReport
          ? s.t('op.stale')
          : s.t('common.notAllowed');
      showMessage(context, message);
      state.reportsChanged();
      Navigator.pop(context); // back to the report's current state
    } on GatewayOfflineException {
      if (!mounted) return;
      showMessage(context, s.t('common.offline'));
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) return const SizedBox.shrink(); // signed out
    final report = state.repository.reportFor(user, widget.reportId);
    final options = nextStatuses(report.status);
    return PageShell(
      title: s.t('upd.title'),
      children: [
        SectionLabel(s.t('upd.current')),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusChip(report.status),
        ),
        SectionLabel(s.t('upd.next')),
        RadioGroup<ReportStatus>(
          groupValue: _next,
          onChanged: (v) => setState(() {
            _next = v;
            _error = null;
          }),
          child: Column(
            children: [
              for (final option in options)
                AppCard(
                  padding: EdgeInsetsDirectional.zero,
                  child: RadioListTile<ReportStatus>(
                    value: option,
                    title: Text(s.status(option)),
                  ),
                ),
            ],
          ),
        ),
        SectionLabel(s.t('upd.note')),
        TextField(
          controller: _note,
          maxLength: maxTextLength,
          maxLines: 3,
          minLines: 2,
        ),
        if (_next == ReportStatus.rejected) ...[
          SectionLabel(s.t('upd.reason')),
          TextField(
            controller: _reason,
            maxLength: maxTextLength,
            maxLines: 3,
            minLines: 2,
          ),
        ],
        if (_error != null) FieldError(_error!),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: s.t('common.cancel'),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: PrimaryButton(label: s.t('common.save'), onPressed: _save),
            ),
          ],
        ),
      ],
    );
  }
}
