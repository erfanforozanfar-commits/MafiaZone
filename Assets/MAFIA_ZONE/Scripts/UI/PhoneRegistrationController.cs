using System.Text.RegularExpressions;
using UnityEngine;
using UnityEngine.UI;
using MafiaZone.Services;
using MafiaZone.Core;

namespace MafiaZone.UI
{
    /// <summary>Phone registration UI. Authentication is delegated to a trusted SMS provider.</summary>
    public sealed class PhoneRegistrationController : MonoBehaviour
    {
        [Header("Provider")]
        [SerializeField] private PhoneAuthenticationProvider authenticationProvider;

        [Header("UI")]
        [SerializeField] private InputField phoneInput;
        [SerializeField] private InputField codeInput;
        [SerializeField] private Button sendCodeButton;
        [SerializeField] private Button verifyCodeButton;
        [SerializeField] private Text statusText;
        [SerializeField] private GameObject codeSection;

        private string verificationId;
        private bool requestPending;

        private void Awake()
        {
            if (sendCodeButton != null) sendCodeButton.onClick.AddListener(SendCode);
            if (verifyCodeButton != null) verifyCodeButton.onClick.AddListener(VerifyCode);
            if (codeSection != null) codeSection.SetActive(false);
            SetStatus("شماره موبایل را با کد کشور وارد کنید.");
        }

        private void OnDestroy()
        {
            if (sendCodeButton != null) sendCodeButton.onClick.RemoveListener(SendCode);
            if (verifyCodeButton != null) verifyCodeButton.onClick.RemoveListener(VerifyCode);
        }

        public void SendCode()
        {
            if (requestPending) return;
            if (authenticationProvider == null)
            {
                SetStatus("سرویس امن پیامک هنوز به پروژه متصل نشده است.");
                return;
            }

            var phone = phoneInput != null ? phoneInput.text.Trim().Replace(" ", "").Replace("-", "") : "";
            if (!Regex.IsMatch(phone, @"^\+[1-9][0-9]{7,14}$"))
            {
                SetStatus("شماره را با کد کشور وارد کنید؛ مانند ‎+98...");
                return;
            }

            SetBusy(true);
            authenticationProvider.SendVerificationCode(phone,
                id =>
                {
                    verificationId = id;
                    if (codeSection != null) codeSection.SetActive(true);
                    SetBusy(false);
                    SetStatus("درخواست ارسال کد ثبت شد. پیامک را بررسی کنید.");
                },
                error =>
                {
                    SetBusy(false);
                    SetStatus(string.IsNullOrWhiteSpace(error) ? "ارسال کد ناموفق بود." : error);
                });
        }

        public void VerifyCode()
        {
            if (requestPending) return;
            if (authenticationProvider == null)
            {
                SetStatus("سرویس امن پیامک هنوز به پروژه متصل نشده است.");
                return;
            }
            if (string.IsNullOrEmpty(verificationId))
            {
                SetStatus("ابتدا درخواست کد تأیید را ثبت کنید.");
                return;
            }

            var code = codeInput != null ? codeInput.text.Trim() : "";
            if (!Regex.IsMatch(code, @"^[0-9]{4,8}$"))
            {
                SetStatus("کد پیامک را درست وارد کنید.");
                return;
            }

            SetBusy(true);
            authenticationProvider.VerifyCode(verificationId, code,
                profile =>
                {
                    SetBusy(false);
                    if (profile == null)
                    {
                        SetStatus("ورود انجام شد، اما اطلاعات پروفایل دریافت نشد.");
                        return;
                    }
                    AppRuntimeState.SetProfile(profile);
                    AppRuntimeState.SaveCurrentProfile();
                    SetStatus("شماره تأیید شد و پروفایل ذخیره شد.");
                },
                error =>
                {
                    SetBusy(false);
                    SetStatus(string.IsNullOrWhiteSpace(error) ? "کد تأیید معتبر نیست." : error);
                });
        }

        private void SetBusy(bool busy)
        {
            requestPending = busy;
            if (sendCodeButton != null) sendCodeButton.interactable = !busy;
            if (verifyCodeButton != null) verifyCodeButton.interactable = !busy;
        }

        private void SetStatus(string message)
        {
            if (statusText != null) statusText.text = message;
        }
    }
}