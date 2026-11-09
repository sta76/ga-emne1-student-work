-- en database er en måte å lagre/sentralisere data i som i en fil, flere kan jobbe samtidig med en database
    --World er selve databasen, samlingen av data og tabeller.
-- Et DBMS (Database Management System) er selve databaseserveren/motoren som administrerer dataene, feks. MySql
--SQL er språket du bruker til å  hente, redigere osv. dataene i databasen
    --DataGrip er en SQL klient/IDE som lar deg jobbe med dataene i databasen
-- Docker lar en kjøre en "versjon" av databasen i et lukket system

--2.2
SELECT ID, Name, Population, CountryCode, District
from city;
--En rad gir deg alle data lagret for den aktuelle byen
-- Name er navnet på byen
-- CountryCode er et en kode på 3 bokstaver for hvert land i verden, 'AFG' er Afganistan
-- District er det samme som et fylke i Norge
-- Population er folketall
-- Name har datatypen char da det bruker bokstaver på navnet på en by
-- mens folketall og population er int, siden det er tall

--2.3
-- primørnøkkel i city er id(int) og country er det Code(char)
-- city.CountryCode er fremmednøkkel til country.code
-- Flere byer kan ha samme landkode da et land har flere byer

--3.1
SELECT  *
from country
-- Code er landskoden 'ABW' for Aruba
-- Name er navnet på landet
-- Continent hvilket kontinet ligger landet i
-- population sier hvor mange innbyggere det er i landet
-- * betyr at du vil ha alt i tabell country

--3.2
SELECT  Code, Name, Continent
from country

-- endre slik at Name kommer først
SELECT  Name, Code, Continent
from country

--3.3
SELECT  Name, CountryCode, District
FROM city;
-- Nå får en BARE navn på by, landskode og hvilket destrikt byen ligger i
-- En slik SELECT-spørring endrer ikke data da du ikke skriver til databasen, en bare henter ut
