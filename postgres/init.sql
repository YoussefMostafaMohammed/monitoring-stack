CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO users (name)
SELECT 'User_' || generate_series(1, 100000);

UPDATE users SET name = 'Updated_' || name WHERE id % 5 = 0;
DELETE FROM users WHERE id % 10 = 0;
INSERT INTO users (name) SELECT 'NewUser_' || generate_series(1, 5000);
