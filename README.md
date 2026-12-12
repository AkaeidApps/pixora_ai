# PIXORA AI

PIXORA AI is a Flutter photo editing studio for Android, iOS, and Web. It includes onboarding, responsive navigation, Firebase Authentication adapters, a local photo editor, on-device project storage, and aspect-ratio presets. Cloud AI processing is not enabled until real providers are configured.

## Current implementation

- Flutter and Dart with GetX for routes and app state.
- Responsive home shell with mobile bottom navigation and a desktop sidebar.
- Three-page onboarding, guest entry, sign in, account creation, and password reset.
- Firebase email/password and Google sign-in adapters. Firebase platform configuration is required to use account features.
- Searchable catalog of the planned AI tools with an explicit unconfigured-provider state.
- Image import with format and size validation, before/after preview, brightness, contrast, saturation, crop presets, rotate, and flip.
- PNG export through the platform save dialog; success is shown only after the save API returns a file URI.
- Local projects stored with Hive. Rename, duplicate, favorite, delete, reopen, and recent activity work on the current device.
- Template cards use remote reference photography and apply a real crop ratio to the chosen photo.
- Remote Unsplash imagery in the banner, tool cards, editor entry, and template catalog, with a visible fallback when an image cannot load.
- Local onboarding completion state via GetStorage.

## Run locally

1. Install the Flutter SDK matching the Dart constraint in `pubspec.yaml`.
2. Run `flutter pub get`.
3. Configure Firebase using the instructions below.
4. Run `flutter run -d <device>` or `flutter run -d chrome`.

Guest onboarding, local editing, local projects, and export work without Firebase credentials. Account operations show a configuration message until Firebase is initialized. Advanced AI operations remain unavailable until a real provider is connected.

## Firebase setup

1. Create a Firebase project and register separate Android (`ai.pixora.studio`), iOS (`ai.pixora.studio`), and Web apps. Change these identifiers before release if your organization uses a different domain.
2. Enable Email/Password and Google providers in Firebase Authentication.
3. Install FlutterFire CLI and run `flutterfire configure` from this directory.
4. For Android, confirm the generated `google-services.json` is under `android/app` and the Google services Gradle plugin is configured.
5. For iOS, confirm `GoogleService-Info.plist` is included in the Runner target in Xcode.
6. For Web, provide Firebase app identifiers as Dart defines at build time. The app reads `FIREBASE_API_KEY`, `FIREBASE_APP_ID`, `FIREBASE_MESSAGING_SENDER_ID`, and `FIREBASE_PROJECT_ID`; `FIREBASE_AUTH_DOMAIN` and `FIREBASE_STORAGE_BUCKET` are optional. For example, pass `--dart-define=FIREBASE_API_KEY=...` to `flutter run -d chrome` and the equivalent defines to Web builds.
7. Add authorized domains and OAuth client IDs in Firebase/Google Cloud Console.

Do not commit private service account credentials. Firebase client configuration values are app identifiers; backend secrets belong in server environment configuration.

## Architecture plan and phases

The detailed baseline assessment, dependency choices, and sequenced work plan are in [`docs/IMPLEMENTATION_PLAN.md`](docs/IMPLEMENTATION_PLAN.md).

## Platform notes

- The Flutter project includes Android, iOS, Web, desktop, and Linux scaffolds from the original starter. This product targets Android, iOS, and Web.
- Firebase rules, backend authorization, storage, and AI providers are not yet implemented.
- Template presets currently provide channel-specific crop ratios and reference images; they do not claim to be finished text-and-layout designs.
- AI tools intentionally show that they are unconfigured; no generated or edited output is fabricated.
- Remote sample photography requires internet access; local editor/project features do not rely on those images.
