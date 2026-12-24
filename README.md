# markiva

Markiva is a private, illustrated culture and heritage reading app built with Flutter.

- Secure per-user profiles: create a profile with an email and password, or sign in with Google, with bookmarks, reading progress, and settings isolated per account.
- Full-length worldwide heritage books: six complete volumes (architecture, crafts, festivals, oral traditions, living heritage, and the flagship 13-chapter `The World Heritage Atlas`) with 39 fully written chapters, prefaces, edition notes, and a table of contents.
- Content-related pictures throughout: every chapter has four full sections of original prose and four captioned illustrations tied directly to the section content, plus a chapter gallery and full-screen lightbox.

The Flutter application lives in `Common-Template/Source-Code`. All prompts used to build this repository are preserved in `PROMPTS.md`.

## Running

```bash
cd Common-Template/Source-Code
flutter pub get
flutter analyze
flutter test
flutter run
```

To enable the `Continue with Google` button, build with your own OAuth client ID:

```bash
flutter run --dart-define=GOOGLE_CLIENT_ID=<your-oauth-client-id>
```

Passwords are never stored in plain text; they are hashed with salted PBKDF2-HMAC-SHA256 (210000 iterations) and stored in platform secure storage. Google sign-in uses OAuth and never asks for a Google account password.
