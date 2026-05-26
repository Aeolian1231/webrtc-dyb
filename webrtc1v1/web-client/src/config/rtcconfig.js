export const rtcConfig = {
  iceServers: [
    { urls: ['stun:stun.l.google.com:19302'] },
    // 下一步部署 coturn 后再加 turn:
    // {
    //   urls: ['turn:webrtc-dyb.online:3478?transport=udp', 'turn:webrtc-dyb.online:3478?transport=tcp'],
    //   username: 'admin',
    //   credential: '123456',
    // },
  ],
}