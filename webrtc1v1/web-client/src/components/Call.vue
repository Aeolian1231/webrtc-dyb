<template>
  <Video @streamSuccess="streamSuccess" />
</template>

<script setup>
import Video from '@/components/Video.vue'
import { initSocket } from '@/webrtc/socket'

const userInfo = {
  username: 'u1',   // 你实际用输入框/路由参数即可
  room: 'room1',
}

let conn = null

const streamSuccess = ({ stream, remoteVideoEl }) => {
  conn = initSocket({
    username: userInfo.username,
    room: userInfo.room,
    localStream: stream,
    remoteVideoEl,
  })
}
</script>