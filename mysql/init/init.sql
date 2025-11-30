CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100),
  age INT
);
INSERT INTO users (name, age) VALUES ('Alice',30),('Bob',28);