# Matcast Android Development Roadmap

This work is being developed on the `android-foundation` branch. The Windows release remains unchanged.

## Goal

Create an Android version of Matcast with both sending and receiving workflows, reusing portable Dart/Flutter logic where it is appropriate and replacing Windows-only native components.

## Platform facts and boundaries

- Google Cast officially supports Android as a Sender platform.
- Google's official Receiver targets are Web Receiver and Android TV Receiver. A regular Android phone is not an officially supported Google Cast Receiver.
- The Android app can send media to Chromecast / Cast-enabled TVs using the Android Sender SDK.
- DLNA receiving on Android is a separate implementation: SSDP discovery/advertising, UPnP device description, AVTransport and RenderingControl SOAP endpoints, and media delivery must all work together.
- Windows DLLs in the portable ZIP cannot be loaded by Android. Android needs its own implementation or compatible Android native libraries.
- Miracast and AirPlay are not part of the first Android milestone.

## Milestones

### A0 — Android foundation
- Add the Android Flutter project and manifest.
- Add Android-specific startup paths; avoid calling desktop-only window APIs on Android.
- Split platform-specific media and native receiver initialization behind platform checks.
- Add an Android CI build so every change can be checked.

### A1 — Android Sender
- Integrate Google's Android Cast Sender SDK through a Flutter platform channel or a maintained Flutter plugin.
- Discover Cast devices, launch the receiver app, load media URLs, and provide play/pause/seek/volume controls.
- Start with media URLs and the Google Default Media Receiver; add a custom Web Receiver only if needed.

### A2 — DLNA Receiver
- Implement a complete UPnP MediaRenderer service on Android.
- Advertise with SSDP and answer M-SEARCH requests.
- Serve a correct device description and SCPD documents.
- Implement AVTransport and RenderingControl SOAP actions and event subscriptions.
- Play received media using an Android-compatible playback backend.
- Test with common DLNA controller apps and devices on the same Wi-Fi network.

### A3 — Experimental Cast receive compatibility
- Investigate whether any supported Android TV / Cast Connect path fits the intended device role.
- Do not label an ordinary Android phone as a Google Cast Receiver unless interoperability is demonstrated on real Cast senders.
- Keep this feature experimental and separate from the supported DLNA receiver.

### A4 — Release
- Add Android permissions, foreground playback/network lifecycle handling, app icon, Japanese UI, and release signing instructions.
- Build and test an APK on a physical Android phone.

## Current source audit

- The supplied `Matcast-Windows-Portable.zip` contains a nested portable Windows distribution (EXE, Flutter assets, and Windows DLLs), not the editable Flutter project.
- The GitHub repository contains the Flutter source.
- Existing `NativeCastBridge` and receiver engine paths depend on Windows-native channels/DLLs and must not be invoked on Android.
- Existing `SsdpService` contains initial SSDP and HTTP device-description code, but it is not yet a complete DLNA MediaRenderer implementation.

## First acceptance criteria

1. Android debug APK builds in CI.
2. App launches without invoking `window_manager` or Windows native channels.
3. Sender can discover a Cast-enabled device and start a media session.
4. DLNA controller can discover Matcast and play a supported media URL.
5. Unsupported Google Cast receive behavior is clearly identified as experimental, not promised.
