using UnityEngine;
using UnityEngine.UI;
using MafiaZone.Core;

namespace MafiaZone.UI
{
    /// <summary>Creates the first usable navigation shell when the MainMenu scene starts.</summary>
    public sealed class MafiaZoneRuntimeMenu : MonoBehaviour
    {
        private static readonly Color Background = new Color(0.035f, 0.035f, 0.045f);
        private static readonly Color Panel = new Color(0.09f, 0.075f, 0.085f);
        private static readonly Color Accent = new Color(0.72f, 0.08f, 0.12f);
        private Text heading;
        private Text description;

        private void Start()
        {
            BuildInterface();
            Show(AppSection.Home);
        }

        private void BuildInterface()
        {
            var canvasObject = new GameObject("MAFIA ZONE Canvas", typeof(Canvas), typeof(CanvasScaler), typeof(GraphicRaycaster));
            var canvas = canvasObject.GetComponent<Canvas>();
            canvas.renderMode = RenderMode.ScreenSpaceOverlay;
            var scaler = canvasObject.GetComponent<CanvasScaler>();
            scaler.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
            scaler.referenceResolution = new Vector2(1080, 1920);
            scaler.matchWidthOrHeight = 0.5f;

            var background = CreateImage("Background", canvasObject.transform, Background);
            Stretch(background.rectTransform);

            var content = CreatePanel("Content", canvasObject.transform, Panel);
            content.anchorMin = new Vector2(0.07f, 0.24f);
            content.anchorMax = new Vector2(0.93f, 0.82f);
            content.offsetMin = Vector2.zero;
            content.offsetMax = Vector2.zero;

            heading = CreateText("Heading", content.transform, "MAFIA ZONE", 54, Color.white, TextAnchor.MiddleCenter);
            heading.rectTransform.anchorMin = new Vector2(0.05f, 0.76f);
            heading.rectTransform.anchorMax = new Vector2(0.95f, 0.96f);
            heading.rectTransform.offsetMin = heading.rectTransform.offsetMax = Vector2.zero;

            description = CreateText("Description", content.transform, "", 30, new Color(0.88f, 0.86f, 0.86f), TextAnchor.MiddleCenter);
            description.rectTransform.anchorMin = new Vector2(0.08f, 0.35f);
            description.rectTransform.anchorMax = new Vector2(0.92f, 0.72f);
            description.rectTransform.offsetMin = description.rectTransform.offsetMax = Vector2.zero;

            var menu = CreatePanel("Navigation", canvasObject.transform, new Color(0.07f, 0.065f, 0.075f));
            menu.anchorMin = new Vector2(0.07f, 0.055f);
            menu.anchorMax = new Vector2(0.93f, 0.205f);
            menu.offsetMin = menu.offsetMax = Vector2.zero;

            var layout = menu.gameObject.AddComponent<VerticalLayoutGroup>();
            layout.padding = new RectOffset(18, 18, 18, 18);
            layout.spacing = 12;
            layout.childControlWidth = true;
            layout.childControlHeight = true;
            layout.childForceExpandWidth = true;
            layout.childForceExpandHeight = true;

            AddButton(menu.transform, "خانه", AppSection.Home);
            AddButton(menu.transform, "اتاق‌های بازی", AppSection.GameRooms);
            AddButton(menu.transform, "فروشگاه", AppSection.Shop);
            AddButton(menu.transform, "پیام‌رسان", AppSection.Messenger);
            AddButton(menu.transform, "پروفایل", AppSection.Profile);
            AddButton(menu.transform, "بازی آفلاین", AppSection.OfflineStory);

            if (FindObjectOfType<UnityEngine.EventSystems.EventSystem>() == null)
                new GameObject("EventSystem", typeof(UnityEngine.EventSystems.EventSystem), typeof(UnityEngine.EventSystems.StandaloneInputModule));
        }

        private void AddButton(Transform parent, string label, AppSection section)
        {
            var buttonObject = new GameObject("Button - " + label, typeof(Image), typeof(Button), typeof(LayoutElement));
            buttonObject.transform.SetParent(parent, false);
            var image = buttonObject.GetComponent<Image>();
            image.color = Accent;
            var button = buttonObject.GetComponent<Button>();
            button.targetGraphic = image;
            button.onClick.AddListener(() => Show(section));
            buttonObject.GetComponent<LayoutElement>().preferredHeight = 76;

            var text = CreateText("Label", buttonObject.transform, label, 27, Color.white, TextAnchor.MiddleCenter);
            Stretch(text.rectTransform);
        }

        private void Show(AppSection section)
        {
            heading.text = section == AppSection.Home ? "MAFIA ZONE" : SectionTitle(section);
            description.text = SectionDescription(section);
        }

        private static string SectionTitle(AppSection section)
        {
            switch (section)
            {
                case AppSection.GameRooms: return "اتاق‌های بازی";
                case AppSection.Shop: return "فروشگاه";
                case AppSection.Messenger: return "پیام‌رسان";
                case AppSection.Profile: return "پروفایل";
                case AppSection.OfflineStory: return "بازی آفلاین";
                default: return "خانه";
            }
        }

        private static string SectionDescription(AppSection section)
        {
            switch (section)
            {
                case AppSection.Home: return "به مافیا زون خوش آمدید";
                case AppSection.GameRooms: return "اتاق‌های آنلاین پس از اتصال سرویس بازی فعال می‌شوند.";
                case AppSection.Shop: return "فروشگاه و موجودی حساب در مرحله اتصال به سرویس قرار دارند.";
                case AppSection.Messenger: return "پیام‌رسان پس از راه‌اندازی سرویس ارتباطی فعال می‌شود.";
                case AppSection.Profile: return "پروفایل محلی دستگاه در نسخه پایه قابل آماده‌سازی است.";
                case AppSection.OfflineStory: return "بخش بازی آفلاین هنوز در حال توسعه است.";
                default: return "";
            }
        }

        private static RectTransform CreatePanel(string name, Transform parent, Color color)
        {
            var image = CreateImage(name, parent, color);
            return image.rectTransform;
        }

        private static Image CreateImage(string name, Transform parent, Color color)
        {
            var item = new GameObject(name, typeof(RectTransform), typeof(CanvasRenderer), typeof(Image));
            item.transform.SetParent(parent, false);
            var image = item.GetComponent<Image>();
            image.color = color;
            return image;
        }

        private static Text CreateText(string name, Transform parent, string value, int size, Color color, TextAnchor alignment)
        {
            var item = new GameObject(name, typeof(RectTransform), typeof(CanvasRenderer), typeof(Text));
            item.transform.SetParent(parent, false);
            var text = item.GetComponent<Text>();
            text.text = value;
            text.font = Resources.GetBuiltinResource<Font>("Arial.ttf");
            text.fontSize = size;
            text.color = color;
            text.alignment = alignment;
            text.horizontalOverflow = HorizontalWrapMode.Wrap;
            text.verticalOverflow = VerticalWrapMode.Overflow;
            return text;
        }

        private static void Stretch(RectTransform rect)
        {
            rect.anchorMin = Vector2.zero;
            rect.anchorMax = Vector2.one;
            rect.offsetMin = rect.offsetMax = Vector2.zero;
        }
    }
}