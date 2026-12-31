# Mafia Zone

Mafia Zone is an Android-first online Mafia game application. The active migration direction is **Flutter + Dart**.

## Flutter client foundation

- Framework: Flutter
- Language: Dart
- Target: Android first
- UI direction: Persian RTL, dark surfaces, red accents
- Initial areas: Home, Rooms, Messages, Profile

## Getting started

Install the Flutter SDK and Android toolchain, then run:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

If Android platform files are not present in the checkout, generate them from the repository root with:

```bash
flutter create --platforms=android .
```

## Migration status

The `flutter-migration` branch contains the first Flutter application shell and a basic widget smoke test. It is a foundation, not a finished or production-ready game.

The previous Unity/C# implementation and existing backend/admin assets are intentionally retained on this branch while their features and service contracts are reviewed and ported. Do not remove those assets until the corresponding Flutter features have been implemented and verified.

## Planned implementation order

1. Flutter foundation and design system.
2. Phone registration and secure OTP verification using a trusted server provider.
3. Player profile and persistent account state.
4. Real room listing, room creation, membership and server-authoritative game flow.
5. Text/voice communication and moderation.
6. Store, wallet, ranking, notifications and admin integration.
7. Android release build and end-to-end testing.

## Important

A visible screen is not proof of a working backend. Authentication, payments, room state, voting and game roles must be enforced by trusted server-side services. Never place provider secrets or privileged credentials in the mobile app.
