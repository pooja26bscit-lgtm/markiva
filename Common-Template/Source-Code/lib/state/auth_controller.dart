import 'dart:convert';
import 'dart:math';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';

import '../core/storage/local_store.dart';
import '../core/storage/secure_auth_store.dart';
import '../models/user_profile.dart';
import '../security/password_hasher.dart';

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;

  @override
  String toString() => message;
}

class AuthController extends ChangeNotifier {
  AuthController({
    AuthStorage? storage,
    this.googleSignIn,
    List<String>? googleScopes,
  })  : _storage = storage ?? SecureAuthStore(),
        _googleScopes = googleScopes ?? const ['email', 'profile'];

  static const String _googleClientId =
      String.fromEnvironment('GOOGLE_CLIENT_ID');

  final AuthStorage _storage;
  final GoogleSignIn? googleSignIn;
  final List<String> _googleScopes;

  Map<String, UserAccount> _accounts = {};
  UserProfile? _currentUser;
  bool _initialized = false;
  bool _busy = false;

  bool get initialized => _initialized;
  bool get busy => _busy;
  UserProfile? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;
  List<UserProfile> get profiles => _accounts.values
      .map((account) => account.profile)
      .toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  bool get isGoogleSignInConfigured => _googleClientId.isNotEmpty;

  Future<void> initialize() async {
    if (_initialized) return;
    _busy = true;
    notifyListeners();
    try {
      _accounts = await _storage.readAccounts();
      final sessionId = await _storage.readSessionId();
      if (sessionId != null) {
        for (final account in _accounts.values) {
          if (account.profile.id == sessionId) {
            _currentUser = account.profile;
            break;
          }
        }
        if (_currentUser == null) {
          await _storage.writeSessionId(null);
        }
      }
    } catch (_) {
      _accounts = {};
    } finally {
      _busy = false;
      _initialized = true;
      notifyListeners();
    }
  }

