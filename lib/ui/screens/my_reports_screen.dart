/// SCR-05 My Reports (MK-02): own reports, newest first, with "Updated"
/// markers (FR-34, FR-36, FR-37). A Guest is asked to sign in (FR-65).
library;

import 'package:flutter/material.dart';

import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../state/app_state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'auth_screens.dart';
import 'report_detail_screen.dart';
import 'shell.dart';
import '../glass_button.dart';

class MyReportsScreen extends StatefulWidget {
  const MyReportsScreen({super.key});

  @override
  State<MyReportsScreen> createState() => _MyReportsScreenState();
}

enum _Filter { all, active, resolved }

class _MyReportsScreenState extends State<MyReportsScreen> {
  _Filter _filter = _Filter.all;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    return PageShell(
      title: s.t('nav.mine'),
      showBack: false,
      actions: [
        if (state.isResident)
          SecondaryButton(
            compact: true,
            icon: Icons.refresh,
            label: s.t('common.refresh'),
            onPressed: state.reportsChanged,
          ),
      ],
      children: state.isResident
          ? _ownReports(context, state)
          : [_guestPrompt(context, state)],
    );
  }

  Widget _guestPrompt(BuildContext context, AppState state) {
    final s = state.strings;
    void push(Widget screen) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => screen));
    return EmptyState(
      text: s.t('mine.guest'),
      action: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PrimaryButton(
            label: s.t('common.signIn'),
            onPressed: () => push(const SignInScreen()),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            label: s.t('common.createAccount'),
            onPressed: () => push(const CreateAccountScreen()),
          ),
        ],
      ),
    );
  }

  List<Widget> _ownReports(BuildContext context, AppState state) {
    final s = state.strings;
    final reports = state.repository.myReports(state.user!);
    if (reports.isEmpty) {
      return [
        EmptyState(
          text: s.t('mine.empty'),
          action: PrimaryButton(
            label: s.t('mine.newReport'),
            icon: Icons.add,
            onPressed: () => openNewReport(context),
          ),
        ),
      ];
    }
    bool isActive(Report r) => !isFinal(r.status);
    final active = reports.where(isActive).length;
    final resolved = reports
        .where((r) => r.status == ReportStatus.resolved)
        .length;
    final shown = switch (_filter) {
      _Filter.all => reports,
      _Filter.active => reports.where(isActive).toList(),
      _Filter.resolved =>
        reports.where((r) => r.status == ReportStatus.resolved).toList(),
    };
    String label(String key, int n) => s.t(key, {'n': n});
    return [
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final (f, text) in [
            (_Filter.all, label('mine.filterAll', reports.length)),
            (_Filter.active, label('mine.filterActive', active)),
            (_Filter.resolved, label('mine.filterResolved', resolved)),
          ])
            GlassPill(
              label: text,
              selected: _filter == f,
              onSelected: () => setState(() => _filter = f),
            ),
        ],
      ),
      const SizedBox(height: 10),
      for (final r in shown) _ReportRow(report: r),
    ];
  }
}

class _ReportRow extends StatelessWidget {
  const _ReportRow({required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final updated = state.isUpdated(report);
    return AppCard(
      padding: const EdgeInsetsDirectional.all(12),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ReportDetailScreen(reportId: report.id),
        ),
      ),
      child: Row(
        children: [
          PhotoTile(photo: report.photos.first, size: 64),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.category(report.category),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  reportLabel(report.id),
                  style: const TextStyle(
                    color: Palette.blue,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
                Text(
                  s.t('mine.submittedOn', {'date': s.date(report.submittedAt)}),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    StatusChip(report.status),
                    if (report.duplicateCount > 0)
                      Text(
                        report.duplicateCount == 1
                            ? s.t('dup.one')
                            : s.t('dup.many', {'n': report.duplicateCount}),
                        style: const TextStyle(
                          color: Palette.blue,
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                        ),
                      ),
                    if (updated) const _UpdatedMarker(),
                  ],
                ),
                if (followedStatus(report) case final status?)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 6),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          s.t('detail.originalReport'),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        StatusChip(status),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Palette.outline),
        ],
      ),
    );
  }
}

class _UpdatedMarker extends StatelessWidget {
  const _UpdatedMarker();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      gradient: Palette.primary,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Decorative: the text beside it carries the meaning.
        const Icon(
          Icons.notifications_active_outlined,
          color: Colors.white,
          size: 14,
        ),
        const SizedBox(width: 4),
        Text(
          AppScope.of(context).strings.t('mine.updated'),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
        ),
      ],
    ),
  );
}
