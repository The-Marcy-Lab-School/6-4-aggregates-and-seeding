-- queries.sql
-- Aggregate and GROUP BY practice queries
-- Run against games_db: psql games_db (Mac) or sudo -u postgres psql games_db (WSL)

----------------------------------------
-- Aggregate functions
----------------------------------------

-- Total number of games
SELECT COUNT(*) FROM games;

-- Number of PC games
SELECT COUNT(*) FROM games WHERE platform = 'PC';

-- Total value of all games
SELECT SUM(price) AS total_value FROM games;

-- Average rating
SELECT AVG(rating) AS avg_rating FROM games;

-- Cheapest and most expensive
SELECT MIN(price) AS cheapest, MAX(price) AS most_expensive FROM games;

-- Oldest and newest release year
SELECT MIN(release_year) AS oldest, MAX(release_year) AS newest FROM games;

-- Multiple aggregates with aliases
SELECT
  COUNT(*)         AS total_games,
  AVG(rating)      AS avg_rating,
  MIN(price)       AS cheapest,
  MAX(price)       AS most_expensive
FROM games;

----------------------------------------
-- GROUP BY
----------------------------------------

-- Number of games per genre
SELECT genre, COUNT(*) AS game_count
FROM games
GROUP BY genre
ORDER BY game_count DESC;

-- Average price per genre
SELECT genre, AVG(price) AS avg_price
FROM games
GROUP BY genre
ORDER BY avg_price DESC;

-- Most expensive game per platform
SELECT platform, MAX(price) AS max_price
FROM games
GROUP BY platform;

-- Games released per year
SELECT release_year, COUNT(*) AS games_released
FROM games
GROUP BY release_year
ORDER BY release_year ASC;

----------------------------------------
-- Postgres smart GROUP BY (by primary key)
----------------------------------------

-- Group by primary key — no need to list other columns
SELECT game_id, title, genre, platform, rating
FROM games
GROUP BY game_id
ORDER BY game_id;

----------------------------------------
-- HAVING
----------------------------------------

-- Genres with more than 2 games
SELECT genre, COUNT(*) AS game_count
FROM games
GROUP BY genre
HAVING COUNT(*) > 2;

-- Platforms where avg price is over $30
SELECT platform, AVG(price) AS avg_price
FROM games
GROUP BY platform
HAVING AVG(price) > 30;

-- Among PC games only, genres with avg rating above 9.2
SELECT genre, AVG(rating) AS avg_rating
FROM games
WHERE platform = 'PC'
GROUP BY genre
HAVING AVG(rating) > 9.2
ORDER BY avg_rating DESC;
