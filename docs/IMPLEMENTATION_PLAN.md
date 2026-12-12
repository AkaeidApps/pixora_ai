# PIXORA AI implementation plan

## Project assessment

The workspace started as a stock Flutter counter application. It already had Flutter platform scaffolding for Android, iOS, and Web, a single `lib/main.dart`, the default counter widget test, and Flutter lint configuration. There was no feature code, backend, Firebase project configuration, storage rules, API layer, design system, or project-specific guidance. The workspace's `.git` entry is not a usable Git repository in this environment, so changes cannot be summarized with `git diff` or a commit.

The existing platform scaffolds are preserved. This first implementation adds a modular Flutter feature structure and keeps remote AI operations unavailable until real providers are configured.

## Architecture plan

### Flutter client

- `lib/src/app.dart`: GetMaterialApp routes and application setup.
- `lib/src/core/theme`: design tokens and Material 3 theme.
- `lib/src/core/widgets`: reusable brand and presentation widgets.
- `lib/src/features/<feature>`: feature UI, controllers, and services.
- GetX handles route transitions and observable state; services own Firebase and future API interactions.
- Local onboarding state is stored using GetStorage. Editing data will later use an explicit project/edit-operation model.

### Cloud services (planned)

- Firebase Authentication for identity; ID tokens will authorize FastAPI calls.
- Firestore and Firebase Storage for per-user metadata and private image assets, guarded by owner-scoped rules.
- FastAPI as the trusted API boundary, with provider interfaces and asynchronous job tracking for expensive processing.
- Secrets and credit enforcement remain server-side. Flutter will not hold inference provider credentials.

## Dependency list

### Added for Phases 1–2

- `get`: navigation, dependency management, and observable UI state.
- `get_storage`: local onboarding completion state.
- `firebase_core`, `firebase_auth`: Firebase initialization and account flows.
- `google_sign_in`: native Google identity flow; Web uses Firebase's popup provider.
- `file_picker`: cross-platform image import and export save dialogs.
- `image`: local image decoding, color adjustments, crop, rotate, flip, and PNG encoding.
- `hive_flutter`: persistent local project records and image bytes on supported platforms.
- `cupertino_icons`: retained from the starter for platform icon compatibility.

### Planned for later phases (not added yet)

- `file_picker` or `image_picker`: image import, selected per platform requirements.
- `image`: basic cross-platform image operations where suitable.
- `cloud_firestore`, `firebase_storage`: cloud project sync after rules and ownership flows exist.
- `http` or `dio`: typed FastAPI client, auth token injection, timeouts, and upload progress.
- FastAPI backend: `fastapi`, `uvicorn`, `pydantic-settings`, `firebase-admin`, `Pillow`, and provider/model-specific dependencies selected per feature.

External AI model dependencies will be documented when selected; no inference model is bundled in this phase.

## Phase-by-phase task list

1. **Project initialization, architecture, design system** — inspect and preserve scaffold; establish brand tokens, reusable UI foundation, routes, and feature folders. **Status: implemented.**
2. **Onboarding, authentication, navigation, dashboard** — three onboarding pages; Firebase email/Google adapters; guest entry; forgot password; local profile setup; responsive five-item nav and tool dashboard. **Status: implemented, Firebase credentials still required.**
3. **Image picker, preview, local photo editor** — platform image import, validation, preview, local editor state, basic crop/rotate/adjustments. **Status: implemented for the current local edit set; text/layers and broader export controls remain later work.**
4. **Background remover and transparent export** — provider interface and real segmentation integration; mask refinement, backgrounds, comparison, PNG write/share.
5. **FastAPI integration and provider system** — API client, token verification, upload validation, health/jobs APIs, provider configuration and useful failure handling.
6. **Object remover and image enhancer** — brush masks, undo/redo, inpainting provider, local adjustment pipeline and enhancement options.
7. **AI background and product photography** — real configured image generation, subject preservation pipeline, presets and variations.
8. **Advanced editor and layers** — non-destructive transform/layer model, text/shapes, properties, autosave, recovery, responsive canvas.
9. **Projects, cloud sync, templates** — local projects and aspect-ratio templates implemented; Firestore/storage sync and per-user rules remain. **Status: local portion implemented.**
10. **Batch processing and advanced AI tools** — bounded job queue, progress/retry/cancel, recolor, shadows, fashion and ghost mannequin provider integrations.
11. **Credits, subscriptions, account management** — server-authoritative balance and transaction ledger, verified store purchases, restore flow.
12. **Testing, optimization, deployment** — tests across service/widget/integration layers, Android/iOS/Web builds, performance checks, API docs and release/deployment guide.

Phases will be completed sequentially. Advanced model features will remain visibly unavailable until a real provider is configured and can return actual output.

## Verification status

- Theme and logo render from shared design tokens.
- Onboarding can progress, sign in, or continue as a guest.
- Email sign in/account creation/password reset use Firebase Auth when initialized and surface useful errors otherwise.
- Google sign-in is wired for native platforms and Firebase popup on Web when the provider is configured.
- Home, Create, Projects, Templates, and Profile can be navigated on narrow and wide layouts.
- The 12 AI tool entries open feature information without claiming that AI has processed an image.
- Local photo import, transforms, project persistence, template crop presets, rename/duplicate/favorite/delete, and PNG export are wired to real operations.
- `flutter analyze`: passed with no issues.
- `flutter build web --no-pub`: passed. Flutter reports existing package incompatibilities for optional WebAssembly builds; the standard Web build succeeds.
- Widget and image-transform unit tests are present for navigation, honest provider messaging, and real aspect-ratio cropping. The runner cannot bind its localhost test server in this sandbox (`Operation not permitted`), so those tests need a normal local test environment.
- Android debug build was attempted but Gradle cannot create its cache lock under the read-only `/home/akaid/.gradle`; network access is unavailable to fetch the wrapper distribution into a writable cache.
- iOS build was not run because this environment is Linux and lacks Xcode.

## Known setup limitation

The installed Flutter SDK and Gradle caches live under read-only home directories. Analysis and Web build were run through a temporary writable Flutter SDK view under `/tmp`; test execution still needs localhost socket access. Firebase app configuration is not present in this repository yet.
