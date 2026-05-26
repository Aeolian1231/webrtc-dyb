import { io } from 'socket.io-client'

export const rtcConfig = {
  iceServers: [
    { urls: ['stun:stun.l.google.com:19302'] },
    {
      urls: [
        'turn:webrtc-dyb.online:3478?transport=udp',
        'turn:webrtc-dyb.online:3478?transport=tcp',
      ],
      username: 'admin',
      credential: '123456',
    },
  ],
}

export function startCall({ username, room, localStream, remoteVideoEl }) {
  let pc = null

  const socket = io('/', {
    path: '/socket.io',
    transports: ['websocket'],
    query: { username, room },
  })

  const ensurePc = () => {
    if (pc) return pc
    pc = new RTCPeerConnection(rtcConfig)

    localStream.getTracks().forEach((t) => pc.addTrack(t, localStream))

    pc.ontrack = (e) => {
      remoteVideoEl.srcObject = e.streams[0]
      remoteVideoEl.oncanplay = () => remoteVideoEl.play()
    }

    pc.onicecandidate = (event) => {
      if (event.candidate) socket.emit('candidate', room, event.candidate)
    }

    return pc
  }

  const sendOffer = async () => {
    const _pc = ensurePc()
    const offer = await _pc.createOffer()
    await _pc.setLocalDescription(offer)
    socket.emit('offer', room, offer)
  }

  const sendAnswer = async (offer) => {
    const _pc = ensurePc()
    await _pc.setRemoteDescription(offer)
    const answer = await _pc.createAnswer()
    await _pc.setLocalDescription(answer)
    socket.emit('answer', room, answer)
  }

  socket.on('userList', async (members) => {
    if (!members || members.length < 2) {
      remoteVideoEl.srcObject = null
      return
    }
    if (members[0]?.username === username) await sendOffer()
  })

  socket.on('offer', async (offer) => {
    await sendAnswer(offer)
  })

  socket.on('answer', async (answer) => {
    const _pc = ensurePc()
    await _pc.setRemoteDescription(answer)
  })

  socket.on('candidate', async (candidate) => {
    const _pc = ensurePc()
    await _pc.addIceCandidate(candidate)
  })

  socket.on('roomFull', () => alert('房间已满（最多2人）'))

  const stop = () => {
    try { socket.disconnect() } catch {}
    if (pc) {
      pc.close()
      pc = null
    }
    remoteVideoEl.srcObject = null
  }

  return { socket, stop }
}
