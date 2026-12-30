using UnityEngine;

namespace MafiaZone.Services
{
    /// <summary>
    /// Attach a concrete Firebase Phone Auth implementation to the registration scene.
    /// This base intentionally contains no fake OTP or local authentication behavior.
    /// </summary>
    public abstract class PhoneAuthenticationProvider : MonoBehaviour, IPhoneAuthenticationService
    {
        public abstract void SendVerificationCode(string phoneNumber, System.Action<string> onCodeSent, System.Action<string> onError);
        public abstract void VerifyCode(string verificationId, string smsCode, System.Action<Core.PlayerProfileData> onSuccess, System.Action<string> onError);
    }
}