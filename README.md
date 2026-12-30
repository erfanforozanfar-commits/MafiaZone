# MAFIA ZONE

**Mafia Zone (مافیا زون)** is an Android-first social deduction game being developed with Unity 6 and C#.

## Unity client
- Unity Editor: **6000.0.87f1** (see `ProjectSettings/ProjectVersion.txt`)
- Language: C#
- First target: Android
- Game rooms: 2D layout with cinematic 2.5D depth, lighting and materials
- Menus: layered 2.5D interface
- Planned room capacity: up to 20 players

## Canonical Unity project location
The Unity project is at the **repository root**. The root contains `Assets/`, `Packages/` and `ProjectSettings/`. Open the repository root in Unity Hub.

The `UnityProject/` directory is an incomplete duplicate skeleton; it is not the build target. The Android GitHub Actions workflow is configured to build the repository root.

## Main folders
- `Assets/MAFIA_ZONE/Scripts/` — C# client foundation
- `Assets/MAFIA_ZONE/Art/AppIcon/` — app icon source
- `Assets/MAFIA_ZONE/Scenes/` — scene setup notes; scene assets still need to be created and validated
- `Packages/` — Unity package manifest
- `ProjectSettings/` — Unity Editor version and project settings
- `Docs/` — architecture, setup checklist and implementation roadmap
- `admin/`, `cloudflare/` — retained legacy admin/backend material, pending separate compatibility and security review

## Current status
The repository contains an initial Unity/C# foundation, navigation and UI scripts, a room seat-layout component, profile data contracts, and Android icon/validation editor scripts. It is **not yet a complete or playable game**. Scenes, prefabs, full UI wiring, authenticated backend services, authoritative multiplayer rules, voice integration and device testing remain to be implemented.

## First-time computer setup
Follow [the Unity setup checklist](Docs/COMPUTER_SETUP_CHECKLIST.md), then use [the implementation roadmap](Docs/IMPLEMENTATION_ROADMAP.md). Install the exact Editor version above and Android Build Support with SDK/NDK and OpenJDK modules.

## Android build workflow
The workflow at `.github/workflows/build-unity-android.yml` is manually triggered and builds the Unity project from the repository root. A valid Unity license secret named `UNITY_LICENSE` is required. A successful build is not guaranteed until the project has been opened, compiled and its Android settings validated in Unity.

## Backup
The pre-migration source is preserved in branch `backup/before-unity-kotlin-removal`.
