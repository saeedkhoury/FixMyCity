/// Pieces of the reporting flow: the AI panel on the form, SCR-07 AI
/// Explanation (MK-15), SCR-08 Set Location (MK-16) and SCR-10 Report
/// Submitted (MK-17).
library;

import 'package:flutter/material.dart';

import '../../data/report_repository.dart';
import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../state/app_state.dart';
import '../../state/new_report_controller.dart';
import '../theme.dart';
import '../widgets.dart';
import 'report_detail_screen.dart';

class AddPhotoSlot extends StatelessWidget {
  const AddPhotoSlot({
    super.key,
    required this.label,
    required this.showLabel,
    required this.onTap,
  });

  final String label;
  final bool showLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: CustomPaint(
          painter: _DashedBorder(),
          child: Center(
            // The tile is a fixed square: with large text the content scales
            // down to fit instead of overflowing.
            child: ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        showLabel ? Icons.photo_camera_outlined : Icons.add,
                        color: Palette.blue,
                      ),
                      if (showLabel)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(top: 4),
                          child: Text(
                            '+ $label',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Palette.blue,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorder extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Palette.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(14),
    );
    final path = Path()..addRRect(rect);
    for (final metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += 10) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Shows the AI state above the category field (FR-25 to FR-29). No
/// confidence value is ever shown (FR-25).
class AiPanel extends StatelessWidget {
  const AiPanel({super.key, required this.form});
  final NewReportController form;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    if (form.photos.isEmpty) return const SizedBox.shrink();
    if (!state.aiEnabled) return InfoBox(text: s.t('new.aiOff'));
    final retry = form.canRetryAi
        ? Align(
            alignment: AlignmentDirectional.centerStart,
            child: SecondaryButton(
              compact: true,
              icon: Icons.refresh,
              label: s.t('common.retry'),
              onPressed: form.retryAi,
            ),
          )
        : null;
    switch (form.aiPhase) {
      case AiPhase.running:
        return AppCard(
          color: Palette.tint,
          child: Row(
            children: [
              const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(s.t('new.aiRunning'))),
            ],
          ),
        );
      case AiPhase.suggested:
        return _SuggestionCard(form: form);
      case AiPhase.none:
        return Column(
          children: [
            InfoBox(text: s.t('new.noAi')),
            ?retry,
            const SizedBox(height: 8),
          ],
        );
      case AiPhase.idle:
        return retry == null
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 8),
                child: retry,
              );
    }
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({required this.form});
  final NewReportController form;

  /// "Choose another": the Resident picks any of the six categories.
  Future<void> _chooseAnother(BuildContext context) async {
    final s = AppScope.read(context).strings;
    final picked = await showModalBottomSheet<ReportCategory>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final c in ReportCategory.values)
              ListTile(
                leading: Icon(categoryIcon(c), color: Palette.blue),
                title: Text(s.category(c)),
                onTap: () => Navigator.pop(context, c),
              ),
          ],
        ),
      ),
    );
    if (picked != null) form.selectCategory(picked);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final suggestion = form.suggestion!;
    final accepted = form.categoryFromAi && form.category == suggestion;
    final manualChoice = form.category != null && !accepted;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: Palette.tint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.auto_awesome, size: 16, color: Palette.blue),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    s.t('new.aiSuggestion'),
                    style: const TextStyle(
                      color: Palette.blue,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (manualChoice)
            Text(s.t('new.aiSeparate', {'cat': s.category(suggestion)}))
          else
            Row(
              children: [
                Icon(categoryIcon(suggestion), color: Palette.blue),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    s.category(suggestion),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (accepted) ...[
                  const SizedBox(width: 8),
                  const Icon(Icons.check_circle, color: Color(0xFF1B6B3A)),
                ],
              ],
            ),
          // FR-26: once the Resident has chosen a category, the suggestion is
          // only shown; it offers no button that would replace the choice.
          if (!accepted && !manualChoice) ...[
            const SizedBox(height: 10),
            // Side by side normally; stacked when large text would squeeze
            // the labels.
            if (MediaQuery.textScalerOf(context).scale(1) > 1.25)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PrimaryButton(
                    label: s.t('new.accept'),
                    onPressed: form.acceptSuggestion,
                  ),
                  const SizedBox(height: 10),
                  SecondaryButton(
                    label: s.t('new.chooseAnother'),
                    onPressed: () => _chooseAnother(context),
                  ),
                ],
              )
            else
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: s.t('new.accept'),
                      onPressed: form.acceptSuggestion,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SecondaryButton(
                      label: s.t('new.chooseAnother'),
                      onPressed: () => _chooseAnother(context),
                    ),
                  ),
                ],
              ),
          ],
          const SizedBox(height: 8),
          Text(
            s.t('new.suggestionOnly'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// SCR-07: returns true for Accept and false for Decline (FR-23).
class AiExplanationScreen extends StatelessWidget {
  const AiExplanationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return PopScope(
      canPop: false,
      child: PageShell(
        title: s.t('ai.title'),
        showBack: false,
        centerTitle: true,
        children: [
          const SizedBox(height: 12),
          const Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.white,
              child: Text(
                'AI',
                style: TextStyle(
                  color: Palette.blue,
                  fontWeight: FontWeight.w800,
                  fontSize: 26,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              s.t('ai.heading'),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final key in const ['ai.p1', 'ai.p2', 'ai.p3'])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 10),
                    child: Text(s.t(key)),
                  ),
              ],
            ),
          ),
          InfoBox(text: s.t('ai.demo')),
          PrimaryButton(
            label: s.t('ai.accept'),
            onPressed: () => Navigator.pop(context, true),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            label: s.t('ai.decline'),
            onPressed: () => Navigator.pop(context, false),
          ),
        ],
      ),
    );
  }
}

