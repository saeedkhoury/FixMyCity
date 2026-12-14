/// SCR-01 Sign In (MK-01), SCR-02 Create Account (MK-12) and SCR-03 Reset
/// Password (MK-13). Accounts are simulated in memory for the demo.
library;

import 'package:flutter/material.dart';

import '../../data/auth_service.dart';
import '../../data/seed_data.dart';
import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../state/app_state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'new_report_screen.dart';

/// Where a Resident goes after signing in (FR-66).
enum AfterSignIn { back, newReport }

/// FR-05, FR-66: Operators go to Operator Reports; a Resident who came from
/// New Report continues there; otherwise back to where they were.
void _continueAfterSignIn(
  BuildContext context,
  AppUser user,
  AfterSignIn after,
) {
  final navigator = Navigator.of(context);
  AppScope.read(context).signedIn(user);
  if (user.role == UserRole.resident && after == AfterSignIn.newReport) {
    navigator.popUntil((route) => route.isFirst);
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => const NewReportScreen()),
    );
    return;
  }
  navigator.popUntil((route) => route.isFirst);
}

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key, this.afterSignIn = AfterSignIn.back});
  final AfterSignIn afterSignIn;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _failed = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final result = AppScope.read(context).auth
        .signIn(_email.text, _password.text);
    if (!result.isOk) {
      setState(() => _failed = true); // FR-02: stay on Sign In
      return;
    }
    _continueAfterSignIn(context, result.user!, widget.afterSignIn);
  }

  void _fill(String email, String password) => setState(() {
    _email.text = email;
    _password.text = password;
    _failed = false;
  });

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return PageShell(
      title: s.t('common.signIn'),
      children: [
        const SizedBox(height: 8),
        const Center(child: AppLogo(size: 112)),
        Center(
          child: Text(
            s.t('app.name'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        Center(
          child: Text(
            s.t('signIn.welcome'),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        // FR-07, D-141: the language can be chosen on Sign In and in
        // Settings; both use the same app-wide setting.
        const LanguageSwitch(),
        const SizedBox(height: 20),
        SectionLabel(s.t('signIn.email')),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          decoration: const InputDecoration(hintText: 'name@example.com'),
        ),
        SectionLabel(s.t('signIn.password')),
        TextField(
          controller: _password,
          obscureText: true,
          onSubmitted: (_) => _submit(),
          decoration: const InputDecoration(hintText: '••••••••'),
        ),
        if (_failed) FieldError(s.t('signIn.failed')),
        const SizedBox(height: 20),
        PrimaryButton(label: s.t('common.signIn'), onPressed: _submit),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const ResetPasswordScreen(),
            ),
          ),
          child: Text(s.t('signIn.forgot')),
        ),
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
              child: Text(s.t('signIn.or')),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) =>
                  CreateAccountScreen(afterSignIn: widget.afterSignIn),
            ),
          ),
          child: Text(s.t('signIn.noAccount')),
        ),
        const SizedBox(height: 12),
        _DemoAccounts(onFill: _fill),
      ],
    );
  }
}

class _DemoAccounts extends StatelessWidget {
  const _DemoAccounts({required this.onFill});
  final void Function(String email, String password) onFill;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    Widget row(String role, String email, String password) => Row(
      children: [
        Expanded(
          child: Text(
            '$role · $email',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        TextButton(
          onPressed: () => onFill(email, password),
          child: Text(s.t('signIn.fill')),
        ),
      ],
    );
    return AppCard(
      color: Palette.tint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.t('signIn.demoTitle'),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          row(
            s.t('signIn.demoResident'),
            demoResidentEmail,
            demoResidentPassword,
          ),
          row(
            s.t('signIn.demoOperator'),
            demoOperatorEmail,
            demoOperatorPassword,
          ),
        ],
      ),
    );
  }
}

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key, this.afterSignIn = AfterSignIn.back});
  final AfterSignIn afterSignIn;

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  Set<AccountError> _errors = const {};

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final AuthResult result = AppScope.read(context).auth.register(
      displayName: _name.text,
      email: _email.text,
      password: _password.text,
    );
    if (!result.isOk) {
      setState(() => _errors = result.errors);
      return;
    }
    _continueAfterSignIn(context, result.user!, widget.afterSignIn);
  }

  Widget _error(AccountError e) => _errors.contains(e)
      ? FieldError(AppScope.of(context).strings.t('err.${e.name}'))
      : const SizedBox.shrink();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final small = Theme.of(context).textTheme.bodySmall;
    return PageShell(
      title: s.t('common.createAccount'),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.shield_outlined, color: Palette.blue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      s.t('account.dataTitle'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              for (final key in const [
                'account.data1',
                'account.data2',
                'account.data3',
                'account.data4',
              ])
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 8),
                  child: Text(s.t(key), style: small),
                ),
            ],
          ),
        ),
        SectionLabel(s.t('account.displayName')),
        TextField(
          controller: _name,
          maxLength: maxDisplayName,
          decoration: InputDecoration(
            hintText: s.t('account.displayNameHint'),
            helperText: s.t('account.displayNameRule'),
          ),
        ),
        _error(AccountError.displayNameLength),
        SectionLabel(s.t('signIn.email')),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(hintText: 'name@example.com'),
        ),
        _error(AccountError.emailFormat),
        _error(AccountError.emailTaken),
        SectionLabel(s.t('signIn.password')),
        TextField(
          controller: _password,
          obscureText: true,
          decoration: InputDecoration(
            hintText: '••••••••',
            helperText: s.t('account.passwordRule'),
          ),
        ),
        _error(AccountError.passwordLength),
        const SizedBox(height: 20),
        PrimaryButton(label: s.t('account.create'), onPressed: _submit),
        TextButton(
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(s.t('account.haveAccount')),
        ),
      ],
    );
  }
}

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _email = TextEditingController();
  bool _sent = false;
  bool _invalid = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  /// DP-04: the same confirmation whether or not the account exists.
  void _send() => setState(() {
    _invalid = !isValidEmail(_email.text);
    _sent = !_invalid;
  });

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return PageShell(
      title: s.t('reset.title'),
      children: [
        const SizedBox(height: 12),
        const Center(
          child: CircleAvatar(
            radius: 34,
            backgroundColor: Palette.tint,
            child: Icon(Icons.mail_outline, color: Palette.blue, size: 32),
          ),
        ),
        const SizedBox(height: 16),
        Text(s.t('reset.intro')),
        SectionLabel(s.t('signIn.email')),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(hintText: 'name@example.com'),
        ),
        if (_invalid) FieldError(s.t('err.emailFormat')),
        const SizedBox(height: 16),
        if (_sent)
          InfoBox(text: s.t('reset.sent'), icon: Icons.mark_email_read),
        PrimaryButton(label: s.t('reset.send'), onPressed: _send),
      ],
    );
  }
}
