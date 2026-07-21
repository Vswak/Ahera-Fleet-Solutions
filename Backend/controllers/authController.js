const pool = require("../config/database");
const bcrypt = require("bcrypt");
const jwt = require("jsonwebtoken");

// REGISTER
exports.register = async (req, res) => {

    try {

                const {
            full_name,
            email,
            phone_number,
            password
        } = req.body;

        const role = "Customer";
        // Check required fields
       if (!full_name || !email || !password) {
    return res.status(400).json({
        success: false,
        message: "Please fill in all required fields."
    });
}
       // Check if email already exists
const existingEmail = await pool.query(
    "SELECT * FROM users WHERE email = $1",
    [email]
);

if (existingEmail.rows.length > 0) {

    return res.status(400).json({
        success: false,
        message: "Email already exists."
    });

}

// Check if phone number already exists
const existingPhone = await pool.query(
    "SELECT * FROM users WHERE phone_number = $1",
    [phone_number]
);

if (existingPhone.rows.length > 0) {

    return res.status(400).json({
        success: false,
        message: "Phone number already exists."
    });

}
        // Hash password
        const hashedPassword = await bcrypt.hash(password, 10);

        // Insert user
        await pool.query(
            `
            INSERT INTO users
            (
                full_name,
                email,
                phone_number,
                password_hash,
                role
            )
            VALUES
            ($1,$2,$3,$4,$5)
            `,
            [
                full_name,
                email,
                phone_number,
                hashedPassword,
                role
            ]
        );

        return res.status(201).json({
            success: true,
            message: "User registered successfully."
        });
    

    } catch (error) {

        console.error(error);

        return res.status(500).json({
            success: false,
            message: "Internal server error."
        });

    }

};

   // LOGIN
exports.login = async (req, res) => {

    try {

        // login code here

    } catch (error) {

        console.error(error);

        return res.status(500).json({
            success: false,
            message: "Internal server error."
        });

    }

}; // <-- CLOSE LOGIN FUNCTION HERE



// CHANGE PASSWORD
exports.changePassword = async (req, res) => {

    try {

        const { newPassword } = req.body;


        if (!newPassword) {

            return res.status(400).json({
                success: false,
                message: "New password is required."
            });

        }


        const hashedPassword = await bcrypt.hash(
            newPassword,
            10
        );


        await pool.query(
            `
            UPDATE users
            SET
                password_hash = $1,
                must_change_password = FALSE
            WHERE user_id = $2
            `,
            [
                hashedPassword,
                req.user.user_id
            ]
        );


        return res.json({

            success: true,

            message: "Password changed successfully."

        });


    } catch (error) {

        console.error(error);

        return res.status(500).json({

            success: false,

            message: "Internal server error."

        });

    }

};