/// SCR-08: typed location; empty text is refused (FR-15).
class SetLocationScreen extends StatefulWidget {
  const SetLocationScreen({super.key, this.initial});
  final String? initial;

  @override
  State<SetLocationScreen> createState() => _SetLocationScreenState();
}

class _SetLocationScreenState extends State<SetLocationScreen> {
  late final _text = TextEditingController(text: widget.initial ?? '');
  bool _empty = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!hasText(_text.text)) {
      setState(() => _empty = true);
      return;
    }
    Navigator.pop(context, _text.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return PageShell(
      title: s.t('loc.title'),
      children: [
        SectionLabel(s.t('new.location')),
        Text(s.t('loc.guide'), style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 10),
        TextField(
          controller: _text,
          autofocus: true,
          maxLength: maxLocationLength,
          maxLines: 2,
          minLines: 1,
          onSubmitted: (_) => _confirm(),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.place_outlined),
            hintText: s.t('loc.hint'),
          ),
        ),
        if (_empty) FieldError(s.t('loc.empty')),
        const SizedBox(height: 20),
        PrimaryButton(label: s.t('loc.confirm'), onPressed: _confirm),
        const SizedBox(height: 10),
        SecondaryButton(
          label: s.t('common.cancel'),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}

/// SCR-10: confirms the stored report (FR-18).
class ReportSubmittedScreen extends StatelessWidget {
  const ReportSubmittedScreen({super.key, required this.reportId});
  final String reportId;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) return const SizedBox.shrink(); // signed out
    final Report report;
    try {
      report = state.repository.reportFor(user, reportId);
    } on RepoException {
      // The list is being reloaded; show progress, not an error.
      return const Center(child: CircularProgressIndicator());
    }
    return PageShell(
      title: s.t('done.title'),
      showBack: false,
      centerTitle: true,
      children: [
        const SizedBox(height: 24),
        Center(
          child: Container(
            width: 112,
            height: 112,
            decoration: const BoxDecoration(
              color: Palette.tint,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  gradient: Palette.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 42),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            report.isDuplicate ? s.t('dup.addedTitle') : s.t('done.heading'),
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 16),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                reportLabel(report.id),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                s.category(report.category),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                s.t('done.submittedAt', {
                  'date': s.dateTime(report.submittedAt),
                }),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              StatusChip(report.status),
            ],
          ),
        ),
        if (report.isDuplicate)
          AppCard(
            color: Palette.tint,
            child: Row(
              children: [
                const Icon(Icons.link, color: Palette.blue),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${s.t('dup.addedBody')}\n'
                    '${s.t('dup.originalLabel')}: ${report.duplicateOf}\n'
                    '${s.t('dup.updatesNote')}',
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: s.t('done.view'),
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => ReportDetailScreen(reportId: report.id),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SecondaryButton(
          label: s.t('common.done'),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
