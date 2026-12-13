/// Simulated accounts for the MVP demo (FR-01 to FR-05). Passwords live only
/// in memory for the demo; Firebase Authentication replaces this (ADR-0001).
library;

import 'dart:math' as math;

import '../domain/models.dart';
import '../domain/rules.dart';

class AuthResult {
  const AuthResult.ok(this.user) : errors = const {};
  const AuthResult.failed(this.errors) : user = null;

  final AppUser? user;
  final Set<AccountError> errors;

  bool get isOk => user != null;
}

class _Account {
  const _Account(this.user, this.password);
  final AppUser user;
  final String password;
}

class AuthService {
  AuthService(List<(AppUser, String)> seedAccounts)
    : _accounts = {
        for (final (user, password) in seedAccounts)
          user.email.toLowerCase(): _Account(user, password),
      };

  final Map<String, _Account> _accounts;
  int _nextId = 1;

  /// Different browsers and devices register independently, so the id must
  /// not repeat across clients.
  static String _newSuffix() =>
      '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
      '${math.Random().nextInt(1 << 20).toRadixString(36)}';

  /// FR-02: the same message for an unknown email and a wrong password.
  AuthResult signIn(String email, String password) {
    final account = _accounts[email.trim().toLowerCase()];
    if (account == null || account.password != password) {
      return const AuthResult.failed({AccountError.wrongCredentials});
    }
    return AuthResult.ok(account.user);
  }

  /// FR-01, FR-05: registration always creates a Resident.
  AuthResult register({
    required String displayName,
    required String email,
    required String password,
  }) {
    final key = email.trim().toLowerCase();
    final errors = <AccountError>{
      if (!isValidDisplayName(displayName)) AccountError.displayNameLength,
      if (!isValidEmail(email)) AccountError.emailFormat,
      if (isValidEmail(email) && _accounts.containsKey(key))
        AccountError.emailTaken,
      if (password.length < minPassword) AccountError.passwordLength,
    };
    if (errors.isNotEmpty) return AuthResult.failed(errors);
    final user = AppUser(
      id: 'U-new-${_newSuffix()}-${_nextId++}',
      email: key,
      displayName: displayName.trim(),
      role: UserRole.resident,
    );
    _accounts[key] = _Account(user, password);
    return AuthResult.ok(user);
  }

  /// FR-06: returns the renamed user, or null when the name is not valid.
  AppUser? rename(AppUser user, String displayName) {
    if (!isValidDisplayName(displayName)) return null;
    final updated = user.copyWith(displayName: displayName.trim());
    final account = _accounts[user.email];
    if (account != null) {
      _accounts[user.email] = _Account(updated, account.password);
    }
    return updated;
  }
}
