# Streamly Gaming Studio

Flutter starter project for a mobile-first OBS-style gaming streaming studio.
This package is designed to be uploaded manually to your GitHub repository and built in GitHub Actions.

## Current scope
- Dark Neon Purple design system
- Responsive portrait / landscape dashboard
- Studio preview, scenes, sources, audio mixer and stream controls
- UI interactions for scene selection, source toggles, mic mute and orientation preview
- GitHub Actions workflow to generate a debug APK artifact

## Important
This is the **application foundation/UI MVP**, not a finished streaming encoder.
Android screen capture, audio capture, video composition and RTMP output are separate native-engine milestones.
The UI must not be represented as a working live-streaming engine yet.

## Upload to GitHub
1. Extract this ZIP.
2. Upload the contents of this folder (not the outer folder) to the root of:
   `https://github.com/prawirairfan/streamly-gaming-studio`
3. Commit to the `main` branch.
4. Open the repository's **Actions** tab.
5. Run **Build Android APK** or push a commit and wait for the workflow.
6. Download the `streamly-debug-apk` artifact from the completed workflow run.

## Local development (optional)
Install Flutter SDK, then run:
```bash
flutter pub get
flutter run
```

## Android requirements
The cloud workflow currently uses Flutter stable and builds a debug APK for device testing.
A release AAB requires a securely configured Android signing key and GitHub Actions secrets.
Never commit keystores, passwords, API keys, or signing credentials.

## Planned next milestones
1. Android MediaProjection capture service (with required user consent and foreground-service lifecycle).
2. CameraX facecam source.
3. Audio capture/mixing with Android playback-capture limitations respected.
4. Video composition and hardware encoding.
5. RTMP output and reconnect/error handling.
6. iOS ReplayKit implementation.
