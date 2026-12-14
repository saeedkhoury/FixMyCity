/// The bottom bar follows the account's role (PRD 10.1, Navigation):
/// Guest and Resident: Home, City Reports, + New, My Reports, Settings.
/// Operator: Operator Reports, City Reports, Settings.
library;

import 'package:flutter/material.dart';

import '../../domain/models.dart';
import '../../state/app_state.dart';
import '../glass_nav_bar.dart';
import '../sync_notice.dart';
import '../theme.dart';
import 'auth_screens.dart';
import 'city_reports_screen.dart';
import 'home_screen.dart';
import 'my_reports_screen.dart';
import 'new_report_screen.dart';
import 'operator_screens.dart';
import 'settings_screen.dart';

/// FR-66: a Guest goes to Sign In first; a Resident opens New Report.
Future<void> openNewReport(BuildContext context) async {
  final state = AppScope.read(context);
  if (state.isOperator) return;
  final route = state.isGuest
      ? MaterialPageRoute<void>(
          builder: (_) =>
              const SignInScreen(afterSignIn: AfterSignIn.newReport),
        )
      : MaterialPageRoute<void>(builder: (_) => const NewReportScreen());
  await Navigator.of(context).push(route);
}

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;
  UserRole? _lastRole;

  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final role = state.user?.role;
    if (role != _lastRole) {
      // Operators start on their list; signing out returns to Home (FR-03).
      if (role == UserRole.operator || role == null) _index = 0;
      _lastRole = role;
    }
    return state.isOperator ? _operator(state) : _public(state);
  }

  Widget _operator(AppState state) {
    final pages = [
      const OperatorReportsScreen(),
      const CityReportsScreen(),
      const SettingsScreen(),
    ];
    final s = state.strings;
    final index = _index.clamp(0, pages.length - 1);
    return Scaffold(
      extendBody: true,
      body: SyncNoticeFrame(
        child: IndexedStack(index: index, children: pages),
      ),
      bottomNavigationBar: GlassNavBar(
        selectedSlot: index,
        onSlotSelected: _select,
        slots: [
          _NavItem(
            icon: Icons.assignment_outlined,
            label: s.t('nav.operator'),
            selected: index == 0,
            onTap: () => _select(0),
          ),
          _NavItem(
            icon: Icons.location_city_outlined,
            label: s.t('nav.city'),
            selected: index == 1,
            onTap: () => _select(1),
          ),
          _NavItem(
            icon: Icons.settings_outlined,
            label: s.t('nav.settings'),
            selected: index == 2,
            onTap: () => _select(2),
          ),
        ],
      ),
    );
  }

  Widget _public(AppState state) {
    final pages = [
      HomeScreen(
        onOpenCity: () => _select(1),
        onOpenMine: () => _select(2),
        onOpenSettings: () => _select(3),
      ),
      const CityReportsScreen(),
      const MyReportsScreen(),
      const SettingsScreen(),
    ];
    final s = state.strings;
    final index = _index.clamp(0, pages.length - 1);
    final badge = state.updatedCount;
    // The centre "New" button holds slot 2, so My Reports and Settings sit
    // one slot further along than their page index.
    final slot = index < 2 ? index : index + 1;
    return Scaffold(
      extendBody: true,
      body: SyncNoticeFrame(
        child: IndexedStack(index: index, children: pages),
      ),
      bottomNavigationBar: GlassNavBar(
        selectedSlot: slot,
        inertSlots: const {2},
        onSlotSelected: (s) => _select(s < 2 ? s : s - 1),
        slots: [
          _NavItem(
            icon: Icons.home_outlined,
            label: s.t('nav.home'),
            selected: index == 0,
            onTap: () => _select(0),
          ),
          _NavItem(
            icon: Icons.location_city_outlined,
            label: s.t('nav.city'),
            selected: index == 1,
            onTap: () => _select(1),
          ),
          _NewButton(label: s.t('nav.new')),
          _NavItem(
            icon: Icons.list_alt_outlined,
            label: s.t('nav.mine'),
            selected: index == 2,
            badge: badge,
            badgeLabel: s.t('nav.mineUpdated', {'n': badge}),
            onTap: () => _select(2),
          ),
          _NavItem(
            icon: Icons.settings_outlined,
            label: s.t('nav.settings'),
            selected: index == 3,
            onTap: () => _select(3),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.badge = 0,
    this.badgeLabel,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badge;

  /// What a screen reader says when [badge] is above zero. It must say what
  /// the number counts (NFR-A5), not just read it after the name.
  final String? badgeLabel;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Palette.blue : Palette.textSecondary;
    return Semantics(
      selected: selected,
      button: true,
      label: badge > 0 ? (badgeLabel ?? '$label, $badge') : label,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: ExcludeSemantics(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Badge(
                  isLabelVisible: badge > 0,
                  label: Text('$badge'),
                  backgroundColor: Palette.blue,
                  child: Icon(icon, color: color),
                ),
                const SizedBox(height: 3),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NewButton extends StatelessWidget {
  const _NewButton({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
      child: Semantics(
        button: true,
        label: label,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => openNewReport(context),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              gradient: Palette.primary,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x550A4FD0),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: ExcludeSemantics(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add, color: Colors.white, size: 20),
                  const SizedBox(width: 2),
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
