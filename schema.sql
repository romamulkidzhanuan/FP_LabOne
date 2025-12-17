DROP DATABASE IF EXISTS dept_resources;
CREATE DATABASE dept_resources CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE dept_resources;

CREATE TABLE kinds (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE purposes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE resources (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  annotation TEXT NOT NULL,
  kind_id INT NOT NULL,
  purpose_id INT NOT NULL,
  open_date DATE NOT NULL,
  expiry_date DATE NULL,
  usage_conditions TEXT NOT NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  FOREIGN KEY (kind_id) REFERENCES kinds(id),
  FOREIGN KEY (purpose_id) REFERENCES purposes(id)
);

CREATE TABLE authors (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(255) NOT NULL,
  email VARCHAR(255)
);

CREATE TABLE resource_authors (
  resource_id INT NOT NULL,
  author_id INT NOT NULL,
  PRIMARY KEY (resource_id, author_id),
  FOREIGN KEY (resource_id) REFERENCES resources(id) ON DELETE CASCADE,
  FOREIGN KEY (author_id) REFERENCES authors(id) ON DELETE CASCADE
);

CREATE TABLE resource_links (
  id INT AUTO_INCREMENT PRIMARY KEY,
  resource_id INT NOT NULL,
  url VARCHAR(1000) NOT NULL,
  FOREIGN KEY (resource_id) REFERENCES resources(id) ON DELETE CASCADE
);

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  login VARCHAR(100) NOT NULL UNIQUE,
  full_name VARCHAR(255) NOT NULL
);

CREATE TABLE usage_events (
  id INT AUTO_INCREMENT PRIMARY KEY,
  resource_id INT NOT NULL,
  user_id INT NOT NULL,
  event_type VARCHAR(50) NOT NULL,
  event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (resource_id) REFERENCES resources(id),
  FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO kinds(name) VALUES ('методичка'), ('стаття');
INSERT INTO purposes(name) VALUES ('навчальний'), ('науковий');
