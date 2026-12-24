# Markiva

Secure, illustrated culture and heritage reader built with Flutter.

## Features

- **Private profiles**: sign up with email + password or continue with Google; each profile has isolated bookmarks, reading progress, read pages, settings, and theme.
- **Security**: salted PBKDF2-HMAC-SHA256 password hashing (210000 iterations), account/session persistence in `flutter_secure_storage`, constant-time hash comparison, and user-scoped local storage. No raw passwords are stored. Google sign-in uses `google_sign_in` OAuth and never collects a Google password.
- **Full-length worldwide heritage books**: six complete volumes covering architecture, crafts, festivals, oral traditions, and living heritage, plus the flagship `The World Heritage Atlas` with 13 chapters across six continents. All 39 chapters include a preface-backed volume, four written sections, chapter lead and closing reflection, table of contents, and next-chapter navigation.
- **Content-related pictures**: four original captioned illustrations per chapter tied directly to each section's subject, an inline picture beside every section, a chapter gallery, thumbnails on library cards, and a full-screen lightbox.

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Enable Google sign-in by supplying your OAuth client ID:

```bash
flutter run --dart-define=GOOGLE_CLIENT_ID=<your-oauth-client-id>
```

Password accounts work without any external configuration. Deleting an account removes all of that user's stored data.
