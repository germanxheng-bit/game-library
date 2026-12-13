/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

-- Parent table first. Each studio once. INTEGER PRIMARY KEY makes SQLite number the rows
-- for us, the way AUTO_INCREMENT does in MySQL.
CREATE TABLE studios (
    studio_id  INTEGER PRIMARY KEY,
    name       TEXT NOT NULL,
    country    TEXT,
    founded_year  INTEGER
);

-- Each game once. studio_id is a foreign key: it must match a studio.
CREATE TABLE games (
    game_id         INTEGER PRIMARY KEY,
    title           TEXT NOT NULL,
    studio_id       INTEGER NOT NULL,
    genre           TEXT,
    release_year    INTEGER,
    platform       TEXT,
    FOREIGN KEY (studio_id) REFERENCES studios(studio_id)
);

-- Each play session once. Two foreign keys link a game to a session.
CREATE TABLE play_sessions (
    session_id      INTEGER PRIMARY KEY,
    game_id         INTEGER NOT NULL,
    played_on        TEXT NOT NULL,
    hours_played    REAL NOT NULL,
    notes           TEXT,
    FOREIGN KEY (game_id) REFERENCES games(game_id)
);

-- each game joined to its studio once, so other queries stay short.
CREATE VIEW game_catalog AS
SELECT g.game_id, g.title, g.genre, g.release_year, g.platform
FROM games g
JOIN studios s ON s.studio_id = g.studio_id;

-- do not allow a game that has a release year in the future
CREATE TRIGGER check_game_year
BEFORE INSERT ON games
FOR EACH ROW
WHEN NEW.release_year > strftime('%Y', 'now')
BEGIN
    SELECT RAISE(ABORT, 'Release year cannot be in the future');
END;