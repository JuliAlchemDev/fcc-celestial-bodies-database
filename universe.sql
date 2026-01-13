

CREATE DATABASE universe; 

-- \c universe; -- connect to the universe database

DROP TABLE IF EXISTS comet CASCADE;
DROP TABLE IF EXISTS moon CASCADE;
DROP TABLE IF EXISTS planet CASCADE;
DROP TABLE IF EXISTS star CASCADE;
DROP TABLE IF EXISTS galaxy CASCADE;

CREATE TABLE galaxy(
    galaxy_id SERIAL PRIMARY KEY, 
    name VARCHAR(100) UNIQUE NOT NULL,
    size NUMERIC,
    is_spiral BOOLEAN NOT NULL,
    distance_from_earth INT
);
CREATE TABLE star(
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INT REFERENCES galaxy(galaxy_id), 
    luminosity NUMERIC,
    is_supernova BOOLEAN NOT NULL
);
CREATE TABLE planet(
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    star_id INT REFERENCES star(star_id),
    diameter INT,
    has_life BOOLEAN NOT NULL,
    mass NUMERIC
);
CREATE TABLE moon(
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    planet_id INT REFERENCES planet(planet_id),
    radius INT,
    is_habitable BOOLEAN NOT NULL,
    composition TEXT
);

CREATE TABLE comet(
    comet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INT REFERENCES galaxy(galaxy_id),
    orbit_period NUMERIC,
    tail_length INT,
    is_visible BOOLEAN NOT NULL
);

INSERT INTO galaxy(name, size, is_spiral, distance_from_earth) VALUES 
('Milky Way', 100000, TRUE,  0),                  
('Andromeda', 220000, TRUE, 2537000),            
('Triangulum', 60000, TRUE, 3000000),            
('Whirlpool', 60000, TRUE, 23000000),        
('Sombrero', 49000  , FALSE, 31000000),          
('Pinwheel', 170000 , TRUE, 21000000);      

INSERT INTO star(name, galaxy_id, luminosity, is_supernova) VALUES 
('Sol', 1, 1.0, FALSE),
('Proxima Centauri', 1, 0.0017, FALSE),
('Alpha Centauri A', 1, 1.519, FALSE),
('Alpha Centauri B', 1, 0.5, FALSE),
('Sirius', 1, 25.4, FALSE),
('Vega', 1, 40.12, FALSE);

INSERT INTO planet(name, star_id, diameter, has_life, mass) VALUES 
('Mercury', 1, 4880, FALSE, 0.055),
('Venus', 1, 12104, FALSE, 0.815),
('Earth', 1, 12742, TRUE, 1.0),
('Mars', 1, 6779, FALSE, 0.107),
('Jupiter', 1, 139820, FALSE, 317.8),
('Saturn', 1, 116460, FALSE, 95.2),
('Uranus', 1, 50724, FALSE, 14.5),
('Neptune', 1, 49244, FALSE, 17.1),
('Kepler-22b', 2, 28900, FALSE, 36.0),
('Proxima b', 2, 12000, FALSE, 1.27),
('Alpha b', 3, 25000, FALSE, 5.5),
('Alpha c', 3, 38000, FALSE, 8.2);

INSERT INTO moon(name, planet_id, radius, is_habitable, composition) VALUES
('Moon', 3, 1737, FALSE, 'Rock'),
('Phobos', 4, 11, FALSE, 'Rock'),
('Deimos', 4, 6, FALSE, 'Rock'),
('Io', 5, 1821, FALSE, 'Rock/Lava'),
('Europa', 5, 1560, FALSE, 'Ice'),
('Ganymede', 5, 2634, FALSE, 'Ice/Rock'),
('Callisto', 5, 2410, FALSE, 'Ice/Rock'),
('Titan', 6, 2575, FALSE, 'Ice'),
('Enceladus', 6, 252, FALSE, 'Ice'),
('Mimas', 6, 198, FALSE, 'Ice'),
('Miranda', 7, 235, FALSE, 'Ice/Rock'),
('Ariel', 7, 578, FALSE, 'Ice/Rock'),
('Umbriel', 7, 584, FALSE, 'Ice/Rock'),
('Titania', 7, 788, FALSE, 'Ice/Rock'),
('Oberon', 7, 761, FALSE, 'Ice/Rock'),
('Triton', 8, 1353, FALSE, 'Ice/Rock'),
('Nereid', 8, 170, FALSE, 'Ice'),
('KeplerMoon1', 9, 3000, FALSE, 'Rock'),
('ProximaMoon1', 10, 2000, FALSE, 'Rock'),
('AlphaMoon1', 11, 2500, FALSE, 'Rock');

INSERT INTO comet(name, galaxy_id, orbit_period, tail_length, is_visible) VALUES
('Halley', 1, 75, 24, TRUE),
('Encke', 1,	3.3, 10, TRUE),
('Hale-Bopp', 1,	2533, 40, FALSE),
('Hyakutake', 1,	10000, 30, FALSE),
('McNaught', 1,	92, 50, FALSE);