using System;
using System.Collections.Generic;
using MafiaZone.Core;

namespace MafiaZone.Services
{
    public interface IAuthenticationService
    {
        bool IsSignedIn { get; }
        void SignIn(string userName, Action<PlayerProfileData> onSuccess, Action<string> onError);
        void SignOut(Action onComplete);
    }

    /// <summary>
    /// Phone sign-in contract. A provider must use Firebase Phone Auth or another
    /// trusted SMS identity service; never generate or validate OTP codes locally.
    /// </summary>
    public interface IPhoneAuthenticationService
    {
        void SendVerificationCode(string phoneNumber, Action<string> onCodeSent, Action<string> onError);
        void VerifyCode(string verificationId, string smsCode, Action<PlayerProfileData> onSuccess, Action<string> onError);
    }

    public interface IRoomService
    {
        void GetRooms(Action<IReadOnlyList<RoomSummary>> onSuccess, Action<string> onError);
        void CreatePrivateRoom(string roomName, int capacity, Action<RoomSummary> onSuccess, Action<string> onError);
        void JoinRoom(string roomId, Action onSuccess, Action<string> onError);
        void LeaveRoom(Action onComplete);
    }

    public interface IChatService
    {
        event Action<string, string> MessageReceived;
        void SendMessage(string roomId, string message, Action<string> onError);
    }

    public interface IVoiceChatService
    {
        bool IsConnected { get; }
        void Connect(string roomId, Action onSuccess, Action<string> onError);
        void Disconnect();
    }
}
