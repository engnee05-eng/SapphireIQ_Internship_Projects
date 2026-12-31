-- Global Population and Geographic Insights - Sapphire IQ
-- MySQL 8.0 or later
--
-- Use the World data loaded in sapphire_world.
-- SELECT picks the columns, and WHERE filters the rows.
-- ORDER BY sorts the results. DESC puts the largest values first.

-- Select the schema containing the three World tables before running.
-- For a local import named sapphire_world, run USE sapphire_world first.

-- 1. Exploring countries and cities

-- 1.1 List all countries
SELECT Code, Name, Continent, Population
FROM country
ORDER BY Name;

-- 1.2 First 10 countries alphabetically
SELECT Name, Population
FROM country
ORDER BY Name, Code
LIMIT 10;

-- 1.3 Countries in Asia, Europe and Africa
SELECT Name, Continent
FROM country
WHERE Continent IN ('Asia', 'Europe', 'Africa')
ORDER BY Continent, Name;

-- 1.4 Cities with more than 5 million people
SELECT Name AS City, CountryCode, Population
FROM city
WHERE Population > 5000000
ORDER BY Population DESC, ID;

-- 2. Joining the tables

-- 2.1 Each city and its country
-- Match each city's country code with the code in country.
SELECT city.Name AS City, country.Name AS Country
FROM city
JOIN country ON city.CountryCode = country.Code
ORDER BY country.Name, city.Name;

-- 2.2 Each country and its capital
-- Keep the country in the result even if its capital is missing.
SELECT country.Name AS Country, city.Name AS Capital
FROM country
LEFT JOIN city ON country.Capital = city.ID
              AND country.Code = city.CountryCode
ORDER BY country.Name;

-- 2.3 Countries, cities and languages
-- The language data is for the country, so each city gets its country's languages.
SELECT country.Name AS Country, city.Name AS City, countrylanguage.Language
FROM country
JOIN city ON country.Code = city.CountryCode
JOIN countrylanguage ON country.Code = countrylanguage.CountryCode
ORDER BY country.Name, city.Name, countrylanguage.Language;

-- 2.4 Countries without a recorded city
-- If there is no matching city, its ID will be NULL.
SELECT country.Code, country.Name
FROM country
LEFT JOIN city ON country.Code = city.CountryCode
WHERE city.ID IS NULL
ORDER BY country.Name;

-- 3. Population by continent

-- 3.1 Number of countries
SELECT Continent, COUNT(*) AS CountryCount
FROM country
GROUP BY Continent
ORDER BY CountryCount DESC;

-- 3.2 Total population
SELECT Continent, SUM(Population) AS TotalPopulation
FROM country
GROUP BY Continent
ORDER BY TotalPopulation DESC;

-- 3.3 Average country population
SELECT Continent, ROUND(AVG(Population), 2) AS AveragePopulation
FROM country
GROUP BY Continent
ORDER BY AveragePopulation DESC;

-- 3.4 Continents with more than 500 million people
SELECT Continent, SUM(Population) AS TotalPopulation
FROM country
GROUP BY Continent
HAVING SUM(Population) > 500000000
ORDER BY TotalPopulation DESC;

-- 4. Comparing populations

-- 4.1 Countries with more than 100 million people
SELECT Name, Continent, Population
FROM country
WHERE Population > 100000000
ORDER BY Population DESC;

-- 4.2 Top 5 countries in each continent
-- Number the countries by population within each continent.
-- Then keep the first five in each group.
WITH RankedCountries AS (
    SELECT Name, Continent, Population,
           ROW_NUMBER() OVER (
               PARTITION BY Continent ORDER BY Population DESC, Code
           ) AS CountryRank
    FROM country
)
SELECT Name, Continent, Population, CountryRank
FROM RankedCountries
WHERE CountryRank <= 5
ORDER BY Continent, CountryRank;

-- 4.3 Each country's share of its continent's population
-- Add up each continent's population, then find each country's share.
-- NULLIF avoids dividing by zero for a continent with no population.
SELECT country.Name, country.Continent, country.Population,
       ROUND(100.0 * country.Population / NULLIF(totals.TotalPopulation, 0), 2) AS Percentage
