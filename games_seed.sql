DROP DATABASE IF EXISTS games_db;
CREATE DATABASE games_db;
\c games_db

CREATE TABLE games (
  game_id       SERIAL        PRIMARY KEY,
  title         TEXT          NOT NULL,
  genre         TEXT          NOT NULL,
  platform      TEXT          NOT NULL,
  release_year  INT           NOT NULL,
  rating        NUMERIC(3,1)  NOT NULL,
  price         NUMERIC(5,2)  NOT NULL
);

INSERT INTO games (title, genre, platform, release_year, rating, price) VALUES
  ('The Legend of Zelda: Breath of the Wild', 'action-adventure', 'Switch', 2017, 9.7, 59.99),
  ('Elden Ring',                              'action-rpg',       'PC',     2022, 9.5, 59.99),
  ('Hades',                                  'roguelike',        'PC',     2020, 9.3, 24.99),
  ('Celeste',                                'platformer',       'PC',     2018, 9.4, 19.99),
  ('The Witcher 3',                          'action-rpg',       'PC',     2015, 9.6, 39.99),
  ('Hollow Knight',                          'platformer',       'PC',     2017, 9.1, 14.99),
  ('God of War',                             'action-adventure', 'PS4',    2018, 9.8, 49.99),
  ('Stardew Valley',                         'simulation',       'PC',     2016, 9.2, 14.99),
  ('Disco Elysium',                          'rpg',              'PC',     2019, 9.5, 39.99),
  ('Animal Crossing: New Horizons',          'simulation',       'Switch', 2020, 9.0, 59.99),
  ('Metroid Dread',                          'action-adventure', 'Switch', 2021, 8.9, 59.99),
  ('Return of the Obra Dinn',                'puzzle',           'PC',     2018, 9.1, 19.99),
  ('Monster Hunter: World',                  'action-rpg',       'PC',     2018, 9.2, 29.99),
  ('Dead Cells',                             'roguelike',        'PC',     2018, 9.0, 24.99),
  ('Outer Wilds',                            'adventure',        'PC',     2019, 9.4, 24.99);
