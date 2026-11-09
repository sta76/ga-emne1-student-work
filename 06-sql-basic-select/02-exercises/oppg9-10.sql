--oppg9.1
SELECT COUNT(*) AS CountryCode
FROM country;

SELECT COUNT(*) AS CityCode
FROM city;
--Count teller alle kolonnene og gir tilbake antallet, ikke noe annet

--Oppg9.2
SELECT COUNT(*) AS LargeCityCode
FROM city
WHERE CountryCode = 'MEX'
    AND Population >= 500000;

SELECT Name, Population
FROM city
WHERE CountryCode = 'MEX'
    AND Population >= 500000;

--9.3
SELECT COUNT(*) AS LifeExpectencyIsNULL
FROM country
WHERE LifeExpectancy IS NULL;
-- 17stk

SELECT COUNT(*) AS LifeExpectencyIsNotNULL
FROM country
WHERE LifeExpectancy IS NOT NULL;
-- 222stk
-- Totalen blir 17 + 222 = 239 som er lik totalt antall land som er registrert i databasen
-- Må være lik da et land enten har registrert levealder eller har ikke registrert det.
-- Kan ikke være begge deler

--oppg.10.1
SELECT Name Population
FROM city
WHERE CountryCode = 'ITA';
--Rettet versjon under, mangler ',' mellom Name og Population
SELECT Name, Population
FROM city
WHERE CountryCode = 'ITA';

--oppg.10.2
SELECT Name, Population
FROM city
WHERE CountryCode = 'ITA';
-- kolonnenavne er "overskriften/forklarende ord" til tekstverdien.
-- tekstverdien har nesten alltid enkle hermetegn/fnutter rundt seg

--oppg.10.3
-- orginal
SELECT Name, CountryCode, Population
FROM city
WHERE CountryCode = 'EGY'
    OR CountryCode = 'MAR' AND Population > 1000000;
-- Denne tillater alle egyptiske byer og kun byer i Marokko som får AND med seg
-- denne avaluerer først: hvor land er Egypt
-- deretter:  eller hvor land er Marokko og folketall er større en 1000000

SELECT Name, CountryCode, Population
FROM city
WHERE (CountryCode = 'EGY'
OR CountryCode = 'MAR') AND Population > 1000000;
-- denne avaluerer først: hvor land er Egypt eller hvor land er Marokko
-- deretter: og folketall er større en 1000000

--oppg.10.4
SELECT Name, HeadOfState
FROM country
WHERE HeadOfState IS NULL;
--NULL er ikke en verdi som tall '0' eller tom tekst,
-- Likhetstegnet = sjekker om to faktiske verdier er like,
-- og derfor må vi bruke tilstandssjekken IS NULL i stedet for = NULL.