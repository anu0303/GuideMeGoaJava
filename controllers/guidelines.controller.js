const pool = require('../config/db');

// GET /api/guidelines  -> general do's and don'ts (place_id IS NULL)
exports.getGeneralGuidelines = async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT guideline_id, type, text FROM guidelines WHERE place_id IS NULL ORDER BY type`
    );
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to fetch guidelines' });
  }
};

// POST /api/guidelines
exports.createGuideline = async (req, res) => {
  try {
    const { place_id, type, text } = req.body;
    if (!type || !text || !['do', 'dont'].includes(type)) {
      return res.status(400).json({ error: "type must be 'do' or 'dont' and text is required" });
    }
    const [result] = await pool.query(
      'INSERT INTO guidelines (place_id, type, text) VALUES (?, ?, ?)',
      [place_id || null, type, text]
    );
    res.status(201).json({ guideline_id: result.insertId, message: 'Guideline added' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to create guideline' });
  }
};
