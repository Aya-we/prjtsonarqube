CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE posts (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  body TEXT,
  published BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Sample data
INSERT INTO users (username, email) VALUES
  ('ayaw', 'aya@example.com'),
  ('ahmed', 'ahmed@example.com'),
  ('sara', 'sara@example.com');

INSERT INTO posts (user_id, title, body, published) VALUES
  (1, 'Awal post', 'Hadi hiya l-content dyal awal post', true),
  (2, 'Post dyal Ahmed', 'Tafasil 3la post', false),
  (1, 'Post tani', 'Mazal kayn t9dima', true);

-- Simple view and sample query
DROP VIEW IF EXISTS user_post_counts;
CREATE VIEW user_post_counts AS
SELECT u.id AS user_id, u.username, COUNT(p.id) AS post_count
FROM users u
LEFT JOIN posts p ON p.user_id = u.id
GROUP BY u.id, u.username;