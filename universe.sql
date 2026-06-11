CREATE DATABASE universe;
\c universe;

CREATE TABLE galaxy (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description TEXT,
    distance_from_earth INT,
    has_life BOOLEAN
);
INSERT INTO galaxy (name, description, distance_from_earth, has_life) VALUES 
('Milky Way', 'Our home galaxy', 0, true),
('Andromeda', 'Closest large galaxy', 2537000, false),
('Triangulum', 'Third largest in Local Group', 3000000, false),
('Whirlpool', 'Famous spiral galaxy', 23000000, false),
('Sombrero', 'Bright galaxy with bulge', 29000000, false);

CREATE TABLE star (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    galaxy_id INT REFERENCES galaxy(id),
    type VARCHAR(30),
    is_spherical BOOLEAN
);
INSERT INTO star (name, galaxy_id, type, is_spherical) VALUES 
('Sun', 1, 'Yellow dwarf', true),
('Proxima Centauri', 1, 'Red dwarf', true),
('Sirius', 1, 'Binary star', true),
('Alpha Andromedae', 2, 'Binary star', true),
('M33-V19', 3, 'Variable star', false),
('NGC 5194-1', 4, 'Blue giant', true),
('Sombrero-1', 5, 'Red giant', true),
('Betelgeuse', 1, 'Red supergiant', true),
('Vega', 1, 'White dwarf', true),
('Polaris', 1, 'Yellow supergiant', true);

CREATE TABLE planet (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    star_id INT REFERENCES star(id),
    has_water BOOLEAN,
    orbital_period INT
);
INSERT INTO planet (name, star_id, has_water, orbital_period) VALUES 
('Earth', 1, true, 365),
('Mars', 1, false, 687),
('Venus', 1, false, 225),
('Mercury', 1, false, 88),
('Jupiter', 1, false, 4333),
('Saturn', 1, false, 10759),
('Uranus', 1, false, 30687),
('Neptune', 1, false, 60190),
('Proxima b', 2, true, 11),
('Sirius b', 3, false, 50),
('Andromeda-1', 4, false, 100),
('Triangulum-1', 5, false, 200),
('Whirlpool-1', 6, false, 300),
('Sombrero-1', 7, false, 400),
('Betelgeuse b', 8, false, 1000);

CREATE TABLE moon (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    planet_id INT REFERENCES planet(id),
    diameter INT,
    is_inhabited BOOLEAN
);
INSERT INTO moon (name, planet_id, diameter, is_inhabited) VALUES 
('Moon', 1, 3474, false),
('Phobos', 2, 22, false),
('Deimos', 2, 12, false),
('Io', 5, 3643, false),
('Europa', 5, 3122, false),
('Ganymede', 5, 5268, false),
('Callisto', 5, 4821, false),
('Titan', 6, 5150, false),
('Enceladus', 6, 504, false),
('Mimas', 6, 396, false),
('Rhea', 6, 1528, false),
('Dione', 6, 1123, false),
('Tethys', 6, 1062, false),
('Iapetus', 6, 1469, false),
('Miranda', 7, 472, false),
('Ariel', 7, 1158, false),
('Umbriel', 7, 1169, false),
('Titania', 7, 1578, false),
('Oberon', 7, 1523, false),
('Triton', 8, 2706, false);

CREATE TABLE comet (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    orbit_period INT,
    tail_length INT
);
INSERT INTO comet (name, orbit_period, tail_length) VALUES 
('Halley', 76, 24),
('Hale-Bopp', 2380, 50),
('Hyakutake', 11300, 30);
