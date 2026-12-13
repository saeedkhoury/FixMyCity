/// SCR-17 Home (MK-10): how reporting works, the six categories, the
/// simulation notice (FR-65, FR-71); the language switch is on Sign In and
/// in Settings (D-141).
library;

import 'package:flutter/material.dart';

import '../../domain/models.dart';
import '../../state/app_state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'auth_screens.dart';
import 'shell.dart';
import 'signed_in_home.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenCity,
    this.onOpenMine,
    this.onOpenSettings,
  });
  final VoidCallback onOpenCity;
  final VoidCallback? onOpenMine;
  final VoidCallback? onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    if (!state.isGuest && onOpenMine != null && onOpenSettings != null) {
      return SignedInHome(
        onOpenCity: onOpenCity,
        onOpenMine: onOpenMine!,
        onOpenSettings: onOpenSettings!,
      );
    }
    return PageShell(
      title: s.t('app.name'),
      showBack: false,
      leading: const Padding(
        padding: EdgeInsetsDirectional.all(8),
        child: AppLogo(size: 36),
      ),
      actions: [
        if (state.isGuest)
          SecondaryButton(
            compact: true,
            icon: Icons.person_outline,
            label: s.t('common.signIn'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SignInScreen()),
            ),
          ),
      ],
      children: [
        if (!state.isGuest)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 12),
            child: Text(
              s.t('home.hello', {'name': state.user!.displayName}),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        const Center(child: AppLogo(size: 132)),
        const SizedBox(height: 8),
        Text(
          s.t('home.tagline'),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: Palette.textSecondary),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _Tile(
              icon: Icons.add_a_photo_outlined,
              label: s.t('home.tileReport'),
              onTap: () => openNewReport(context),
            ),
            const SizedBox(width: 10),
            _Tile(
              icon: Icons.timeline,
              label: s.t('home.tileTrack'),
              onTap: onOpenMine ?? onOpenCity,
            ),
            const SizedBox(width: 10),
            _Tile(
              icon: Icons.location_city_outlined,
              label: s.t('home.tileCity'),
              onTap: onOpenCity,
            ),
          ],
        ),
        const SizedBox(height: 12),
        const SimulationNotice(),
        SectionLabel(s.t('home.how')),
        AppCard(
          child: Column(
            children: [
              for (final (i, key) in const [
                'home.step1',
                'home.step2',
                'home.step3',
              ].indexed)
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: Palette.tint,
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(
                            color: Palette.blue,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(s.t(key))),
                    ],
                  ),
                ),
            ],
          ),
        ),
        SectionLabel(s.t('home.categories')),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2.6,
          children: [
            for (final c in ReportCategory.values)
              Container(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Palette.shadow, blurRadius: 8),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(categoryIcon(c), color: Palette.blue, size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.category(c),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: s.t('home.seeCity'),
          icon: Icons.location_city_outlined,
          onPressed: onOpenCity,
        ),
      ],
    );
  }
}

/// One of the three glass entry tiles under the logo.
class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        button: true,
        label: label,
        onTap: onTap,
        child: ExcludeSemantics(
          child: AppCard(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 8,
              vertical: 16,
            ),
            onTap: onTap,
            child: Column(
              children: [
                Icon(icon, color: Palette.blue, size: 30),
                const SizedBox(height: 8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 12.5,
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
}
