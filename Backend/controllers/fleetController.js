const pool = require("../config/database");

exports.createFleet = async (req, res) => {

    try {

        const {
            business_name,
            fleet_type,
            business_registration_number,
            tax_pin,
            phone_number,
            email,
            address,
            website,
            description
        } = req.body;

        // Validate required fields
        if (
            !business_name ||
            !fleet_type ||
            !phone_number ||
            !email
        ) {
            return res.status(400).json({
                success: false,
                message: "Please fill in all required fields."
            });
        }

        // Logged in Fleet Owner
        const userId = req.user.user_id;

        // Check if Fleet Owner already has a fleet
        const existingFleet = await pool.query(
            `
            SELECT *
            FROM fleets
            WHERE user_id = $1
            `,
            [userId]
        );

        if (existingFleet.rows.length > 0) {
            return res.status(400).json({
                success: false,
                message: "You already have a fleet."
            });
        }

        // Insert Fleet
        await pool.query(
            `
            INSERT INTO fleets
            (
                user_id,
                business_name,
                fleet_type,
                business_registration_number,
                tax_pin,
                phone_number,
                email,
                address,
                website,
                description
            )
            VALUES
            ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10)
            `,
            [
                userId,
                business_name,
                fleet_type,
                business_registration_number,
                tax_pin,
                phone_number,
                email,
                address,
                website,
                description
            ]
        );

        return res.status(201).json({
            success: true,
            message: "Fleet created successfully."
        });

    } catch (error) {

        console.error(error);

        return res.status(500).json({
            success: false,
            message: "Internal server error."
        });

    }

};