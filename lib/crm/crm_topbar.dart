/// Top of every CRM page: title, search, notifications and the Operator.
library;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_nav.dart';

class CrmTopBar extends StatefulWidget {
  const CrmTopBar({
    super.key,
    required this.page,
    required this.reportOpen,
    required this.showMenu,
    required this.newCount,
    required this.nav,
    required this.searchText,
    required this.user,
  });

  final CrmPage page;
  final bool reportOpen;
  final bool showMenu;
  final int newCount;
  final CrmNav nav;
  final String searchText;
  final AppUser? user;

  @override
  State<CrmTopBar> createState() => _CrmTopBarState();
}

class _CrmTopBarState extends State<CrmTopBar> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final page = widget.page;
    final showSearch = page != CrmPage.queue || widget.reportOpen;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 16, 24, 8),
      child: Row(
        children: [
          if (widget.showMenu)
            Builder(
              builder: (context) => IconButton(
                tooltip: s.t('crm.menu'),
                onPressed: Scaffold.of(context).openDrawer,
                icon: const Icon(Icons.menu),
              ),
            ),
          Expanded(
            flex: 3,
            child: widget.reportOpen
                ? _Breadcrumb(strings: s, nav: widget.nav)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.t('crm.page.${page.name}.title'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 28,
                          color: Palette.text,
                        ),
                      ),
                      Text(
                        s.t('crm.page.${page.name}.sub'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Palette.textSecondary),
                      ),
                    ],
                  ),
          ),
          if (showSearch)
            Flexible(
              flex: 2,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 380),
                child: TextField(
                  controller: _search,
                  onSubmitted: widget.nav.search,
                  decoration: InputDecoration(
                    hintText: s.t('crm.globalSearch'),
                    prefixIcon: const Icon(Icons.search),
                    suffixText: '⌘K',
                  ),
                ),
              ),
            ),
          const SizedBox(width: 12),
          Semantics(
            button: true,
            label: s.t('crm.notifications', {'n': widget.newCount}),
            child: IconButton.filledTonal(
              onPressed: () => widget.nav.goTo(CrmPage.queue),
              icon: Badge(
                isLabelVisible: widget.newCount > 0,
                label: Text('${widget.newCount}'),
                child: const Icon(Icons.notifications_none),
              ),
            ),
          ),
          const SizedBox(width: 12),
          _ProfileMenu(user: widget.user),
        ],
      ),
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({required this.strings, required this.nav});
  final Strings strings;
  final CrmNav nav;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Flexible(
        child: TextButton.icon(
          onPressed: () => nav.goTo(CrmPage.queue),
          icon: const Icon(Icons.chevron_left),
          label: Text(
            strings.t('crm.nav.queue'),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
      const Icon(Icons.chevron_right, size: 18, color: Palette.outline),
      const SizedBox(width: 6),
      Flexible(
        child: Text(
          strings.t('crm.reportDetails'),
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
      ),
    ],
  );
}

/// The signed-in Operator, with language, demo reset and sign out.
class _ProfileMenu extends StatelessWidget {
  const _ProfileMenu({required this.user});
  final AppUser? user;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final name = user?.displayName ?? '';
    final initials = name.trim().isEmpty
        ? '?'
        : name
              .trim()
              .split(RegExp(r'\s+'))
              .take(2)
              .map((w) => w.characters.first.toUpperCase())
              .join();
    return PopupMenuButton<String>(
      tooltip: s.t('crm.account'),
      onSelected: (v) async {
        switch (v) {
          case 'en':
            state.setLanguage(AppLanguage.en);
          case 'ar':
            state.setLanguage(AppLanguage.ar);
          case 'he':
            state.setLanguage(AppLanguage.he);
          case 'reset':
            await state.gateway.resetDemo();
            if (context.mounted) showMessage(context, s.t('crm.resetDone'));
          case 'out':
            state.signOut();
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(value: 'en', child: Text('English')),
        const PopupMenuItem(value: 'ar', child: Text('العربية')),
        const PopupMenuItem(value: 'he', child: Text('עברית')),
        const PopupMenuDivider(),
        PopupMenuItem(value: 'reset', child: Text(s.t('crm.reset'))),
        PopupMenuItem(value: 'out', child: Text(s.t('common.signOut'))),
      ],
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 12, 6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Palette.blue,
              child: Text(
                initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userText(name),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  s.t('crm.department'),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Palette.textSecondary,
                  ),
                ),
              ],
            ),
            const Icon(Icons.keyboard_arrow_down),
          ],
        ),
      ),
    );
  }
}
