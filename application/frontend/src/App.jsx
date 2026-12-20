import React, { useEffect, useState } from "react";

export default function App() {
  const [users, setUsers] = useState(null);
  const [tasks, setTasks] = useState(null);
  const [error, setError] = useState("");
  const [title, setTitle] = useState("");

  async function loadData() {
    try {
      setError("");

      const [userResponse, taskResponse] = await Promise.all([
        fetch("/api/users"),
        fetch("/api/tasks"),
      ]);

      if (!userResponse.ok || !taskResponse.ok) {
        throw new Error("Backend unavailable");
      }

      setUsers(await userResponse.json());
      setTasks(await taskResponse.json());
    } catch (err) {
      setError(err.message);
    }
  }

  useEffect(() => {
    loadData();
  }, []);

  async function createTask(event) {
    event.preventDefault();

    try {
      const response = await fetch("/api/tasks", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          title,
          user_id: users.data[0].id,
        }),
      });

      if (!response.ok) {
        throw new Error("Task creation failed");
      }

      setTitle("");
      await loadData();
    } catch (err) {
      setError(err.message);
    }
  }

  return (
    <main>
      <h1>AWS EKS DevOps Platform</h1>
      <p>Microservices Task Management Dashboard</p>

      <button onClick={loadData}>Refresh Services</button>

      {error && <p className="error">{error}</p>}
      <div
        style={{
          backgroundColor: "#dcfce7",
          padding: "15px",
          borderRadius: "8px",
          marginBottom: "20px",
          color: "#166534",
        }}
      >
        <h2>Automated GitOps Deployment Successful</h2>

        <p>Deployed using GitHub Actions, Amazon ECR and Argo CD.</p>

        <p>Release: 2.0</p>
      </div>

      <section>
        <h2>User Service</h2>
        <p>Pod: {users?.hostname || "Unavailable"}</p>
        <p>Version: {users?.version}</p>

        {users?.data?.map((user) => (
          <div className="item" key={user.id}>
            {user.name} — {user.email}
          </div>
        ))}
      </section>

      <section>
        <h2>Task Service</h2>
        <p>Pod: {tasks?.hostname || "Unavailable"}</p>
        <p>Version: {tasks?.version}</p>

        {tasks?.data?.map((task) => (
          <div className="item" key={task.id}>
            {task.completed ? "✓" : "○"} {task.title}
          </div>
        ))}

        <form onSubmit={createTask}>
          <input
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            placeholder="Enter a new task"
            required
          />

          <button disabled={!users?.data?.length}>Add Task</button>
        </form>
      </section>
    </main>
  );
}
