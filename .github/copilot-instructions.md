# Copilot / AI Agent Instructions for hero_path

This file gives concise, actionable guidance for AI coding agents working on this Flutter app.

- **Project type:** Flutter application (Dart SDK ^3.9.2). Key entry: `lib/main.dart`.
- **Primary build files:** `pubspec.yaml` (dependencies/version), Android Kotlin-DSL scripts (`android/*.kts`), and platform folders (`ios/`, `android/`, `windows/`, `linux/`, `macos/`, `web/`).

Key patterns and conventions
- **Single-app, starter structure:** The app is a standard Flutter starter. UI code lives in `lib/` (root widget in `lib/main.dart`). Keep widget code under `lib/` and tests under `test/`.
- **Dependency and linting:** Dependencies and app versioning live in `pubspec.yaml`. The project uses `flutter_lints` and `analysis_options.yaml` at repository root — adhere to those lint rules.
- **Build scripts use Kotlin DSL:** Android build files use `.kts` (e.g., `android/build.gradle.kts`, `app/build.gradle.kts`). Edits to Gradle scripts should use Kotlin syntax.
- **Platform-specific edits:** For Android manifest changes edit `android/app/src/main/AndroidManifest.xml`. For iOS settings edit `ios/Runner/Info.plist` and `ios/Runner/*` files. For Windows/Linux/macOS use corresponding `windows/`, `linux/`, `macos/` runner folders.

Common developer workflows (commands)
- Install deps: `flutter pub get`
- Analyze: `flutter analyze` or `dart analyze`
- Run app (device/emulator): `flutter run` (or `flutter run -d windows` / `-d chrome` / `-d <device>`)
- Hot reload during development: save files in an IDE or press `r` in the `flutter run` console.
- Build releases: `flutter build apk` / `flutter build ios` / `flutter build windows` etc.
- Run tests: `flutter test` (unit/widget tests live under `test/`, e.g., `test/widget_test.dart`).

Repository-specific instructions for changes
- **Adding a dependency:** update `pubspec.yaml` and run `flutter pub get`. If adding assets, add under `flutter:
  assets:` in `pubspec.yaml` and place files in an appropriate folder (e.g., `assets/` or `images/`).
- **Changing version/build number:** edit `version:` in `pubspec.yaml` (e.g., `1.2.3+4`). Android/iOS use this for versioning.
- **Editing platform channels / native code:** changes to native integration belong in the platform folders (`android/`, `ios/`, `windows/`). Respect generated files under `*/Flutter/ephemeral/` — do not edit ephemeral-generated helpers.
- **Gradle/Kotlin edits:** use Kotlin DSL conventions in `.kts` files and run `./gradlew.bat` on Windows when needed (CI uses the wrapper). Avoid reformatting unrelated files.

What to look for when making PR changes
- Keep diffs focused to one concern (UI, business logic, or platform fix). Avoid unrelated code style-only changes.
- Respect `analysis_options.yaml` lints — run `flutter analyze` locally.
- Update or add tests under `test/` for behavioral changes. Use widget tests for UI interactions.

Examples (explicit file references)
- Main app widget: `lib/main.dart` — follow the existing app/root structure when adding routes or state.
- App version and deps: `pubspec.yaml` — add dependencies here and run `flutter pub get`.
- Android build: `android/app/build.gradle.kts` and `android/gradle.properties` (Kotlin DSL).
- iOS config: `ios/Runner/Info.plist` and `ios/Runner/` project files.

Notes for AI agents
- Prefer minimal, focused edits. When changing behavior, also update/add a test in `test/`.
- If making platform changes, mention platform-specific testing steps in the PR description (e.g., how to run on simulator/emulator/device).
- If you need CI or environment specifics not present in the repo, ask the maintainer rather than guessing.

If anything in these instructions is unclear or you want more detail (CI, release processes, or coding conventions), tell me which area to expand.
