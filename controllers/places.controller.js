const pool = require('../config/db');

// GET /api/places?category=Beaches&region=North Goa&search=fort
exports.getAllPlaces = async (req, res) => {
  try {
    const { category, region, search } = req.query;

    let sql = `
      SELECT p.place_id, p.name, p.region, p.latitude, p.longitude,
             p.description, p.best_time, p.entry_fee, p.rating, p.image_url,
             c.name AS category, c.icon AS category_icon
      FROM places p
      JOIN categories c ON c.category_id = p.category_id
      WHERE 1 = 1
    `;
    const params = [];

    if (category) {
      sql += ' AND c.name = ?';
      params.push(category);
    }
    if (region) {
      sql += ' AND p.region = ?';
      params.push(region);
    }
    if (search) {
      sql += ' AND (p.name LIKE ? OR p.description LIKE ?)';
      params.push(`%${search}%`, `%${search}%`);
    }

    sql += ' ORDER BY p.rating DESC';

    const [rows] = await pool.query(sql, params);
    res.json({ count: rows.length, places: rows });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to fetch places' });
  }
};

// GET /api/places/:id  (includes its guidelines)
exports.getPlaceById = async (req, res) => {
  try {
    const { id } = req.params;

    const [placeRows] = await pool.query(
      `SELECT p.*, c.name AS category, c.icon AS category_icon
       FROM places p
       JOIN categories c ON c.category_id = p.category_id
       WHERE p.place_id = ?`,
      [id]
    );

    if (placeRows.length === 0) {
      return res.status(404).json({ error: 'Place not found' });
    }

    const [guidelineRows] = await pool.query(
      `SELECT guideline_id, type, text FROM guidelines WHERE place_id = ?`,
      [id]
    );

    res.json({ ...placeRows[0], guidelines: guidelineRows });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to fetch place' });
  }
};

// POST /api/places
exports.createPlace = async (req, res) => {
  try {
    const {
      name, category_id, region, latitude, longitude,
      description, best_time, entry_fee, rating, image_url
    } = req.body;

    if (!name || !category_id || !region || latitude == null || longitude == null) {
      return res.status(400).json({ error: 'name, category_id, region, latitude and longitude are required' });
    }

    const [result] = await pool.query(
      `INSERT INTO places
        (name, category_id, region, latitude, longitude, description, best_time, entry_fee, rating, image_url)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [name, category_id, region, latitude, longitude, description || null,
       best_time || null, entry_fee || 'Free', rating || 0, image_url || null]
    );

    res.status(201).json({ place_id: result.insertId, message: 'Place created' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to create place' });
  }
};

// PUT /api/places/:id
exports.updatePlace = async (req, res) => {
  try {
    const { id } = req.params;
    const fields = req.body;
    const allowed = ['name', 'category_id', 'region', 'latitude', 'longitude',
      'description', 'best_time', 'entry_fee', 'rating', 'image_url'];

    const setClauses = [];
    const params = [];
    for (const key of allowed) {
      if (fields[key] !== undefined) {
        setClauses.push(`${key} = ?`);
        params.push(fields[key]);
      }
    }
    if (setClauses.length === 0) {
      return res.status(400).json({ error: 'No valid fields to update' });
    }
    params.push(id);

    const [result] = await pool.query(
      `UPDATE places SET ${setClauses.join(', ')} WHERE place_id = ?`,
      params
    );

    if (result.affectedRows === 0) {
      return res.status(404).json({ error: 'Place not found' });
    }
    res.json({ message: 'Place updated' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to update place' });
  }
};

// DELETE /api/places/:id
exports.deletePlace = async (req, res) => {
  try {
    const { id } = req.params;
    const [result] = await pool.query('DELETE FROM places WHERE place_id = ?', [id]);
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: 'Place not found' });
    }
    res.json({ message: 'Place deleted' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to delete place' });
  }
};
