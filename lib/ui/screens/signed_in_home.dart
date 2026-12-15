/// Home for a signed-in Resident: greeting, the big "Report a New Issue"
/// button, four shortcuts and the three most recent own reports. Guests keep
/// the original Home (see home_screen.dart).
library;

import 'package:flutter/material.dart';

import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../state/app_state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'report_detail_screen.dart';
import 'shell.dart';

const int _recentCount = 3;

class SignedInHome extends StatelessWidget {
  const SignedInHome({
    super.key,
    required this.onOpenCity,
    required this.onOpenMine,
    required this.onOpenSettings,
  });

  final VoidCallback onOpenCity;
  final VoidCallback onOpenMine;
  final VoidCallback onOpenSettings;

  String _greetingKey() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'home.goodMorning';
    if (hour < 18) return 'home.goodAfternoon';
    return 'home.goodEvening';
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user!;
    final reports = state.repository.myReports(user);
    final recent = reports.take(_recentCount).toList();
    return Scaffold(
      body: AppBackdrop(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.center,
              colors: [Color(0xFFBFDCFF), Color(0x00BFDCFF)],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 120),
              children: [
                _Header(
                  name: user.displayName,
                  hasUpdates: state.updatedCount > 0,
                  onBell: onOpenMine,
                  onAvatar: onOpenSettings,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        s.t(_greetingKey(), {'name': user.displayName}),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.waving_hand,
                      color: Color(0xFFF5B000),
                      size: 24,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  s.t('home.together'),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: Palette.textSecondary),
                ),
                const SizedBox(height: 20),
                _ReportButton(onTap: () => openNewReport(context)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Tile(
                      icon: Icons.location_on,
                      label: s.t('nav.city'),
                      onTap: onOpenCity,
                    ),
                    const SizedBox(width: 8),
                    _Tile(
                      icon: Icons.layers_outlined,
                      label: s.t('nav.mine'),
                      onTap: onOpenMine,
                    ),
                    const SizedBox(width: 8),
                    _Tile(
                      icon: Icons.bar_chart_rounded,
                      label: s.t('home.tileStats'),
                      onTap: () => _showStats(context, reports),
                    ),
                    const SizedBox(width: 8),
                    _Tile(
                      icon: Icons.event_note_outlined,
                      label: s.t('home.tileUpdates'),
                      onTap: onOpenMine,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        s.t('home.recent'),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    TextButton(
                      onPressed: onOpenMine,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(s.t('home.viewAll')),
                          const Icon(Icons.chevron_right, size: 20),
                        ],
                      ),
                    ),
                  ],
                ),
                if (recent.isEmpty)
                  EmptyState(text: s.t('mine.empty'))
                else
                  for (final r in recent) _RecentRow(report: r),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Counts from the Resident's own reports only.
  void _showStats(BuildContext context, List<Report> reports) {
    final s = AppScope.read(context).strings;
    final active = reports.where((r) => !isFinal(r.status)).length;
    final resolved = reports
        .where((r) => r.status == ReportStatus.resolved)
        .length;
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.t('home.statsTitle'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              _StatLine(label: s.t('home.statsTotal'), value: reports.length),
              _StatLine(label: s.t('home.statsActive'), value: active),
              _StatLine(label: s.t('home.statsResolved'), value: resolved),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatLine extends StatelessWidget {
  const _StatLine({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(
          '$value',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 18,
            color: Palette.blue,
          ),
        ),
      ],
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({
    required this.name,
    required this.hasUpdates,
    required this.onBell,
    required this.onAvatar,
  });

  final String name;
  final bool hasUpdates;
  final VoidCallback onBell;
  final VoidCallback onAvatar;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    return Row(
      children: [
        Semantics(
          button: true,
          label: s.t('home.tileUpdates'),
          onTap: onBell,
          child: ExcludeSemantics(
            child: _RoundButton(
              onTap: onBell,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none,
                    color: Palette.blue,
                    size: 28,
                  ),
                  if (hasUpdates)
                    const PositionedDirectional(
                      end: 0,
                      top: 0,
                      child: CircleAvatar(
                        radius: 5,
                        backgroundColor: Palette.error,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            children: [
              const AppLogo(size: 44),
              Text(
                s.t('app.name'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
        ),
        Semantics(
          button: true,
          label: s.t('nav.settings'),
          onTap: onAvatar,
          child: ExcludeSemantics(
            child: _RoundButton(
              onTap: onAvatar,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Palette.blue,
                child: Text(
                  initial,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A round white button with a 52dp touch target.
class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    elevation: 2,
    shape: const CircleBorder(),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: SizedBox(width: 52, height: 52, child: Center(child: child)),
    ),
  );
}

class _ReportButton extends StatelessWidget {
  const _ReportButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final label = s.t('home.reportNew');
    return Semantics(
      button: true,
      label: label,
      onTap: onTap,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: onTap,
            child: Ink(
              height: 84,
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                gradient: Palette.primary,
                borderRadius: BorderRadius.circular(28),
                boxShadow: const [
                  BoxShadow(
                    color: Palette.shadow,
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Palette.blue, size: 34),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.construction,
                    color: Colors.white70,
                    size: 38,
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.chevron_right, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Semantics(
      button: true,
      label: label,
      onTap: onTap,
      child: ExcludeSemantics(
        child: AppCard(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 4,
            vertical: 14,
          ),
          onTap: onTap,
          child: Column(
            children: [
              Icon(icon, color: Palette.blue, size: 30),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Palette.text,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _RecentRow extends StatelessWidget {
  const _RecentRow({required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return AppCard(
      padding: const EdgeInsetsDirectional.all(10),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ReportDetailScreen(reportId: report.id),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, box) => Row(
          children: [
            PhotoTile(photo: report.photos.first, size: 64),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.category(report.category),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: Palette.textSecondary,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          userText(report.streetOrArea),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${reportLabel(report.id)} · ${s.date(report.submittedAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // The status column may take at most 40% of the row, so the text
            // beside it always keeps room on a narrow phone.
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: box.maxWidth * 0.4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  StatusChip(report.status),
                  if (report.duplicateCount > 0) ...[
                    const SizedBox(height: 6),
                    Text(
                      report.duplicateCount == 1
                          ? s.t('dup.one')
                          : s.t('dup.many', {'n': report.duplicateCount}),
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        color: Palette.blue,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
