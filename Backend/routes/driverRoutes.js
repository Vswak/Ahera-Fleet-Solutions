const express = require("express");

const router = express.Router();

const authenticate = require("../middleware/authenticate");
const authorize = require("../middleware/authorize");

const driverController = require("../controllers/driverController");

// Create Driver
router.post(
    "/",
    authenticate,
    authorize("Fleet Owner"),
    driverController.createDriver
);

module.exports = router;