FROM country
JOIN (
    SELECT Continent, SUM(Population) AS TotalPopulation
    FROM country
    GROUP BY Continent
) AS totals ON country.Continent = totals.Continent
ORDER BY country.Continent, country.Population DESC;

-- 4.4 Countries above their continent's average
-- Compare each country with the average for its own continent.
SELECT country.Name, country.Continent, country.Population
FROM country
WHERE country.Population > (
    SELECT AVG(other_country.Population)
    FROM country AS other_country
    WHERE other_country.Continent = country.Continent
)
ORDER BY country.Continent, country.Population DESC;

-- 5. Stored procedures
-- I can run these saved queries again using CALL.

-- 5.1 Countries in a selected continent
DROP PROCEDURE IF EXISTS CountriesByContinent;
CREATE PROCEDURE CountriesByContinent(IN continent_name VARCHAR(20))
SELECT Name, Continent, Population
FROM country
WHERE Continent = continent_name
ORDER BY Population DESC;

-- 5.2 Top 5 cities in a selected country
DROP PROCEDURE IF EXISTS TopCitiesByCountry;
CREATE PROCEDURE TopCitiesByCountry(IN country_code CHAR(3))
SELECT Name AS City, Population
FROM city
WHERE CountryCode = country_code
ORDER BY Population DESC, ID
LIMIT 5;

-- 5.3 Number of official languages in each country
DROP PROCEDURE IF EXISTS OfficialLanguageCounts;
CREATE PROCEDURE OfficialLanguageCounts()
SELECT country.Name AS Country, COUNT(countrylanguage.Language) AS OfficialLanguages
FROM country
LEFT JOIN countrylanguage
  ON country.Code = countrylanguage.CountryCode AND countrylanguage.IsOfficial = 'T'
GROUP BY country.Code, country.Name
ORDER BY OfficialLanguages DESC, country.Code;

-- 5.4 Population summary for a selected continent
DROP PROCEDURE IF EXISTS ContinentPopulationSummary;
CREATE PROCEDURE ContinentPopulationSummary(IN continent_name VARCHAR(20))
SELECT Continent, COUNT(*) AS CountryCount,
       SUM(Population) AS TotalPopulation,
       ROUND(AVG(Population), 2) AS AveragePopulation,
       MAX(Population) AS HighestPopulation,
       MIN(Population) AS LowestPopulation
FROM country
WHERE Continent = continent_name
GROUP BY Continent;

-- Example calls
CALL CountriesByContinent('Asia');
CALL TopCitiesByCountry('IND');
CALL OfficialLanguageCounts();
CALL ContinentPopulationSummary('Europe');

-- 6. Tracking city population changes
-- The trigger saves the old and new values when a population changes.

-- 6.1 Create a table to keep the population changes
CREATE TABLE IF NOT EXISTS city_population_audit (
    AuditID BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    CityID INT NOT NULL,
    CityName VARCHAR(35) NOT NULL,
    CountryCode CHAR(3) NOT NULL,
    OldPopulation INT NOT NULL,
    NewPopulation INT NOT NULL,
    ChangedAt TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP(6)
) ENGINE = InnoDB;

-- 6.2 Save a change only if the population is different
DROP TRIGGER IF EXISTS city_population_after_update;
CREATE TRIGGER city_population_after_update
AFTER UPDATE ON city
FOR EACH ROW
INSERT INTO city_population_audit
    (CityID, CityName, CountryCode, OldPopulation, NewPopulation)
SELECT NEW.ID, NEW.Name, NEW.CountryCode, OLD.Population, NEW.Population
WHERE OLD.Population <> NEW.Population;

-- 6.3 Test the trigger with Kabul (ID 1)
-- ROLLBACK removes the test change and the audit row.
START TRANSACTION;
SELECT ID, Name, Population FROM city WHERE ID = 1;
UPDATE city SET Population = Population + 1 WHERE ID = 1;
SELECT * FROM city_population_audit
WHERE CityID = 1
ORDER BY AuditID DESC
LIMIT 1;

ROLLBACK;
SELECT ID, Name, Population FROM city WHERE ID = 1;

-- 6.4 Show the committed population change history
SELECT * FROM city_population_audit
ORDER BY ChangedAt, AuditID;
