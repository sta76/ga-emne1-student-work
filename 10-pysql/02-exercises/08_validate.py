
import mysql.connector
from mysql.connector import Error

usr_region = input("Skriv region: ")
usr_population = input("Skriv inn minimum innbyggertal: ")
try:
    min_population = int(usr_population)
    if min_population < 0:
        print("Feil!. Innbyggertall må være positivt")
        exit()
except ValueError:
    print("Feil!. Du må skrive heltall ikke tekst")
    exit()

try:
    print("connecting to world")
    with mysql.connector.connect(
        host="localhost",
        port=3306,
        user="root",
        password="gokstad",
        database="world"
    ) as connection:
        print("connected to world")
        with connection.cursor() as cursor:
            sql = (
                "SELECT  Name, Population "
                "FROM country "
                "WHERE Region = %s "
                "AND Population >= %s "
                "ORDER BY Name ASC "
            )
            cursor.execute(sql,(usr_region, min_population,))
            rows=cursor.fetchall()
            if not rows:
                print("No countries found")
            else:
               for name,population in rows:
                    print(f"{name} has a population of {population}")
except Error as e:
    print(f"Error while connecting to MySQL: {e}")

# Parametrisering må brukes ellers vet ikke spørringen hvilke tall bruker tastet inn