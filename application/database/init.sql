CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    completed BOOLEAN DEFAULT FALSE,
    user_id INTEGER REFERENCES users(id)
);

INSERT INTO users (name, email)
VALUES
    ('Vaidik', 'vaidik@example.com'),
    ('DevOps User', 'devops@example.com')
ON CONFLICT (email) DO NOTHING;

INSERT INTO tasks (title, completed, user_id)
VALUES
    ('Create Terraform infrastructure', TRUE, 1),
    ('Deploy application on EKS', FALSE, 1),
    ('Configure Istio service mesh', FALSE, 2);