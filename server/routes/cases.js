const express = require('express');
const router = express.Router();
const { v4: uuidv4 } = require('uuid');
const multer = require('multer');
const upload = multer({ storage: multer.memoryStorage() });

// In-memory cases
const casesStore = [];

// GET /api/cases
router.get('/', (req, res) => {
  // simple pagination
  const page = parseInt(req.query.page || '0');
  const limit = Math.min(parseInt(req.query.limit || '20'), 100);
  const start = page * limit;
  const items = casesStore.slice(start, start + limit);
  res.json({ items, total: casesStore.length });
});

// GET /api/cases/:id
router.get('/:id', (req, res) => {
  const c = casesStore.find(x => x.id === req.params.id);
  if (!c) return res.status(404).json({ error: 'Not found' });
  res.json(c);
});

// POST /api/cases - create case (JSON)
router.post('/', (req, res) => {
  const payload = req.body;
  const now = new Date().toISOString();
  const newCase = Object.assign({ id: uuidv4(), createdAt: now, updatedAt: now }, payload);
  casesStore.unshift(newCase);
  res.json(newCase);
});

// POST /api/cases/upload - upload media files (multipart)
router.post('/upload', upload.array('files', 10), (req, res) => {
  // For the mock server, we don't persist files. We return mocked URLs and ids.
  if (!req.files || req.files.length === 0) return res.status(400).json({ error: 'No files uploaded' });
  const results = req.files.map((f) => ({ id: uuidv4(), filename: f.originalname, url: `https://mock.radiguru.local/media/${uuidv4()}` }));
  res.json({ uploaded: results });
});

module.exports = router;
