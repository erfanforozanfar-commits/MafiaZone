# Mafia Zone — Implementation Roadmap

A stage is complete only after its acceptance checks pass.

## Stage 0 — Repository and Editor readiness
- [x] Confirm canonical Unity root contains Assets, Packages and ProjectSettings.
- [x] Pin documented Editor version to 6000.0.87f1.
- [x] Point Android workflow at repository root.
- [ ] Open the project in that exact Unity Editor and resolve compile/package errors.
- [ ] Validate Android toolchain and produce a first development build.

Acceptance: project opens cleanly in Unity and a development APK installs on a test device.

## Stage 1 — Core app shell
- [ ] Create MainMenu, GameRoom and OfflineStory scenes.
- [ ] Wire navigation, safe-area layout and responsive orientation.
- [ ] Build reusable panel, button, modal and profile components.
- [ ] Apply black, red and white Mafia Zone design with cinematic 2.5D depth.
- [ ] Verify app icon and Android launch presentation.

Acceptance: primary screens navigate without missing references or placeholder-only controls.

## Stage 2 — Room presentation and offline prototype
- [ ] Build room background and up to 20 player seats.
- [ ] Add player status, ready state, text chat presentation and round-phase UI.
- [ ] Implement a local-only prototype flow.
- [ ] Separate local prototype behavior from online authoritative game state.

Acceptance: a complete local test round can be demonstrated without pretending it is online multiplayer.

## Stage 3 — Secure online foundation
- [ ] Select backend host and deployment region after checking availability, cost, privacy and operations.
- [ ] Implement phone authentication through a trusted provider; never store OTP secrets in the client.
- [ ] Add authenticated profile and room APIs.
- [ ] Implement server-authoritative room membership, role assignment, voting and round transitions.
- [ ] Add rate limits, validation, audit events, reporting and blocking controls.

Acceptance: test accounts can join a room and the server validates all game-critical actions.

## Stage 4 — Chat and social features
- [ ] Implement moderated text chat with report/block tools.
- [ ] Evaluate voice options only after privacy, safety, moderation and cost review.
- [ ] Add profile, friends and messaging with privacy controls.
- [ ] Add user-controlled notification preferences.

Acceptance: social features have working permissions, moderation and abuse reporting.

## Stage 5 — Store and administration
- [ ] Define a transparent virtual-item economy without gambling mechanics.
- [ ] Keep any future purchase validation and transaction history server-side.
- [ ] Add cosmetic inventory and documented ranking rules.
- [ ] Secure the admin panel with role-based access and audit logs.

Acceptance: balances and entitlements cannot be changed by trusting client-side values.

## Stage 6 — Release readiness
- [ ] Security and privacy review.
- [ ] Performance tests on supported Android devices.
- [ ] Accessibility, localization and network-failure testing.
- [ ] Crash reporting and backup/restore procedures.
- [ ] Signed release build and store compliance review.

Acceptance: documented test results, no known critical security issues, and reproducible release build.

## Current limitations
The repository is a foundation only. It does not yet provide production authentication, online multiplayer, voice, payments, or a verified APK. Do not commit credentials or real user data.
