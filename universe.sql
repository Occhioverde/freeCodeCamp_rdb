CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR UNIQUE NOT NULL,
  size NUMERIC(5, 2) NOT NULL,
  stars_billions INT,
  description TEXT
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR UNIQUE NOT NULL,
  radius NUMERIC(5, 2) NOT NULL,
  type VARCHAR,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id)
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR UNIQUE NOT NULL,
  radius NUMERIC(5, 2) NOT NULL,
  type VARCHAR,
  habitable BOOLEAN,
  star_id INT NOT NULL REFERENCES star(star_id)
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR UNIQUE NOT NULL,
  radius NUMERIC(5, 2) NOT NULL,
  habitable BOOLEAN,
  distance INT,
  planet_id INT NOT NULL REFERENCES planet(planet_id)
);

CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  description TEXT
);


INSERT INTO galaxy (galaxy_id, name, size, stars_billions, description) VALUES
(1, 'Milky Way', 105.70, 400, 'A barred spiral galaxy containing our Solar System.'),
(2, 'Andromeda', 220.00, 1000, 'The nearest major galaxy to the Milky Way.'),
(3, 'Triangulum', 60.00, 40, 'A small spiral galaxy located in the Local Group.'),
(4, 'Sombrero', 50.00, 100, 'An unbarred spiral galaxy in the constellation Virgo.'),
(5, 'Whirlpool', 76.00, 160, 'An interacting grand-design spiral galaxy.'),
(6, 'Pinwheel', 170.00, 1000, 'A massive face-on spiral galaxy in Ursa Major.');

INSERT INTO star (star_id, name, radius, type, galaxy_id) VALUES
(1, 'Sun', 1.00, 'G-type Main-Sequence', 1),
(2, 'Alpheratz', 2.89, 'B-type Subgiant', 2),
(3, 'Mothallah', 3.30, 'F-type Subgiant', 3),
(4, 'Spica', 7.40, 'B-type Giant', 4),
(5, 'Cor Caroli', 2.30, 'A-type Main-Sequence', 5),
(6, 'M101-X1', 15.00, 'Wolf-Rayet', 6);

INSERT INTO planet (planet_id, name, radius, type, habitable, star_id) VALUES
(1, 'Earth', 1.00, 'Terrestrial', TRUE, 1),
(2, 'Mars', 0.53, 'Terrestrial', FALSE, 1),
(3, 'Jupiter', 11.20, 'Gas Giant', FALSE, 1),
(4, 'Andromeda Prime', 2.50, 'Super-Earth', TRUE, 2),
(5, 'Alpheratz-b', 8.40, 'Ice Giant', FALSE, 2),
(6, 'Triangulum I', 1.20, 'Terrestrial', TRUE, 3),
(7, 'Triangulum II', 14.50, 'Gas Giant', FALSE, 3),
(8, 'Spica Minor', 0.80, 'Terrestrial', FALSE, 4),
(9, 'Spica Major', 12.00, 'Gas Giant', FALSE, 4),
(10, 'Cor Caroli Alpha', 1.50, 'Ocean World', TRUE, 5),
(11, 'Pinwheel Beta', 1.10, 'Terrestrial', TRUE, 6),
(12, 'Pinwheel Gamma', 5.60, 'Ice Giant', FALSE, 6);

INSERT INTO moon (moon_id, name, radius, habitable, distance, planet_id) VALUES
(1, 'Luna', 0.27, FALSE, 384400, 1),
(2, 'Phobos', 0.01, FALSE, 9376, 2),
(3, 'Deimos', 0.01, FALSE, 23460, 2),
(4, 'Io', 0.28, FALSE, 421700, 3),
(5, 'Europa', 0.24, TRUE, 670900, 3),
(6, 'Ganymede', 0.41, FALSE, 1070400, 3),
(7, 'Callisto', 0.37, FALSE, 1882700, 3),
(8, 'Andro-1', 0.15, FALSE, 150000, 4),
(9, 'Andro-2', 0.18, FALSE, 320000, 4),
(10, 'Alph-A', 0.35, FALSE, 500000, 5),
(11, 'Alph-B', 0.40, TRUE, 850000, 5),
(12, 'Tri-Alpha', 0.12, FALSE, 200000, 7),
(13, 'Tri-Beta', 0.14, FALSE, 450000, 7),
(14, 'Tri-Gamma', 0.20, FALSE, 780000, 7),
(15, 'Spica-I', 0.30, FALSE, 600000, 9),
(16, 'Spica-II', 0.32, TRUE, 900000, 9),
(17, 'Spica-III', 0.10, FALSE, 1200000, 9),
(18, 'Cor-I', 0.25, FALSE, 300000, 10),
(19, 'Pin-I', 0.19, FALSE, 400000, 12),
(20, 'Pin-II', 0.22, FALSE, 650000, 12);

INSERT INTO asteroid (asteroid_id, name, description) VALUES
(1, 'Ceres', 'The largest object in the asteroid belt and the only dwarf planet in the inner solar system.'),
(2, 'Vesta', 'One of the largest asteroids in the Solar System, with a mean diameter of about 525 kilometers.'),
(3, 'Eros', 'A near-Earth asteroid and the first asteroid ever orbited by a spacecraft.');
