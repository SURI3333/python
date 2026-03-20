-- ============================================================
-- Task 1: Database & MySQL Basics
-- ============================================================

-- ============================================================
-- 1. Create the Database
-- ============================================================
CREATE DATABASE training_db;
USE training_db;

-- ============================================================
-- 2. Create the 'animals' Table
-- ============================================================
-- Datatypes used:
--   INT          -> Numeric (id, age)
--   FLOAT        -> Numeric (weight_kg)
--   CHAR(1)      -> String - fixed length (gender)
--   VARCHAR(50)  -> String - variable length (name, species)
--   TEXT         -> String - long text (description)
--   BOOLEAN      -> Boolean (is_domestic)
--   DATE         -> Date (birth_date)
-- ============================================================

CREATE TABLE animals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    species VARCHAR(50) NOT NULL,
    gender CHAR(1),
    age INT,
    weight_kg FLOAT,
    is_domestic BOOLEAN,
    birth_date DATE,
    description TEXT
);

-- ============================================================
-- 3. CRUD Operations
-- ============================================================

-- ----- CREATE (INSERT) - Insert 5 records -----
INSERT INTO animals (name, species, gender, age, weight_kg, is_domestic, birth_date, description)
VALUES ('Bruno', 'Dog', 'M', 3, 25.5, TRUE, '2023-05-10', 'A friendly golden retriever');

INSERT INTO animals (name, species, gender, age, weight_kg, is_domestic, birth_date, description)
VALUES ('Whiskers', 'Cat', 'F', 2, 4.2, TRUE, '2024-01-15', 'A playful Persian cat');

INSERT INTO animals (name, species, gender, age, weight_kg, is_domestic, birth_date, description)
VALUES ('Simba', 'Lion', 'M', 5, 190.0, FALSE, '2021-08-20', 'A majestic African lion');

INSERT INTO animals (name, species, gender, age, weight_kg, is_domestic, birth_date, description)
VALUES ('Nemo', 'Fish', 'M', 1, 0.3, TRUE, '2025-03-12', 'A small orange clownfish');

INSERT INTO animals (name, species, gender, age, weight_kg, is_domestic, birth_date, description)
VALUES ('Bella', 'Horse', 'F', 7, 450.0, TRUE, '2019-11-05', 'A beautiful brown mare');

-- ----- READ (SELECT) - Select all records -----
SELECT * FROM animals;

-- ----- UPDATE - Update one record using WHERE -----
UPDATE animals
SET weight_kg = 27.0, age = 4
WHERE name = 'Bruno';

-- Verify the update
SELECT * FROM animals WHERE name = 'Bruno';

-- ----- DELETE - Delete one record using WHERE -----
DELETE FROM animals
WHERE name = 'Nemo';

-- Verify the delete
SELECT * FROM animals;

-- ============================================================
-- 4. Comparison Operators in WHERE Clause
-- ============================================================

-- Equal to (=)
SELECT * FROM animals WHERE species = 'Dog';

-- Not equal to (!= or <>)
SELECT * FROM animals WHERE species != 'Cat';

-- Greater than (>)
SELECT * FROM animals WHERE age > 3;

-- Less than (<)
SELECT * FROM animals WHERE weight_kg < 10.0;

-- Greater than or equal to (>=)
SELECT * FROM animals WHERE age >= 5;

-- Less than or equal to (<=)
SELECT * FROM animals WHERE weight_kg <= 50.0;

-- BETWEEN (range check)
SELECT * FROM animals WHERE age BETWEEN 2 AND 6;

-- LIKE (pattern matching)
SELECT * FROM animals WHERE name LIKE 'B%';

-- IN (match any value in a list)
SELECT * FROM animals WHERE species IN ('Dog', 'Cat', 'Horse');

-- IS NULL / IS NOT NULL
SELECT * FROM animals WHERE description IS NOT NULL;
