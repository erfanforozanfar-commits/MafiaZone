# MAFIA ZONE — Unity Migration

## Target
- Engine: Unity 6, Editor version **6000.0.87f1** (source of truth: `ProjectSettings/ProjectVersion.txt`)
- Language: C#
- First platform: Android
- Visual direction: 2D gameplay with cinematic 2.5D backgrounds, lighting, shadows and materials.

## Canonical project root
The Unity project is the repository root because `Assets/`, `Packages/` and `ProjectSettings/` are present there. The `UnityProject/` folder is an incomplete duplicate skeleton and must not be used as the build path.

## Migration status
- Legacy Kotlin/Jetpack Compose source and native Android Gradle build definitions were removed from the main branch.
- Flutter/Dart room screen was removed in the earlier migration.
- Unity C# starter scripts and editor validation utilities are present under `Assets/`.
- Existing web admin and Cloudflare/Firebase files are retained for separate compatibility and security review.
- Existing app imagery is retained as reference material until reviewed and imported into Unity where appropriate.

## Not yet complete
This is a starter Unity foundation, not a finished playable game. The Editor must open and compile the project; scenes, prefabs and UI references must be created and validated; Android Player Settings must be configured; and an APK must be tested on a device. Online multiplayer, authentication, server-authoritative game rules, voice, moderation and payment systems are not production-ready.

## Build
The GitHub Actions workflow uses the repository root as `projectPath` and Unity version `6000.0.87f1`. It requires a valid `UNITY_LICENSE` Actions secret. The workflow must be run and its logs reviewed before claiming a successful build.

## Backup
The pre-migration source is preserved in branch `backup/before-unity-kotlin-removal`.
