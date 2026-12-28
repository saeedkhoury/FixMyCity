/// SCR-04 Settings (MK-14): language for everyone; display name and AI switch
/// for Residents; privacy contact; sign out (FR-03, FR-06 to FR-08, FR-71).
library;

import 'package:flutter/material.dart';

import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../l10n/strings.dart';
import '../../state/app_state.dart';
import '../glass_controls.dart';
import '../theme.dart';
import '../widgets.dart';
import 'auth_screens.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _name = TextEditingController();
  String? _shownFor;
  bool _nameError = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _saveName(AppState state) {
    final ok = state.rename(_name.text);
    setState(() => _nameError = !ok);
    if (ok) showMessage(context, state.strings.t('settings.saved'));
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) _shownFor = null;
    if (user != null && _shownFor != user.id) {
      _name.text = user.displayName;
      _shownFor = user.id;
    }
    return PageShell(
      title: s.t('nav.settings'),
      showBack: false,
      children: [
        if (user != null) _ProfileCard(user: user, strings: s),
        SectionLabel(s.t('settings.language')),
        const LanguageSwitch(),
        if (user != null) ...[
          SectionLabel(s.t('settings.displayName')),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _name,
                  maxLength: maxDisplayName,
                  decoration: InputDecoration(
                    hintText: s.t('account.displayNameHint'),
                    counterText: '',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SecondaryButton(
                label: s.t('common.save'),
                onPressed: () => _saveName(state),
              ),
            ],
          ),
          if (_nameError) FieldError(s.t('err.displayNameLength')),
        ],
        if (state.isResident) ...[
          SectionLabel(s.t('settings.ai')),
          AppCard(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            child: GlassSwitchTile(
              value: state.aiEnabled,
              onChanged: state.setAiEnabled,
              title: s.t('settings.aiSwitch'),
              subtitle: s.t('settings.aiHint'),
            ),
          ),
        ],
        SectionLabel(s.t('settings.privacy')),
        InfoBox(text: s.t('settings.privacyContact'), icon: Icons.mail_outline),
        _DemoControls(state: state),
        const SizedBox(height: 12),
        if (user == null)
          PrimaryButton(
            label: s.t('common.signIn'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SignInScreen()),
            ),
          )
        else
          SecondaryButton(
            icon: Icons.logout,
            label: s.t('common.signOut'),
            onPressed: state.signOut,
          ),
      ],
    );
  }
}

/// Not part of the product: lets the presenter show the AI-unavailable path.
class _DemoControls extends StatelessWidget {
  const _DemoControls({required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final s = state.strings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(s.t('settings.demoTitle')),
        AppCard(
          color: Palette.tint,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 8,
            vertical: 4,
          ),
          child: Column(
            children: [
              GlassSwitchTile(
                value: state.aiServiceAvailable,
                onChanged: state.setAiServiceAvailable,
                title: s.t('settings.demoAi'),
                subtitle: s.t('settings.demoAiHint'),
              ),
              GlassSwitchTile(
                value: state.useDemoPosition,
                onChanged: state.setUseDemoPosition,
                title: s.t('settings.demoPosition'),
                subtitle: s.t('settings.demoPositionHint'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Who is signed in: initial, name and email (the reporter's own data).
class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.user, required this.strings});

  final AppUser user;
  final Strings strings;

  @override
  Widget build(BuildContext context) {
    final initial = user.displayName.trim().isEmpty
        ? '?'
        : user.displayName.trim().characters.first.toUpperCase();
    return Semantics(
      container: true,
      label: strings.t('settings.signedInAs', {'name': user.displayName}),
      child: ExcludeSemantics(
        child: AppCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Palette.blue,
                child: Text(
                  initial,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userText(user.displayName),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      user.email,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
