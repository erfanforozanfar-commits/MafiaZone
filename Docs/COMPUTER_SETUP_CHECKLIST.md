# Mafia Zone — Computer Setup Checklist

This checklist is for the first time a Windows computer is available. Use the Android phone for repository review and planning; Unity Editor installation and Android builds require a computer.

## 1. Check the computer
- Use 64-bit Windows 10/11. Windows 7 is not a suitable target for Unity 6.
- 8 GB RAM is a constrained starting point; 16 GB or more is preferable.
- Keep ample free disk space for the Editor, Android modules, project imports and build caches.

## 2. Install Unity Hub and the exact Editor
1. Install Unity Hub from https://unity.com/download
2. Install Unity Editor **6000.0.87f1**, matching `ProjectSettings/ProjectVersion.txt`.
3. Include these modules:
   - Android Build Support
   - Android SDK & NDK Tools
   - OpenJDK
4. Do not select another Editor version unless the project version is deliberately upgraded and committed.

## 3. Install C# editing tools
- Install Visual Studio 2022 Community or another Unity-supported C# editor.
- If using Visual Studio, include the **Game development with Unity** workload.
- In Unity, set the external script editor in Preferences > External Tools.
- Unity compiles the project's C# scripts; a separate standalone C# compiler setup is not needed for normal Unity work.

## 4. Open the correct project
1. Clone or download https://github.com/erfanforozanfar-commits/MafiaZone
2. In Unity Hub choose **Add > Add project from disk**.
3. Select the top-level `MafiaZone` folder containing `Assets`, `Packages` and `ProjectSettings`.
4. Do **not** select the nested `UnityProject` folder; it is an incomplete duplicate skeleton.
5. Let Unity resolve packages and import assets. Wait for compilation to finish.
6. Record any Console errors before changing code.

## 5. First validation
- Confirm Editor version 6000.0.87f1.
- Confirm the project opens without compile errors.
- Run **MAFIA ZONE > Validate Project** if the menu item is available.
- Check Android Player Settings and package identifier.
- Create and wire scenes described in `Assets/MAFIA_ZONE/Scenes/README.md`.
- Build and install a development APK on a test device before treating the build as verified.

## 6. Project safety
- Keep credentials, signing keys and server secrets out of the Unity client and Git history.
- Do not claim online features work until a real backend is connected and tested.
- Use Git branches and commits for changes. Avoid syncing the live Unity working folder through consumer cloud-drive sync; use version control.

## Official reference
Unity's project structure uses `Assets` for content, `Packages` for package declarations and `ProjectSettings` for project configuration: https://docs.unity.com/en-us/engine/6000.6/manual/get-started/project-configuration/default-directories
