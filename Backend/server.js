// const express = require("express");
// const cors = require("cors");

// const app = express();

// const PORT = 5000;

// app.use(cors());
// app.use(express.json());

// app.post("/admin/login", (req, res) => {

//     const { username, password } = req.body;

//     if (username === "admin" && password === "12345") {

//         return res.json({
//             success: true,
//             message: "Admin Login Successful"
//         });

//     }

//     res.json({
//         success: false,
//         message: "Invalid Admin Credentials"
//     });

// });


// app.post("/driver/login", (req, res) => {

//     const { driverid, password } = req.body;

//     if (driverid === "DR1" && password === "5678") {

//         return res.json({
//             success: true,
//             message: "Driver Login Successful"
//         });

//     }

//     res.json({
//         success: false,
//         message: "Invalid Driver Credentials"
//     });

// });
// app.listen(PORT, () => {
//     console.log(`Server running on port ${PORT}`);
// });
require("dotenv").config();

const app = require("./app");
const pool = require("./config/database");

const PORT = process.env.PORT || 5000;

async function startServer() {
    try {

        await pool.query("SELECT NOW()");

        console.log("✅ PostgreSQL Connected Successfully");

        app.listen(PORT, () => {
            console.log(`🚀 Server running on port ${PORT}`);
        });

    } catch (error) {

        console.error("❌ Database Connection Failed");

        console.error(error.message);

    }
}

startServer();

