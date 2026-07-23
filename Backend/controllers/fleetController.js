const pool = require("../config/database");
const bcrypt = require("bcrypt");

// ==========================================
// REGISTER FLEET OWNER
// ==========================================

exports.registerFleetOwner = async (req, res) => {

    const client = await pool.connect();

    try {

        const {

            full_name,
            email,
            phone_number,
            password,

            business_name,
            fleet_type,
            business_registration_number,
            tax_pin,

            business_email,
            business_phone,

            address,
            website,
            description

        } = req.body;

        // ==========================================
        // VALIDATION
        // ==========================================

        if (
            !full_name ||
            !email ||
            !phone_number ||
            !password ||
            !business_name ||
            !fleet_type ||
            !tax_pin ||
            !address
        ) {

            return res.status(400).json({
                success: false,
                message: "Please fill in all required fields."
            });

        }

        // Company must have registration number

        if (
            fleet_type === "Company" &&
            !business_registration_number
        ) {

            return res.status(400).json({
                success: false,
                message:
                    "Business Registration Number is required for Company fleets."
            });

        }

        // ==========================================
        // DUPLICATE CHECKS
        // ==========================================

        const existingEmail = await client.query(
            `
            SELECT *
            FROM users
            WHERE email = $1
            `,
            [email]
        );

        if (existingEmail.rows.length > 0) {

            return res.status(400).json({
                success: false,
                message: "Email already exists."
            });

        }

        const existingPhone = await client.query(
            `
            SELECT *
            FROM users
            WHERE phone_number = $1
            `,
            [phone_number]
        );

        if (existingPhone.rows.length > 0) {

            return res.status(400).json({
                success: false,
                message: "Phone number already exists."
            });

        }

        const existingPin = await client.query(
            `
            SELECT *
            FROM fleets
            WHERE tax_pin = $1
            `,
            [tax_pin]
        );

        if (existingPin.rows.length > 0) {

            return res.status(400).json({
                success: false,
                message: "KRA PIN already exists."
            });

        }

        if (business_registration_number) {

            const existingRegistration = await client.query(
                `
                SELECT *
                FROM fleets
                WHERE business_registration_number = $1
                `,
                [business_registration_number]
            );

            if (existingRegistration.rows.length > 0) {

                return res.status(400).json({
                    success: false,
                    message:
                        "Business Registration Number already exists."
                });

            }

        }

        // ==========================================
        // START TRANSACTION
        // ==========================================

        await client.query("BEGIN");

        // Hash Password

        const hashedPassword = await bcrypt.hash(
            password,
            10
        );

        // Create User

        const userResult = await client.query(
            `
            INSERT INTO users
            (
                full_name,
                email,
                phone_number,
                password_hash,
                role,
                status
            )
            VALUES
            ($1,$2,$3,$4,$5,$6)
            RETURNING user_id
            `,
            [
                full_name,
                email,
                phone_number,
                hashedPassword,
                "Fleet Owner",
                "Pending Verification"
            ]
        );

        const userId = userResult.rows[0].user_id;

        // Use business contact if supplied

        const fleetEmail = business_email || email;
        const fleetPhone = business_phone || phone_number;

        // Create Fleet

        await client.query(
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
                description,
                verified
            )
            VALUES
            ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11)
            `,
            [
                userId,
                business_name,
                fleet_type,
                business_registration_number,
                tax_pin,
                fleetPhone,
                fleetEmail,
                address,
                website,
                description,
                false
            ]
        );

        // Commit

        await client.query("COMMIT");

        return res.status(201).json({

            success: true,

            message:
                "Registration successful. Your account is awaiting administrator approval."

        });

    } catch (error) {

        await client.query("ROLLBACK");

        console.error(error);

        return res.status(500).json({

            success: false,

            message: "Internal server error."

        });

    } finally {

        client.release();

    }

};
