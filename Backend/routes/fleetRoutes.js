const express = require("express");

const router = express.Router();

const fleetController = require("../controllers/fleetController");

// Fleet Owner Registration
router.post(
    "/register",
    fleetController.registerFleetOwner
);

module.exports = router;