const jwt = require("jsonwebtoken");

const authenticate = (req, res, next) => {

    try {

        // Read Authorization Header
        const authHeader = req.headers.authorization;

        // Check if Authorization header exists
        if (!authHeader) {

            return res.status(401).json({
                success: false,
                message: "Access denied. No token provided."
            });

        }

        // Extract the token
        const token = authHeader.split(" ")[1];

        // Verify the token
        const decoded = jwt.verify(
            token,
            process.env.JWT_SECRET
        );

        // Store logged-in user information
        req.user = decoded;

        // Continue to the next middleware/controller
        next();

    } catch (error) {

        return res.status(401).json({
            success: false,
            message: "Invalid or expired token."
        });

    }

};

module.exports = authenticate;