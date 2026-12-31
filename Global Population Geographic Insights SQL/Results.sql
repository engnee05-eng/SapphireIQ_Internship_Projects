-- Population by continent
SELECT Continent, COUNT(*) AS Countries,
       SUM(Population) AS PopulationTotal,
       ROUND(100.0 * SUM(Population) / NULLIF((SELECT SUM(Population) FROM country), 0), 2) AS SharePct
FROM country GROUP BY Continent ORDER BY PopulationTotal DESC;

-- Five largest populations
SELECT Name, Population FROM country ORDER BY Population DESC, Code LIMIT 5;

-- Five largest recorded cities
SELECT c.Name AS City, co.Name AS Country, c.Population
FROM city c JOIN country co ON co.Code = c.CountryCode
ORDER BY c.Population DESC, c.ID LIMIT 5;

-- Coverage of the city table
SELECT COUNT(*) AS CountriesWithoutCities, SUM(co.Population) AS PopulationWithoutCities
FROM country co LEFT JOIN city c ON c.CountryCode = co.Code WHERE c.ID IS NULL;
