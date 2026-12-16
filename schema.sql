PRAGMA foreign_keys = ON;

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    age INTEGER,
    description TEXT
);

CREATE TABLE messages (
    id INTEGER PRIMARY KEY,
    sender_id INTEGER NOT NULL REFERENCES users(id),
    message TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT current_timestamp
);

-- Fictional accounts and posts for the campus board.
INSERT INTO users (username, password, age) VALUES
    ('quail', 'acorn', 19),
    ('wren', 'thistle', 21),
    ('finch', 'poppy', 18);

INSERT INTO messages (sender_id, message, created_at) VALUES
    (2, 'Anyone going to tea at the Ath?', '2026-11-23 12:10:00'),
    (1, 'See you there!', '2026-11-23 12:25:00'),
    (2, 'Meet by the Social Stairs at three.', '2026-11-23 13:05:00');

INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 1', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 2', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 3', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 4', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 5', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 6', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 7', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 8', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 9', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 10', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 11', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 12', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 13', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 14', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 15', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 16', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 17', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 18', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 19', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 20', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 21', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 22', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 23', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 24', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 25', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 26', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 27', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 28', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 29', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 30', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 31', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 32', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 33', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 34', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 35', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 36', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 37', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 38', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 39', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 40', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 41', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 42', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 43', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 44', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 45', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 46', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 47', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 48', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 49', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 50', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 51', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 52', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 53', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 54', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 55', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 56', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 57', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 58', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 59', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 60', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 61', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 62', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 63', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 64', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 65', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 66', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 67', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 68', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 69', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 70', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 71', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 72', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 73', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 74', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 75', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 76', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 77', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 78', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 79', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 80', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 81', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 82', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 83', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 84', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 85', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 86', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 87', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 88', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 89', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 90', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 91', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 92', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 93', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 94', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 95', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 96', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 97', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 98', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 99', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 100', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 101', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 102', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 103', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 104', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 105', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 106', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 107', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 108', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 109', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 110', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 111', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 112', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 113', '2026-11-22 01:00:00');
INSERT INTO messages (sender_id, message, created_at) VALUES (1, 'Sample post 114', '2026-11-22 01:00:00');