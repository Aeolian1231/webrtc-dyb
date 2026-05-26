const http = require('http')
const express = require('express')
const { Server } = require('socket.io')

const app = express()
const httpServer = http.createServer(app)

// 关键：只监听本机，外网不直接暴露 3333（由 Nginx 反代）
httpServer.listen(3333, '127.0.0.1', () => {
  console.log('signal server listening on http://127.0.0.1:3333')
})

const io = new Server(httpServer, {
  // 由于走 Nginx 同域名访问，CORS 这里放开/不放开都行；最小实现先放开
  cors: { origin: '*' },
})

const roomMembers = new Map()

io.on('connection', (socket) => {
  const { query } = socket.handshake
  const { username, room } = query || {}

  if (!username || !room) {
    socket.disconnect(true)
    return
  }

  const members = roomMembers.get(room) || []
  if (members.length >= 2) {
    socket.emit('roomFull')
    socket.disconnect(true)
    return
  }

  const user = { userId: socket.id, username }
  members.push(user)
  roomMembers.set(room, members)

  socket.join(room)
  io.to(room).emit('userList', members)

  socket.on('candidate', (room, candidate) => {
    socket.to(room).emit('candidate', candidate)
  })
  socket.on('offer', (room, offer) => {
    socket.to(room).emit('offer', offer)
  })
  socket.on('answer', (room, answer) => {
    socket.to(room).emit('answer', answer)
  })

  socket.on('disconnect', () => {
    const list = roomMembers.get(room) || []
    const next = list.filter((m) => m.userId !== socket.id)
    roomMembers.set(room, next)
    io.to(room).emit('userList', next)
  })
})