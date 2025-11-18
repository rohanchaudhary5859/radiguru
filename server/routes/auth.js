const express = require('express');
const router = express.Router();
const { v4: uuidv4 } = require('uuid');

// In-memory users store (mock)
const users = [];

// POST /api/auth/signup
router.post('/signup', (req, res) => {
  const { fullName, email, password, speciality } = req.body;
  if (!email || !password) return res.status(400).json({ error: 'Missing fields' });
  const existing = users.find(u => u.email === email);
  if (existing) return res.status(409).json({ error: 'User exists' });

  const user = { id: uuidv4(), fullName, email, speciality, token: `token_${Math.random().toString(36).substring(2,10)}` };
  users.push(user);
  res.json({ user, token: user.token });
});

// POST /api/auth/login
router.post('/login', (req, res) => {
  const { email, password } = req.body;
  const user = users.find(u => u.email === email);
  if (!user) return res.status(401).json({ error: 'Invalid credentials' });
  // NOTE: password check is mocked
  res.json({ user, token: user.token });
});

module.exports = router;
