const express = require("express");
const { Pool } = require("pg");
const os = require("os");

const app = express();

app.use(express.json());

const pool = new Pool({
  host: process.env.DB_HOST || "postgres",
  port: Number(process.env.DB_PORT || 5432),
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  connectionTimeoutMillis: 3000,
});

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "healthy",
    service: "user-service",
    hostname: os.hostname(),
  });
});

app.get("/ready", async (req, res) => {
  try {
    await pool.query("SELECT 1");
    res.status(200).json({ status: "ready" });
  } catch (error) {
    res.status(503).json({ status: "not ready" });
  }
});

app.get("/api/users", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM users ORDER BY id");

    res.json({
      service: "user-service",
      hostname: os.hostname(),
      version: process.env.APP_VERSION || "v1",
      data: result.rows,
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({
      error: "Database connection failed",
    });
  }
});

app.listen(3001, "0.0.0.0", () => {
  console.log("User service running on port 3001");
});
