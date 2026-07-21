const express = require("express");

const router = express.Router();

const authenticate = require("../middleware/authenticate");

const authController = require("../controllers/authController");

// Test Route
router.get("/test", (req, res) => {
    res.json({
        success: true,
        message: "Authentication routes are working."
    });
});

// Login
router.post("/login", authController.login);

// Register
router.post("/register", authController.register);

// Protected Route
router.get("/profile", authenticate, (req, res) => {

    res.json({
        success: true,
        message: "Welcome to your profile."
    });

});

module.exports = router;