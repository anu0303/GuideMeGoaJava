require('dotenv').config();
const express = require('express');
const cors = require('cors');

const placesRoutes = require('./routes/places.routes');
const categoriesRoutes = require('./routes/categories.routes');
const guidelinesRoutes = require('./routes/guidelines.routes');

const app = express();
app.use(cors());
app.use(express.json());

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', service: 'GuideMe Goa API' });
});

app.use('/api/places', placesRoutes);
app.use('/api/categories', categoriesRoutes);
app.use('/api/guidelines', guidelinesRoutes);

app.use((req, res) => {
  res.status(404).json({ error: 'Route not found' });
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`GuideMe Goa API running on http://localhost:${PORT}`);
});
