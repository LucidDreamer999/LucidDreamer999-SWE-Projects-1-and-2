const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

const pool = new Pool({
  user: process.env.PGUSER || 'postgres',
  host: process.env.PGHOST || 'localhost',
  database: process.env.PGDATABASE || 'cpen208_db',
  password: process.env.PGPASSWORD || 'postgres',
  port: Number(process.env.PGPORT) || 5432,
});

// Endpoint 1: Serves the PL/pgSQL JSON Stored Function output
app.get('/api/fees/outstanding', async (req, res) => {
  try {
    const result = await pool.query('SELECT cpen_dept.get_outstanding_fees_json() as data');
    res.json({ success: true, data: result.rows[0].data });
  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

// Endpoint 2: Direct Student Listing
app.get('/api/students', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM cpen_dept.students');
    res.json({ success: true, data: result.rows });
  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`CPEN 208 API Web Service running on port ${PORT}`);
});