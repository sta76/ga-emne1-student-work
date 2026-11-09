CREATE DATABASE IF NOT EXISTS
    animal_shelter_practice;

USE animal_shelter_practice;

CREATE TABLE areas(
    id INT AUTO_INCREMENT,
    name VARCHAR(40) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE (name)
);

CREATE TABLE animals(
    id INT AUTO_INCREMENT,
    name VARCHAR(40) NOT NULL,
    species VARCHAR(20) NOT NULL,
    weight DECIMAL(5,2) NULL,
    admitted_on DATE NULL,
    area_id INT NOT NULL,
    primary key (id),
    FOREIGN KEY (area_id) REFERENCES areas(id)
);

INSERT INTO areas(name)
VALUES ('Cat Wing');

INSERT INTO areas(name)
VALUES
    ('Dog Wing'),
    ('Small Animals'),
    ('Quiet Zone');

INSERT INTO animals(species, weight, name, admitted_on,area_id)
VALUES ('cat', 3.80,'Luna','2026-09-12',  1),
       ('cat',4.20, 'Milo',NULL,1),
       ('dog',18.50, 'Rex','2026-09-15',2),
       ('dog',NULL,'Nala','2026-09-17',2),
       ('rabbit',1.6,'Pip','2026-09-20',3),
       ('rabbit',2.10,'Luna',NULL,3);

SELECT id, name,species,area_id
FROM animals
ORDER BY species;

SELECT id, name,species,area_id
FROM animals
ORDER BY id;

SELECT id, name,species,area_id
FROM animals
WHERE name = 'Luna';
-- For å finne bare den ene 'Luna' kan en legge til AND species = 'cat'

SELECT id, name,species,area_id
FROM animals
WHERE admitted_on IS NULL ;

SELECT id, name,species,area_id
FROM animals
WHERE weight IS NULL;

SELECT COUNT(*) AS AnimalCount
FROM animals;

SELECT COUNT(*) AS AreaCount
FROM areas;

SELECT COUNT(*) AS AnimalCount
FROM animals
WHERE area_id = 4;

SELECT COUNT(*) AS AnimalCount
FROM animals
WHERE area_id = 3;

-- oppg5.1
INSERT INTO areas(name)
VALUES ('Cat Wing');

-- oppg5.2
INSERT INTO animals(name, species, weight, admitted_on, area_id)
VALUES (Null, 'cat',3,'2026-09-10',1);
-- Har definert at navn ikke kan være tomt, derfor får en feilmelding

INSERT INTO animals(name, species, weight, admitted_on, area_id)
VALUES ('Kira', 'cat',3,'2026-09-10',NULL);
-- area_id er definert til at den ikke kan være NULL, får derfor felmelding

-- oppg5.3
INSERT INTO animals(name, species, weight, admitted_on, area_id)
VALUES ('Kira', 'cat',3,'2026-09-10',5);

-- oppg5.4
INSERT INTO animals(id,name, species, weight, admitted_on, area_id)
VALUES (10,'Julius', 'cat',3,'2026-09-10',1);
-- Primær nøkkel er det som unikt for registrering av dyrene, ikke navnet. Dyrene kan derfor ha likt navn, men blir identifisert med primærnøkkelen id
