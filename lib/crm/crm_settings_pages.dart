/// Categories, Users & Operators and Settings, from the real data.
library;

import 'package:flutter/material.dart';

import '../data/seed_data.dart';
import '../domain/models.dart';
import '../domain/rules.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_charts.dart';
import 'crm_widgets.dart';

class CrmCategories extends StatelessWidget {
  const CrmCategories({super.key, required this.reports});
  final List<Report> reports;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      children: [
        CrmPanel(
          title: s.t('crm.page.categories.title'),
          icon: Icons.grid_view,
          child: Column(
            children: [
              for (final c in ReportCategory.values)
                Builder(
                  builder: (_) {
                    final list = reports.where((r) => r.category == c);
                    final open = list.where((r) => !isFinal(r.status)).length;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Palette.tint,
                        child: Icon(categoryIcon(c), color: Palette.blue),
                      ),
                      title: Text(
                        s.category(c),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        s.t('crm.catCounts', {
                          'total': list.length,
                          'open': open,
                        }),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
        CrmPanel(
          title: s.t('crm.byCategory'),
          icon: Icons.assignment_outlined,
          child: CategoryBars(reports: reports),
        ),
      ],
    );
  }
}

class CrmUsers extends StatelessWidget {
  const CrmUsers({super.key, required this.reports});
  final List<Report> reports;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final byOwner = <String, List<Report>>{};
    for (final r in reports) {
      byOwner.putIfAbsent(r.ownerId, () => []).add(r);
    }
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      children: [
        CrmPanel(
          title: s.t('crm.operators'),
          icon: Icons.admin_panel_settings_outlined,
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.badge_outlined)),
            title: Text(
              userText(demoOperator.displayName),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(s.t('crm.department')),
          ),
        ),
        CrmPanel(
          title: s.t('crm.residents'),
          icon: Icons.people_outline,
          child: Column(
            children: [
              for (final e in byOwner.entries)
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Palette.tint,
                    child: Text(
                      e.value.first.ownerName.isEmpty
                          ? '?'
                          : e.value.first.ownerName.characters.first,
                    ),
                  ),
                  title: Text(
                    userText(e.value.first.ownerName),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    s.t('crm.reporterCount', {'n': e.value.length}),
                  ),
                  trailing: Text(s.t('crm.resident')),
                ),
            ],
          ),
        ),
        Text(s.t('crm.privacy')),
      ],
    );
  }
}

class CrmSettings extends StatelessWidget {
  const CrmSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      children: [
        CrmPanel(
          title: s.t('settings.language'),
          icon: Icons.language,
          child: const Align(
            alignment: AlignmentDirectional.centerStart,
            child: SizedBox(width: 360, child: LanguageSwitch()),
          ),
        ),
        CrmPanel(
          title: s.t('settings.demoTitle'),
          icon: Icons.science_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.t('notice.body')),
              const SizedBox(height: 12),
              SecondaryButton(
                compact: true,
                icon: Icons.restart_alt,
                label: s.t('crm.reset'),
                onPressed: () async {
                  await state.gateway.resetDemo();
                  if (context.mounted) {
                    showMessage(context, s.t('crm.resetDone'));
                  }
                },
              ),
            ],
          ),
        ),
        CrmPanel(
          title: s.t('crm.account'),
          icon: Icons.person_outline,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.t('settings.signedInAs', {
                  'name': state.user?.displayName ?? '',
                }),
              ),
              const SizedBox(height: 12),
              SecondaryButton(
                compact: true,
                icon: Icons.logout,
                label: s.t('common.signOut'),
                onPressed: state.signOut,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
