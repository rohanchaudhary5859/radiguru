const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');
const { v4: uuidv4 } = require('uuid');

const authRoutes = require('./routes/auth');
const casesRoutes = require('./routes/cases');
const aiRoutes = require('./routes/ai');
const journalsRoutes = require('./routes/journals');

const app = express();

// Security / middleware
app.use(cors());
app.use(bodyParser.json({ limit: '20mb' }));
app.use(bodyParser.urlencoded({ extended: true }));

// Basic health endpoint
app.get('/health', (req, res) => res.json({ status: 'ok', ts: new Date().toISOString() }));

// API routes
app.use('/api/auth', authRoutes);
app.use('/api/cases', casesRoutes);
app.use('/api/ai', aiRoutes);
app.use('/api/journals', journalsRoutes);

const PORT = process.env.PORT || 8080;

// Create HTTP server and attach WebSocket server to it
const server = require('http').createServer(app);
const WebSocket = require('ws');
const wss = new WebSocket.Server({ server });

wss.on('connection', (ws) => {
  console.log('WebSocket client connected');
  ws.send(JSON.stringify({ type: 'welcome', message: 'Connected to RadiGuru mock WS' }));

  ws.on('message', (msg) => {
    console.log('WS received:', msg.toString());
    // Echo message back
    ws.send(JSON.stringify({ type: 'echo', payload: msg.toString() }));
  });
});

server.listen(PORT, () => {
  console.log(`RadiGuru mock server running on port ${PORT}`);
});
