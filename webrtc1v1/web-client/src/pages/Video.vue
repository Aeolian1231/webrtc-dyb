<template>
  <div style="padding:16px;">
    <div style="display:flex; gap:12px; flex-wrap:wrap;">
      <div>
        <h3>Local</h3>
        <video ref="localRef" autoplay playsinline muted style="width:360px;height:240px;background:#000;"></video>
      </div>
      <div>
        <h3>Remote</h3>
        <video ref="remoteRef" autoplay playsinline style="width:360px;height:240px;background:#000;"></video>
      </div>
    </div>
    <p>username: {{ username }} | room: {{ room }}</p>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { startCall } from '../webrtc/socket'

const localRef = ref(null)
const remoteRef = ref(null)

const username = 'u' + Math.floor(Math.random() * 10000)
const room = 'room1'

onMounted(async () => {
  try {
    const stream = await navigator.mediaDevices.getUserMedia({ video: true, audio: true })
    localRef.value.srcObject = stream

    // 先保证本地画面出来，再启动信令/通话
    startCall({
      username,
      room,
      localStream: stream,
      remoteVideoEl: remoteRef.value,
    })
  } catch (e) {
    console.error('getUserMedia failed:', e)
    alert('获取摄像头/麦克风失败：' + e.name)
  }
})
</script>
