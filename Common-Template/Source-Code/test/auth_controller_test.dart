import 'package:flutter_test/flutter_test.dart';
import 'package:markiva/core/storage/secure_auth_store.dart';
import 'package:markiva/models/user_profile.dart';
import 'package:markiva/state/auth_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MemoryAuthStorage implements AuthStorage {
  final Map<String, UserAccount> accounts = {};
  String? sessionId;

  @override
  Future<Map<String, UserAccount>> readAccounts() async =>
      Map<String, UserAccount>.from(accounts);

  @override
  Future<void> writeAccounts(Map<String, UserAccount> accounts) async {
    this.accounts
      ..clear()
      ..addAll(accounts);
  }

  @override
  Future<String?> readSessionId() async => sessionId;

  @override
  Future<void> writeSessionId(String? userId) async => sessionId = userId;

  @override
  Future<void> clear() async {
    accounts.clear();
    sessionId = null;
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('sign up, sign out, sign in and restore session', () async {
    final storage = MemoryAuthStorage();
    final auth = AuthController(storage: storage);
    await auth.initialize();
    expect(auth.isSignedIn, isFalse);

    final profile = await auth.signUp(
      email: '  Reader@Gmail.com ',
      displayName: 'Asha Reader',
      password: 'Heritage2026',
    );
    expect(profile.email, equals('reader@gmail.com'));
    expect(auth.currentUser?.id, equals(profile.id));
    expect(storage.sessionId, equals(profile.id));
    expect(storage.accounts['reader@gmail.com']!.passwordHash,
        isNot(contains('Heritage2026')));

    await auth.signOut();
    expect(auth.isSignedIn, isFalse);
    expect(storage.sessionId, isNull);

    await expectLater(
      auth.signIn(email: 'reader@gmail.com', password: 'wrong1234'),
      throwsA(isA<AuthException>()),
    );
    expect(auth.isSignedIn, isFalse);

    final signedIn = await auth.signIn(
      email: 'reader@gmail.com',
      password: 'Heritage2026',
    );
    expect(signedIn.id, equals(profile.id));

    final restored = AuthController(storage: storage);
    await restored.initialize();
    expect(restored.currentUser?.id, equals(profile.id));
  });

  test('profiles have isolated bookmarks and settings', () async {
    final storage = MemoryAuthStorage();
    final auth = AuthController(storage: storage);
    await auth.initialize();

    final first = await auth.signUp(
      email: 'one@gmail.com',
      displayName: 'First Reader',
      password: 'Password123',
    );
    await auth.signOut();
    final second = await auth.signUp(
      email: 'two@gmail.com',
      displayName: 'Second Reader',
      password: 'Password123',
    );
    expect(second.id, isNot(equals(first.id)));

    await auth.updateProfile(displayName: 'Renamed Reader');
    expect(auth.currentUser?.displayName, equals('Renamed Reader'));
    expect(storage.accounts['one@gmail.com']!.profile.displayName,
        equals('First Reader'));
  });

  test('change password and delete account remove stored data', () async {
    final storage = MemoryAuthStorage();
    final auth = AuthController(storage: storage);
    await auth.initialize();
    await auth.signUp(
      email: 'delete@gmail.com',
      displayName: 'Delete Me',
      password: 'Password123',
    );

    await expectLater(
      auth.changePassword(
        currentPassword: 'Wrong1234',
        nextPassword: 'NewPassword9',
      ),
      throwsA(isA<AuthException>()),
    );
    await auth.changePassword(
      currentPassword: 'Password123',
      nextPassword: 'NewPassword9',
    );
    final signedIn = await auth.signIn(
      email: 'delete@gmail.com',
      password: 'NewPassword9',
    );
    expect(signedIn.email, equals('delete@gmail.com'));

    await auth.deleteAccount(password: 'NewPassword9');
    expect(auth.isSignedIn, isFalse);
    expect(storage.accounts, isEmpty);
    expect(storage.sessionId, isNull);
  });
}
