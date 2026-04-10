-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c music_db;


-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS playlist_songs;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS artists;
DROP TABLE IF EXISTS users;



-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
-- Users (who create playlists)
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL
);

-- Artists
CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

-- Songs (one-to-many: artist → songs)
CREATE TABLE songs (
    song_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    artist_id INTEGER REFERENCES artists(artist_id)
);

-- Playlists (one-to-many: user → playlists)
CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    user_id INTEGER REFERENCES users(user_id)
);

-- Playlist-Songs (many-to-many: playlists ↔ songs)
CREATE TABLE playlist_songs (
    playlist_song_id SERIAL PRIMARY KEY,
    playlist_id INTEGER REFERENCES playlists(playlist_id),
    song_id INTEGER REFERENCES songs(song_id),
    UNIQUE (playlist_id, song_id)
);


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
-- Users
INSERT INTO users (username, email) VALUES
('gabriel', 'gabriel@email.com'),
('maya', 'maya@email.com'),
('jordan', 'jordan@email.com');

-- Artists
INSERT INTO artists (name) VALUES
('Frank Ocean'),
('Kendrick Lamar'),
('Taylor Swift');

-- Songs
INSERT INTO songs (title, artist_id) VALUES
('Nights', 1),
('HUMBLE.', 2),
('Blank Space', 3);

-- Playlists
INSERT INTO playlists (name, user_id) VALUES
('Late Night Vibes', 1),
('Workout Hits', 2),
('Chill Mix', 3);

-- Playlist Songs (many-to-many)
INSERT INTO playlist_songs (playlist_id, song_id) VALUES
(1, 1),
(1, 2),
(2, 2),
(2, 3),
(3, 1),
(3, 3);

