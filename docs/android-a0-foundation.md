# Android A0 — Foundation

## What this change does

- Prevents Windows window-management calls from running on Android.
- Prevents the existing Windows-native receiver services from auto-starting on Android.
- Keeps the Windows receiver path unchanged.
- Adds a repeatable PowerShell bootstrap/build script for generating Flutter's Android runner files.

## Generate and build on Windows

From the repository root, with Flutter and the Android SDK installed:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\bootstrap_android.ps1
```

The script runs `flutter create --platforms=android --org jp.yuuki.matcast .`, resolves packages, and builds a debug APK.

Expected output:

`build\app\outputs\flutter-apk\app-debug.apk`

## Current limitations

This is a foundation build, not a functional sender/receiver release yet.

- Google Cast sending is not implemented in this milestone.
- Android DLNA receiving is not implemented in this milestone.
- Google Cast receiving on a regular Android phone remains experimental and is not promised.
- Existing Windows DLLs are not used on Android.
- The existing receiver UI is retained temporarily; Android-specific sender and receiver screens are later milestones.

## Next steps

1. Generate Android project files and confirm the debug APK builds.
2. Add Android network permissions and lifecycle handling.
3. Add the Android Cast Sender SDK integration.
4. Implement and test a complete DLNA MediaRenderer.
