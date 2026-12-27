# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [1c4d9b5] - 2026-12-27 07:44:00 IST

- **Progression**: `96253ab` --> `1c4d9b5`
- **Old Commit Hash**: `96253ab`
- **New Commit Hash**: `1c4d9b5`
- **Timestamp (IST)**: `2026-12-27 07:44:00 IST`
- **Commit Message**: `feat: add 100% offline AI guide, dictionary, books, and ML Kit OCR APK`

### Progression Summary
Added a native-style 5-tab mobile bottom navigation shell (`Books`, `Saved`, `AI Guide`, `World`, `Learn`) opening directly onto the offline AI Guide.
Added `offline-books-data.js`, `offline-app.js`, and `offline-app.css` with 3 multi-chapter heritage books, smart auto-bookmarking, 22+ illustrated dictionary terms (English/Tamil + pronunciation), and a full-index offline AI doubt solver with visual plates.
Integrated Android `CAMERA` permission and bundled Google ML Kit offline OCR (`com.google.mlkit:text-recognition:16.0.1`) inside `MainActivity.java` via `@JavascriptInterface`.
Rebuilt and verified the Capacitor + Gradle + Java APK (`48.06 MB`, containing `libmlkit_google_ocr_pipeline.so` and offline UI assets) and pushed to `origin/main`.

### Keylogger Report
No automated Python changelog script was executed because Python is not installed on this machine.
The progression entry was recorded manually from real `git` and Gradle build output.
No keylogger log contents were fabricated or committed.

---

## [f2e9232] - 2026-12-27 07:30:00 IST

- **Progression**: `17b51eb` --> `f2e9232`
- **Old Commit Hash**: `17b51eb`
- **New Commit Hash**: `f2e9232`
- **Timestamp (IST)**: `2026-12-27 07:30:00 IST`
- **Commit Message**: `feat: add Markiva Heritage World, AI guide/scanner, Capacitor Gradle Java APK`

### Progression Summary
Added the Markiva Heritage World expansion (Prompts 26–40) in `digital-heritage-explorer/` covering Tamil Heritage, Indian Civilizations, World Heritage, Arts & Traditions, Ancient Science, Archaeology, Cultural Map, Past vs Present, Cultural Stories, Learning Centre, AI Heritage Tutor (English/Tamil), Heritage Journal, and Preservation Checklist.
Added the on-device AI Study Guide, Word Meaning Glossary, Visual Plates, and Camera Textbook Scanner inside `Common-Template/Source-Code/` (all tests passing).
Installed Eclipse Temurin OpenJDK 21, Android SDK 37.0, and Gradle 9.8.2 on `C:\Android\`, compiled the real Capacitor + Gradle + Java APK (`4.59 MB`), and saved it at `Common-Template/apk/markiva-heritage-world-debug.apk`.
Committed and pushed all 83 clean source files and the compiled APK to `origin/main` without `node_modules/`, Gradle caches, or `local.properties`.

### Keylogger Report
No automated Python changelog script was executed because Python is not installed on this machine.
The progression entry was recorded manually from real `git` and Gradle build output.
No keylogger log contents were fabricated or committed (`*.log` remains gitignored).

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
