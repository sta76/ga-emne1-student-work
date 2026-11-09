-- oppg4.1
SELECT Name, District, Population
FROM city
WHERE CountryCode = 'JPN';

--4.2
SELECT Name, Population
FROM country
WHERE Continent = 'South America';
-- Må ha ' ' rundt tekstverdien

--4.3
SELECT Name, SurfaceArea
FROM country
WHERE SurfaceArea < 1000;
-- < betyr mindre enn tallet du bruker.
-- <= betyr mindre enn eller lik tallet

--4.4
SELECT Name, CountryCode, District
FROM city
WHERE District <> 'California';
-- Siden det ikke er spesifisert USA i landskode vil den hante byer fra hele verden, men ikke fra distriktet California

--5.1
SELECT Name, Population
FROM city
WHERE CountryCode = 'BRA'
    AND Population >=500000;

--5.2
SELECT Name, Population
FROM country
WHERE Population > 2000000
    AND Population < 8000000
ORDER BY Population ASC

--5.3
SELECT Name, CountryCode, Population
FROM city
WHERE (CountryCode ='AUS'
    OR CountryCode ='NZL')
    AND Population > 200000
--Siden det er () rundt begge landskodene skal de bli avaluert først og så skal det valges at også folketall må være større enn 200000
-- Uten () gjelder 200000 kun for New Zealand