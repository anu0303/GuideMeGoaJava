const express = require('express');
const router = express.Router();
const controller = require('../controllers/categories.controller');

router.get('/', controller.getAllCategories);

module.exports = router;
