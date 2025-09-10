#!/bin/bash
set -e
apt-get update -y
apt-get install -y nodejs npm mysql-client
mkdir -p /opt/app
cd /opt/app
cat > app.js <<'EOF'
const express = require('express');
const mysql = require('mysql2/promise');
const app = express();
app.use(express.json());
const pool = mysql.createPool({
  host: process.env.DB_HOST,
  user: "admin",
  password: "ChangeMeStrong!",
  database: "villagegreen"
});
app.get('/', (req, res) => res.send("Village Green Backend Running!"));
app.get('/items', async (req, res) => {
  const [rows] = await pool.query("SELECT * FROM items");
  res.json(rows);
});
app.post('/items', async (req, res) => {
  const { title, price } = req.body;
  await pool.query("INSERT INTO items (title, price) VALUES (?,?)", [title, price]);
  res.json({ success: true });
});
app.listen(3000, () => console.log("Backend running on port 3000"));
EOF
npm init -y
npm install express mysql2