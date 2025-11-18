const express = require('express');
const router = express.Router();
const { v4: uuidv4 } = require('uuid');

const journals = [];

// GET /api/journals
router.get('/', (req, res) => {
  res.json({ items: journals });
});

// POST /api/journals
router.post('/', (req, res) => {
  const payload = req.body;
  const now = new Date().toISOString();
  const j = Object.assign({ id: uuidv4(), createdAt: now, updatedAt: now, caseIds: [] }, payload);
  journals.unshift(j);
  res.json(j);
});

module.exports = router;
