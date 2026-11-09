
import mysql.connector
from mysql.connector import Error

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
            usr_region = input("Skriv region: ")
            low_population = int(input("Skriv inn minimum innbyggertal: "))
            sql = (
                "SELECT  Name, Population "
                "FROM country "
                "WHERE Region = %s "
                "AND Population >= %s "
                "ORDER BY Name ASC "
            )
            cursor.execute(sql,(usr_region, low_population,))
            rows=cursor.fetchall()
            if not rows:
                print("No countries found")
            else:
               for name,population in rows:
                    print(f"{name} has a population of {population}")
except Error as e:
    print(f"Error while connecting to MySQL: {e}")