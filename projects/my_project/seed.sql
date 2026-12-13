/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

-- Studios first, because games point at them. Each studio once.
INSERT INTO studios (studio_id, name, country, founded_year) VALUES
    (1, 'Valve', 'USA', 1996),
    (2, 'The Indie Stone', 'Poland', 2002),
    (3, 'Firaxis Games', 'USA', 1998),
    (4, 'CD Projekt Red', 'Poland', 2002),
    (5, 'Larian Studios', 'Belgium', 1996),
    (6, 'Fatshark', 'Sweden', 2008),
    (7, 'Paradox Development Studio', 'Sweden', 1995),
    (8, 'Humongous Entertainment', 'USA', 1992),
    (9, 'Daniel Mullins Games', 'Canada', 1994),
    (10, 'Bethesda Game Studios', 'USA', 2016);

-- Games next, because play_sessions point at them. Each game once.
INSERT INTO games (game_id, title, studio_id, genre, release_year, platform) VALUES
    (1, 'The Elder Scrolls V: Skyrim', 10, 'Action RPG', 2011, 'PC'),
    (2, 'Project Zomboid', 2, 'Survival', 2013, 'PC'),
    (3, 'Sid Meier''s Civilization VI', 3, 'Turn-Based Strategy', 2016, 'PC'),
    (4, 'Cyberpunk 2077', 4, 'Action RPG', 2020, 'PC'),
    (5, 'Baldur''s Gate 3', 5, 'RPG', 2023, 'PC'),
    (6, 'Warhammer 40,000: Darktide', 6, 'Cooperative Shooter', 2022, 'PC'),
    (7, 'Crusader Kings III', 7, 'Grand Strategy', 2020, 'PC'),
    (8, 'Spy Fox: In Dry Cereal', 8, 'Adventure', 1997, 'PC'),
    (9, 'Inscryption', 9, 'Deck Building', 2021, 'PC'),
    (10, 'Left 4 Dead 2', 1, 'Cooperative Shooter', 2009, 'PC');

-- Play sessions last, because they point at games. Each session once.
INSERT INTO play_sessions (session_id, game_id, played_on, hours_played, notes) VALUES
    (1, 1, '2023-01-15', 5.0, 'Explored the main questline and joined the Dark Brotherhood.'),
    (2, 2, '2023-02-10', 3.5, 'Survived with friends and got level 3 Carpentry.'),
    (3, 3, '2023-03-05', 4.0, 'Won a domination victory as Ambiorix of Gaul.'),
    (4, 4, '2023-04-20', 6.0, 'Beat the opening mission at Arasaka Tower.'),
    (5, 5, '2023-05-12', 7.0, 'Defeated Ketheric Thorm, the Chosen of Myrkul.'),
    (6, 6, '2023-06-18', 2.5, 'Played co-op missions with teammates and beat the Mauler Twins.'),
    (7, 7, '2023-07-22', 8.0, 'Conquered Africa and got the Mother of Us All achievement.'),
    (8, 8, '2023-08-30', 1.5, 'Solved puzzles and stopped Poodles Galore.'),
    (9, 9, '2023-09-14', 4.5, 'Built a powerful deck and defeated Leshrac, finishing Act 1.'),
    (10, 10, '2023-10-05', 5.5, 'Played modded co-op campaigns with friends.');