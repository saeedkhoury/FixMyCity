/// SCR-18 City Reports (MK-11): the public summary only (FR-67). The screen
/// receives [PublicReport] objects, which carry no private fields at all.
library;

import 'package:flutter/material.dart';

import '../../state/app_state.dart';
import '../widgets.dart';

class CityReportsScreen extends StatelessWidget {
  const CityReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final reports = state.repository.cityReports();
    return PageShell(
      title: s.t('nav.city'),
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
        InfoBox(text: s.t('city.note'), icon: Icons.shield_outlined),
        if (reports.isEmpty) EmptyState(text: s.t('city.empty')),
        for (final r in reports)
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(categoryIcon(r.category), size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.category(r.category),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                StatusChip(r.status),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 16),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '${userText(r.streetOrArea)} · ${s.date(r.submittedAt)}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
                if (r.description.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(userText(r.description)),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
