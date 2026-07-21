const express = require("express");

const router = express.Router();

const authenticate = require("../middleware/authenticate");
const authorize = require("../middleware/authorize");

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
router.post(
    "/change-password",
    authenticate,
    authController.changePassword
);

// Register
router.post("/register", authController.register);

// Protected Route
router.get("/profile", authenticate, (req, res) => {

    res.json({
        success: true,
        message: "Welcome to your profile."
    });

});
// Super Admin only
router.get(
    "/admin-dashboard",
    authenticate,
    authorize("Super Admin"),
    (req, res) => {

        res.json({
            success: true,
            message: "Welcome Super Admin!"
        });

    }
);

// Fleet Owner only
router.get(
    "/fleet-dashboard",
    authenticate,
    authorize("Fleet Owner"),
    (req, res) => {

        res.json({
            success: true,
            message: "Welcome Fleet Owner!"
        });

    }
);

// Super Admin and Fleet Owner
router.get(
    "/manage-drivers",
    authenticate,
    authorize("Super Admin", "Fleet Owner"),
    (req, res) => {

        res.json({
            success: true,
            message: "Driver management page."
        });

    }
);

module.exports = router;