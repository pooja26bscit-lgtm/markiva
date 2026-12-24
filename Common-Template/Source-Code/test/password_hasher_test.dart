import 'package:flutter_test/flutter_test.dart';
import 'package:markiva/security/password_hasher.dart';

void main() {
  group('PasswordHasher', () {
    test('hashes are salted and verify against the original password', () {
      final first = PasswordHasher.hash('Reader2026!');
      final second = PasswordHasher.hash('Reader2026!');
      expect(first, isNot(equals(second)));
      expect(first.split(r'$'), hasLength(3));
      expect(PasswordHasher.verify('Reader2026!', first), isTrue);
      expect(PasswordHasher.verify('wrong123', first), isFalse);
    });

    test('rejects invalid emails', () {
      expect(PasswordHasher.validateEmail('  User@Gmail.com '), isNull);
      expect(PasswordHasher.validateEmail('not-an-email'), isNotNull);
      expect(PasswordHasher.normalizeEmail('  A@B.COM '), equals('a@b.com'));
    });

    test('enforces password strength', () {
      expect(PasswordHasher.validatePassword('abcdefgh'), isNotNull);
      expect(PasswordHasher.validatePassword('12345678'), isNotNull);
      expect(PasswordHasher.validatePassword('reader2026'), isNull);
    });

    test('rejects malformed stored hashes', () {
      expect(PasswordHasher.verify('reader2026', 'not-a-hash'), isFalse);
    });
  });
}
