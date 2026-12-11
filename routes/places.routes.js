const express = require('express');
const router = express.Router();
const controller = require('../controllers/places.controller');

router.get('/', controller.getAllPlaces);
router.get('/:id', controller.getPlaceById);
router.post('/', controller.createPlace);
router.put('/:id', controller.updatePlace);
router.delete('/:id', controller.deletePlace);

module.exports = router;
