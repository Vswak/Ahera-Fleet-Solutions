const authorize = (...allowedRoles) => {

    return (req, res, next) => {

        // req.user was added by authenticate.js
        if (!req.user) {

            return res.status(401).json({
                success: false,
                message: "User not authenticated."
            });

        }

        if (!allowedRoles.includes(req.user.role)) {

            return res.status(403).json({
                success: false,
                message: "You do not have permission to perform this action."
            });

        }

        next();

    };

};

module.exports = authorize;