  Future<UserProfile> signUp({
    required String email,
    required String displayName,
    required String password,
  }) async {
    final normalizedEmail = PasswordHasher.normalizeEmail(email);
    final emailError = PasswordHasher.validateEmail(normalizedEmail);
    if (emailError != null) throw AuthException(emailError);
    final passwordError = PasswordHasher.validatePassword(password);
    if (passwordError != null) throw AuthException(passwordError);

    final cleanName = displayName.trim();
    if (cleanName.length < 2) {
      throw AuthException('Enter a display name of at least 2 characters.');
    }
    if (_accounts.containsKey(normalizedEmail)) {
      throw AuthException('An account with this email already exists.');
    }
    await _runBusy(() async {
      final profile = UserProfile(
        id: _newId(),
        email: normalizedEmail,
        displayName: cleanName,
        createdAt: DateTime.now(),
        avatarColorIndex: _accounts.length % UserProfile.avatarColors.length,
        provider: AuthProvider.password,
      );
      _accounts[normalizedEmail] = UserAccount(
        profile: profile,
        passwordHash: PasswordHasher.hash(password),
      );
      await _persist();
      await _setSession(profile.id);
      _currentUser = profile;
    });
    return _currentUser!;
  }

  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = PasswordHasher.normalizeEmail(email);
    final account = _accounts[normalizedEmail];
    final hash = account?.passwordHash;
    final valid = hash != null && PasswordHasher.verify(password, hash);
    if (account == null || !valid) {
      throw AuthException('Invalid email or password.');
    }
    await _runBusy(() async {
      await _setSession(account.profile.id);
      _currentUser = account.profile;
    });
    return _currentUser!;
  }

  Future<UserProfile> signInWithGoogle() async {
    if (_googleClientId.isEmpty) {
      throw AuthException(
        'Google Sign-In is not configured. Run with '
        '--dart-define=GOOGLE_CLIENT_ID=<your-oauth-client-id> or use email '
        'and a Markiva password.',
      );
    }
    final signIn = googleSignIn ??
        GoogleSignIn(
          clientId: _googleClientId,
          scopes: _googleScopes,
        );

    await _runBusy(() async {
      final GoogleSignInAccount? googleUser;
      try {
        googleUser = await signIn.signIn();
      } catch (_) {
        throw const AuthException('Google Sign-In was cancelled or failed.');
      }
      if (googleUser == null) {
        throw const AuthException('Google Sign-In was cancelled.');
      }
      final normalizedEmail =
          PasswordHasher.normalizeEmail(googleUser.email);
      if (PasswordHasher.validateEmail(normalizedEmail) != null) {
        throw const AuthException('Google did not provide a valid email.');
      }

      final existing = _accounts[normalizedEmail];
      if (existing != null && existing.profile.provider != AuthProvider.google) {
        throw const AuthException(
          'This email already has a password account. Sign in with your '
          'Markiva password instead.',
        );
      }

      final profile = existing?.profile ??
          UserProfile(
            id: _newId(),
            email: normalizedEmail,
            displayName: googleUser.displayName?.trim().isNotEmpty == true
                ? googleUser.displayName!.trim()
                : normalizedEmail.split('@').first,
            createdAt: DateTime.now(),
            avatarColorIndex:
                _accounts.length % UserProfile.avatarColors.length,
            provider: AuthProvider.google,
          );

      _accounts[normalizedEmail] = UserAccount(
        profile: profile,
        passwordHash: null,
      );
      await _persist();
      await _setSession(profile.id);
      _currentUser = profile;
    });
    return _currentUser!;
  }

  Future<void> signOut() async {
    if (googleSignIn != null) {
      try {
        await googleSignIn!.signOut();
      } catch (_) {}
    }
    await _storage.writeSessionId(null);
    _currentUser = null;
    notifyListeners();
  }

  Future<void> updateProfile({
    String? displayName,
    int? avatarColorIndex,
  }) async {
    final user = _currentUser;
    if (user == null) throw const AuthException('You are not signed in.');
    if (displayName != null && displayName.trim().length < 2) {
      throw const AuthException('Display name must be at least 2 characters.');
    }
    await _runBusy(() async {
      final updated = user.copyWith(
        displayName: displayName?.trim(),
        avatarColorIndex: avatarColorIndex,
      );
      final key = PasswordHasher.normalizeEmail(user.email);
      _accounts[key] = UserAccount(
        profile: updated,
        passwordHash: _accounts[key]?.passwordHash,
      );
      await _persist();
      _currentUser = updated;
    });
  }

  Future<void> changePassword({
    required String currentPassword,
    required String nextPassword,
  }) async {
    final user = _currentUser;
    if (user == null) throw const AuthException('You are not signed in.');
    final key = PasswordHasher.normalizeEmail(user.email);
    final account = _accounts[key];
    final currentHash = account?.passwordHash;
    if (currentHash == null ||
        !PasswordHasher.verify(currentPassword, currentHash)) {
      throw const AuthException('Current password is incorrect.');
    }
    if (currentPassword == nextPassword) {
      throw const AuthException('Choose a different password.');
    }
    final passwordError = PasswordHasher.validatePassword(nextPassword);
    if (passwordError != null) throw AuthException(passwordError);
    await _runBusy(() async {
      _accounts[key] = account!.copyWith(
        passwordHash: PasswordHasher.hash(nextPassword),
      );
      await _persist();
    });
  }

  Future<void> deleteAccount({String? password}) async {
    final user = _currentUser;
    if (user == null) throw const AuthException('You are not signed in.');
    final key = PasswordHasher.normalizeEmail(user.email);
    final account = _accounts[key];
    final storedHash = account?.passwordHash;
    if (storedHash != null) {
      if (password == null || !PasswordHasher.verify(password, storedHash)) {
        throw const AuthException('Password is incorrect.');
      }
    }
    await _runBusy(() async {
      _accounts.remove(key);
      await LocalStore(userId: user.id).clearAll();
      await _persist();
      await _setSession(null);
      _currentUser = null;
    });
  }

  Future<void> _runBusy(Future<void> Function() action) async {
    _busy = true;
    notifyListeners();
    try {
      await action();
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> _persist() => _storage.writeAccounts(_accounts);

  Future<void> _setSession(String? userId) =>
      _storage.writeSessionId(userId);

  static String _newId() {
    final bytes = List<int>.generate(16, (_) => Random.secure().nextInt(256));
    return base64Url.encode(bytes).replaceAll('=', '');
  }
}
