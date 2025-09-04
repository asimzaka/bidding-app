const express = require('express');
const db = require('../config/db');

const router = express.Router();

// Login route
router.post('/login', (req, res) => {
  const { username, password } = req.body;
  // Simple authentication (in production, use proper hashing)
  const query = 'SELECT * FROM users WHERE username = ? AND password = ?';
  db.query(query, [username, password], (err, results) => {
    if (err) {
      return res.status(500).json({ error: 'Database error' });
    }
    if (results.length > 0) {
      res.json({ success: true, user: results[0] });
    } else {
      res.status(401).json({ success: false, message: 'Invalid credentials' });
    }
  });
});

// Dashboard route
router.get('/dashboard', (req, res) => {
  // Protected route - in production, add authentication middleware
  res.json({ message: 'Welcome to the Auto-Bidding dashboard!', data: 'Some dashboard data' });
});

module.exports = router;
