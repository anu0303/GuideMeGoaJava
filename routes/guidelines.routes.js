const express = require('express');
const router = express.Router();
const controller = require('../controllers/guidelines.controller');

router.get('/', controller.getGeneralGuidelines);
router.post('/', controller.createGuideline);

module.exports = router;
