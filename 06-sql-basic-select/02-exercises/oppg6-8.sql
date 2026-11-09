--6.1
SELECT Name, Region
FROM country
WHERE Continent = 'Asia'
ORDER BY Name ASC
-- Uten ORDER BY Name ASC blir det vilkårlig hvilken by som kommer

--6.2
SELECT Name, SurfaceArea
FROM country
ORDER BY SurfaceArea DESC
LIMIT 8;

--6.3
SELECT Name, city.District, city.Population, id
FROM city
WHERE CountryCode = 'CAN'
ORDER BY District ,
         Population DESC,
         Id;

--6.4
-- uten sortering
SELECT Code, Name
FROM country
limit 5;
-- Med sortering alfabetisk
SELECT Code, Name
FROM country
ORDER BY Name ASC
limit 5;

--7.1
SELECT Name
FROM country
WHERE Name LIKE 'B%'
ORDER BY Name;

SELECT Name
FROM country
WHERE Name LIKE 'Br%'
ORDER BY Name;
--Utvalget blir naturlig nok redusert til kun å gjelde land som starter me Br

--7.2
SELECT Name
FROM country
WHERE Name LIKE '%stan'
ORDER BY Name;
-- Bruker % først. % betyr alle tegn kan være med så lenge de kommer før 'stan', er ikke noe bestemt antall

SELECT Name
FROM country
WHERE Name LIKE '%is%'
ORDER BY Name;
-- Bruker % før og etter 'is', det fører til at alle land som har navn der 'is' er en del av navnet blir vist

--7.3
SELECT Name
FROM country
WHERE Name LIKE '_a%'
ORDER BY Name;
-- En bruker 1 '_' for hver bokstav en vil ha, siden 'a' skal være bokstav nummer 2 trenger men 1'_', % bruker du siden du ikke vet hvor mange bokstaver resten av navnet er

SELECT Name
FROM country
WHERE Name LIKE '____'
ORDER BY Name;
-- Siden jeg kun skal ha navn som består av 4 bokstaver bruker jeg 4 '_' , en for hver bokstav

--8.1
SELECT Name, CountryCode, Population
FROM city
WHERE CountryCode IN('FRA', 'ESP', 'PRT')
ORDER BY CountryCode;

--8.2
SELECT Name, CountryCode, Population
FROM city
WHERE (CountryCode = 'FRA'
    OR CountryCode = 'ESP'
    OR CountryCode =  'PRT')
    AND Population >= 300000
ORDER BY Name;

--8.3
SELECT Name, LifeExpectancy
FROM country
WHERE LifeExpectancy IS NULL;
-- NULL betyr bare at det ikke er registrert data for den akuelle kolonne

--8.4
SELECT Name, LifeExpectancy
FROM country
WHERE LifeExpectancy IS NOT NULL
ORDER BY LifeExpectancy DESC
LIMIT 10;

SELECT Name, LifeExpectancy, Code
FROM country
WHERE LifeExpectancy IS NOT NULL
ORDER BY Code
LIMIT 10;

