/// The municipal CRM: a desktop web console where the municipality and the
/// 106 service receive reports from the FixMyCity app, see the photos,
/// location and reporter, and update the status. It is the Operator role of
/// the PRD (FR-43 to FR-51, FR-70) on a large screen, synced with the app
/// through the demo server.
library;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../data/seed_data.dart';
import '../domain/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_console.dart';

class CrmApp extends StatelessWidget {
  const CrmApp({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: ListenableBuilder(
        listenable: state,
        builder: (context, _) => MaterialApp(
          title: 'FixMyCity CRM',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(),
          locale: state.language.locale,
          supportedLocales: [for (final l in AppLanguage.values) l.locale],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: state.isOperator ? const CrmConsole() : const CrmSignIn(),
        ),
      ),
    );
  }
}

class CrmSignIn extends StatefulWidget {
  const CrmSignIn({super.key});

  @override
  State<CrmSignIn> createState() => _CrmSignInState();
}

class _CrmSignInState extends State<CrmSignIn> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final state = AppScope.read(context);
    final result = state.auth.signIn(_email.text, _password.text);
    final user = result.user;
    if (user == null) {
      setState(() => _error = state.strings.t('signIn.failed'));
      return;
    }
    // FR-05: only the Operator role may use the municipal console.
    if (user.role != UserRole.operator) {
      setState(() => _error = state.strings.t('crm.operatorsOnly'));
      return;
    }
    state.signedIn(user);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return Scaffold(
      body: AppBackdrop(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: AppCard(
                padding: const EdgeInsetsDirectional.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: AppLogo(size: 88)),
                    const SizedBox(height: 12),
                    const Center(
                      child: Text(
                        'FixMyCity',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Center(child: Text(s.t('crm.title'))),
                    const SizedBox(height: 4),
                    Center(
                      child: Text(
                        s.t('crm.page.dashboard.sub'),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const LanguageSwitch(),
                    SectionLabel(s.t('signIn.email')),
                    TextField(
                      controller: _email,
                      decoration: const InputDecoration(
                        hintText: 'operator@example.com',
                      ),
                    ),
                    SectionLabel(s.t('signIn.password')),
                    TextField(
                      controller: _password,
                      obscureText: true,
                      onSubmitted: (_) => _submit(),
                    ),
                    if (_error != null) FieldError(_error!),
                    const SizedBox(height: 20),
                    PrimaryButton(
                      label: s.t('common.signIn'),
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 16),
                    InfoBox(text: s.t('notice.body')),
                    TextButton(
                      onPressed: () => setState(() {
                        _email.text = demoOperatorEmail;
                        _password.text = demoOperatorPassword;
                      }),
                      child: Text(
                        '${s.t('signIn.demoTitle')}: '
                        '${s.t('signIn.demoOperator')} · ${s.t('signIn.fill')}',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CrmBrand extends StatelessWidget {
  const CrmBrand({super.key, this.large = false, this.onDark = false});
  final bool large;

  /// On the navy sidebar the text is white.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return Row(
      children: [
        AppLogo(size: large ? 52 : 40),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FixMyCity · ${s.t('crm.title')}',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: large ? 19 : 15,
                  color: onDark ? Colors.white : Palette.text,
                ),
              ),
              Text(
                s.t('crm.subtitle'),
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: onDark ? Colors.white70 : null),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
