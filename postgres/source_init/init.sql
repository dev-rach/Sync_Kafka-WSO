CREATE TABLE IF NOT EXISTS employees (
  id SERIAL PRIMARY KEY,
  full_name TEXT,
  updated_at TIMESTAMP DEFAULT now()
);
INSERT INTO employees (full_name) VALUES ('Charlie'),('Diana');