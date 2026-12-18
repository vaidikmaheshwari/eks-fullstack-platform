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
    service: "task-service",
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

app.get("/api/tasks", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM tasks ORDER BY id");

    res.json({
      service: "task-service",
      hostname: os.hostname(),
      version: process.env.APP_VERSION || "v1",
      data: result.rows,
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({
      error: "Failed to fetch tasks",
    });
  }
});

app.post("/api/tasks", async (req, res) => {
  const { title, user_id } = req.body;

  if (!title || !user_id) {
    return res.status(400).json({
      error: "title and user_id are required",
    });
  }

  try {
    const result = await pool.query(
      `INSERT INTO tasks (title, user_id)
       VALUES ($1, $2)
       RETURNING *`,
      [title, user_id],
    );

    res.status(201).json(result.rows[0]);
  } catch (error) {
    console.error(error);
    res.status(500).json({
      error: "Failed to create task",
    });
  }
});

app.listen(3002, "0.0.0.0", () => {
  console.log("Task service running on port 3002");
});
