import 'package:material_ui/material_ui.dart';

enum AuthProvider { password, google }

class UserProfile {
  const UserProfile({
    required this.id,
    required this.email,
    required this.displayName,
    required this.createdAt,
    this.avatarColorIndex = 0,
    this.provider = AuthProvider.password,
  });

  final String id;
  final String email;
  final String displayName;
  final DateTime createdAt;
  final int avatarColorIndex;
  final AuthProvider provider;

  static const List<Color> avatarColors = [
    Color(0xFF9C3D28),
    Color(0xFFA67C2E),
    Color(0xFF3E6B5C),
    Color(0xFF4B5E86),
    Color(0xFF7B4B72),
    Color(0xFF8A5A2B),
  ];

  String get initials {
    final parts = displayName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'M';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  Color get avatarColor =>
      avatarColors[avatarColorIndex % avatarColors.length];

  bool get isGoogleAccount => provider == AuthProvider.google;

  UserProfile copyWith({
    String? displayName,
    int? avatarColorIndex,
  }) {
    return UserProfile(
      id: id,
      email: email,
      displayName: displayName ?? this.displayName,
      createdAt: createdAt,
      avatarColorIndex: avatarColorIndex ?? this.avatarColorIndex,
      provider: provider,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'displayName': displayName,
        'createdAt': createdAt.toIso8601String(),
        'avatarColorIndex': avatarColorIndex,
        'provider': provider.name,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final providerName = json['provider']?.toString() ?? 'password';
    return UserProfile(
      id: json['id']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      displayName: json['displayName']?.toString() ?? 'Reader',
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      avatarColorIndex: (json['avatarColorIndex'] as num?)?.toInt() ?? 0,
      provider: AuthProvider.values.firstWhere(
        (value) => value.name == providerName,
        orElse: () => AuthProvider.password,
      ),
    );
  }
}

class UserAccount {
  const UserAccount({
    required this.profile,
    required this.passwordHash,
  });

  final UserProfile profile;
  final String? passwordHash;

  UserAccount copyWith({String? passwordHash}) {
    return UserAccount(
      profile: profile,
      passwordHash: passwordHash ?? this.passwordHash,
    );
  }

  Map<String, dynamic> toJson() => {
        ...profile.toJson(),
        'passwordHash': passwordHash,
      };

  factory UserAccount.fromJson(Map<String, dynamic> json) {
    return UserAccount(
      profile: UserProfile.fromJson(json),
      passwordHash: json['passwordHash']?.toString(),
    );
  }
}
