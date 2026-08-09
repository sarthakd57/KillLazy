KillLazy - Focus/Blocker Flutter Prototype

This workspace contains a minimal Flutter app prototype that demonstrates:
- Flutter frontend (`lib/main.dart`) for settings and a simple paywall button
- Android native Kotlin components:
  - `AppMonitorAccessibility` (`AccessibilityService`) to detect foreground app launches
  - `UsageStatsHelper` to read recent foreground events via `UsageStatsManager`
  - `MainActivity` wiring a `MethodChannel` for simple platform calls
- Android manifest entries for required permissions and accessibility service

Notes
- This is a scaffold/prototype. To build and run, you need Flutter SDK and Android toolchain installed.
- You must grant Usage Access, Accessibility, and Overlay permissions manually in Settings.
- RevenueCat/Play Billing integration lines are included as examples; add the real keys and Gradle dependency per RevenueCat docs.

Quick run

```bash
# install flutter packages
flutter pub get

# run on connected Android device
flutter run -d <device-id>
```

Files to inspect
- [lib/main.dart](lib/main.dart)
- [android/app/src/main/AndroidManifest.xml](android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/kotlin/com/killlazy/app/MainActivity.kt](android/app/src/main/kotlin/com/killlazy/app/MainActivity.kt)
- [android/app/src/main/kotlin/com/killlazy/app/AppMonitorAccessibility.kt](android/app/src/main/kotlin/com/killlazy/app/AppMonitorAccessibility.kt)
- [android/app/src/main/kotlin/com/killlazy/app/UsageStatsHelper.kt](android/app/src/main/kotlin/com/killlazy/app/UsageStatsHelper.kt)
