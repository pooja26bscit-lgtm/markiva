import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

class PasswordHasher {
  PasswordHasher._();

  static const int iterations = 210000;
  static const int saltLength = 16;
  static const int keyLength = 32;
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;

  static String generateSalt() {
    final bytes = List<int>.generate(saltLength, (_) => Random.secure().nextInt(256));
    return base64Url.encode(bytes);
  }

  static String hash(
    String password, {
    String? salt,
    int iterations = iterations,
  }) {
    final saltValue = salt ?? generateSalt();
    final saltBytes = base64Url.decode(saltValue);
    final derived = _pbkdf2HmacSha256(
      utf8.encode(password),
      saltBytes,
      iterations,
      keyLength,
    );
    return '$iterations\$$saltValue\$${base64Url.encode(derived)}';
  }

  static bool verify(String password, String encoded) {
    final parts = encoded.split(r'$');
    if (parts.length != 3) return false;
    final storedIterations = int.tryParse(parts[0]);
    if (storedIterations == null ||
        storedIterations < 100000 ||
        storedIterations > 1000000) {
      return false;
    }
    try {
      final expected = base64Url.decode(parts[2]);
      final candidate = base64Url.decode(
        hash(
          password,
          salt: parts[1],
          iterations: storedIterations,
        ).split(r'$')[2],
      );
      return constantTimeEquals(candidate, expected);
    } catch (_) {
      return false;
    }
  }

  static bool constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  static List<int> _pbkdf2HmacSha256(
    List<int> password,
    List<int> salt,
    int iterations,
    int keyLength,
  ) {
    final hmac = Hmac(sha256, password);
    const blockSize = 32;
    final blocks = (keyLength / blockSize).ceil();
    final result = <int>[];

    for (var block = 1; block <= blocks; block++) {
      final blockBytes = <int>[
        ...salt,
        (block >> 24) & 0xFF,
        (block >> 16) & 0xFF,
        (block >> 8) & 0xFF,
        block & 0xFF,
      ];
      var u = hmac.convert(blockBytes).bytes;
      final t = List<int>.from(u);
      for (var round = 1; round < iterations; round++) {
        u = hmac.convert(u).bytes;
        for (var i = 0; i < t.length; i++) {
          t[i] ^= u[i];
        }
      }
      result.addAll(t);
    }
    return result.sublist(0, keyLength);
  }

  static String normalizeEmail(String value) => value.trim().toLowerCase();

  static String? validateEmail(String value) {
    final normalized = normalizeEmail(value);
    if (normalized.isEmpty) return 'Enter your email address.';
    if (normalized.length > 254) return 'Email address is too long.';
    final emailRegex = RegExp(
      r'^[a-z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-z0-9-]+(?:\.[a-z0-9-]+)+$',
    );
    if (!emailRegex.hasMatch(normalized)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) return 'Enter a password.';
    if (value.length < minPasswordLength) {
      return 'Password must be at least $minPasswordLength characters.';
    }
    if (value.length > maxPasswordLength) {
      return 'Password must be at most $maxPasswordLength characters.';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(value) ||
        !RegExp(r'[0-9]').hasMatch(value)) {
      return 'Use at least one letter and one number.';
    }
    return null;
  }
}
