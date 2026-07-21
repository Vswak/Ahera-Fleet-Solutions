const express = require("express");

const router = express.Router();

const authenticate = require("../middleware/authenticate");
const authorize = require("../middleware/authorize");

const fleetController = require("../controllers/fleetController");

// Create Fleet
router.post(
    "/",
    authenticate,
    authorize("Fleet Owner"),
    fleetController.createFleet
);

module.exports = router;