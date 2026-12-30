#if UNITY_EDITOR
using System.IO;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;
using MafiaZone.UI;

namespace MafiaZone.EditorTools
{
    /// <summary>Creates and registers the initial scene before an automated build.</summary>
    public sealed class MafiaZoneSceneBootstrapper : IPreprocessBuildWithReport
    {
        public int callbackOrder => -100;

        public void OnPreprocessBuild(BuildReport report)
        {
            const string folder = "Assets/MAFIA_ZONE/Scenes";
            const string scenePath = folder + "/MainMenu.unity";
            if (!AssetDatabase.IsValidFolder(folder))
                Directory.CreateDirectory(folder);

            var scene = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            var root = new GameObject("MAFIA ZONE Runtime UI");
            root.AddComponent<MafiaZoneRuntimeMenu>();
            EditorSceneManager.SaveScene(scene, scenePath);

            var scenes = new[]
            {
                new EditorBuildSettingsScene(scenePath, true)
            };
            EditorBuildSettings.scenes = scenes;
            AssetDatabase.SaveAssets();
            Debug.Log("MAFIA ZONE MainMenu scene generated and registered for Android build.");
        }
    }
}
#endif