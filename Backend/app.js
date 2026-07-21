const express = require("express");
const cors = require("cors");

const authRoutes = require("./routes/authRoutes");
const driverRoutes = require("./routes/driverRoutes");
const fleetRoutes = require("./routes/fleetRoutes");

const app = express();

app.use(cors());
app.use(express.json());
app.use("/api/auth", authRoutes);
app.use("/api/drivers", driverRoutes);
app.use("/api/fleets", fleetRoutes);


app.get("/", (req, res) => {
    res.send("Ahera Fleet Solutions Backend is Running...");
});

module.exports = app;