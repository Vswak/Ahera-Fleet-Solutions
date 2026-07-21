const pool = require("../config/database");
const bcrypt = require("bcrypt");

function generateTemporaryPassword() {

    const characters =
        "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#$";

    let password = "";

    for (let i = 0; i < 10; i++) {

        password += characters.charAt(
            Math.floor(Math.random() * characters.length)
        );

    }

    return password;

}
exports.createDriver = async (req, res) => {

    // Read request body
  const {
    full_name,
    email,
    phone_number,
    national_id,
    licence_number,
    licence_class,
    licence_expiry,
    employment_date,
    salary_type,
    basic_salary,
    commission_percentage,
    emergency_contact_name,
    emergency_contact_phone
} = req.body;

    // Validation
    if (
    !full_name ||
    !email ||
    !phone_number ||
    !national_id ||
    !licence_number ||
    !licence_class ||
    !licence_expiry ||
    !employment_date ||
    !salary_type
)
{
        return res.status(400).json({
            success: false,
            message: "Please fill in all required fields."
        });
    }

    // Get a database client
    const client = await pool.connect();

    try {

        // Start transaction
        await client.query("BEGIN");

        // Get logged-in Fleet Owner
        const fleetOwnerId = req.user.user_id;

        // Find the fleet owned by this user
        const fleetResult = await client.query(
            `
            SELECT fleet_id
            FROM fleets
            WHERE user_id = $1
            `,
            [fleetOwnerId]
        );

        // Fleet not found
        if (fleetResult.rows.length === 0) {

            await client.query("ROLLBACK");

            return res.status(404).json({
                success: false,
                message: "Fleet not found."
            });

        }

        // Get fleet_id
        const fleetId = fleetResult.rows[0].fleet_id;
        // Generate temporary password
        const temporaryPassword = generateTemporaryPassword();
        const hashedPassword = await bcrypt.hash(
    temporaryPassword,
            10
        );
        const userResult = await client.query(
    `
    INSERT INTO users
    (
        full_name,
        email,
        phone_number,
        password_hash,
        role,
        must_change_password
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
        "Driver",
        true
    ]
);
    const userId = userResult.rows[0].user_id;
    // Generate Employee Number
const employeeNumber = "DRV" + Date.now();
    
await client.query(
    `
    INSERT INTO drivers
    (
        user_id,
        fleet_id,
        employee_number,
        national_id,
        licence_number,
        licence_class,
        licence_expiry,
        employment_date,
        salary_type,
        basic_salary, 
        commission_percentage,
        emergency_contact_name,
        emergency_contact_phone
    )
    VALUES
    ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13)
    `,
    [
        userId,
        fleetId,
        employeeNumber,
        national_id,
        licence_number,
        licence_class,
        licence_expiry,
        employment_date,
        salary_type,
        basic_salary,
        commission_percentage,
        emergency_contact_name,
        emergency_contact_phone
    ]
);
       await client.query("COMMIT");
        return res.status(201).json({

    success: true,

    message: "Driver created successfully.",

    temporaryPassword,

    employeeNumber

});

   } catch (error) {

    await client.query("ROLLBACK");

    console.error(error);

    return res.status(500).json({
        success: false,
        message: "Internal server error."
    });

}
    finally {

        // Always release the database connection
        client.release();

    }

};