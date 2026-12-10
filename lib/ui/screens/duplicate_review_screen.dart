/// "Possible duplicate reports": shown after Submit when open reports of the
/// same category on the same street exist. It is a warning: the Resident
/// picks one and joins it, or sends a new report. Nothing is merged
/// automatically and nothing is blocked.
library;

import 'package:flutter/material.dart';

import '../../domain/models.dart';
import '../../state/app_state.dart';
import '../theme.dart';
import '../widgets.dart';

/// What the Resident decided: `joinId` is the chosen original, or null for
/// "create a new report".
class DuplicateChoice {
  const DuplicateChoice(this.joinId);
  final String? joinId;
}

class DuplicateReviewScreen extends StatefulWidget {
  const DuplicateReviewScreen({super.key, required this.candidates});

  final List<DuplicateCandidate> candidates;

  @override
  State<DuplicateReviewScreen> createState() => _DuplicateReviewScreenState();
}

class _DuplicateReviewScreenState extends State<DuplicateReviewScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return PageShell(
      title: s.t('dup.reviewTitle'),
      children: [
        InfoBox(
          text: s.t('dup.reviewFound', {'n': widget.candidates.length}),
          icon: Icons.people_outline,
        ),
        Text(
          s.t('dup.reviewQuestion'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          s.t('dup.selectOne'),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        for (final c in widget.candidates)
          _CandidateTile(
            candidate: c,
            selected: _selected == c.id,
            onTap: () => setState(() => _selected = c.id),
          ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: s.t('dup.yes'),
          icon: Icons.link,
          onPressed: _selected == null
              ? null
              : () => Navigator.pop(context, DuplicateChoice(_selected)),
        ),
        const SizedBox(height: 10),
        SecondaryButton(
          label: s.t('dup.no'),
          icon: Icons.add_circle_outline,
          onPressed: () => Navigator.pop(context, const DuplicateChoice(null)),
        ),
      ],
    );
  }
}

class _CandidateTile extends StatelessWidget {
  const _CandidateTile({
    required this.candidate,
    required this.selected,
    required this.onTap,
  });

  final DuplicateCandidate candidate;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final c = candidate;
    return Semantics(
      selected: selected,
      button: true,
      child: AppCard(
        color: selected ? Palette.tint : Colors.white,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(categoryIcon(c.category), color: Palette.blue),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${reportLabel(c.id)} · ${userText(c.streetOrArea)}',
                    style: Theme.of(context).textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                StatusChip(c.status),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${s.date(c.submittedAt)} · '
              '${s.t('new.dupReports', {'n': c.reportCount})}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (c.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(userText(c.description), maxLines: 2),
            ],
            if (selected)
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 8),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Palette.blue),
                    const SizedBox(width: 8),
                    Expanded(child: Text(s.t('new.dupJoined'))),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
