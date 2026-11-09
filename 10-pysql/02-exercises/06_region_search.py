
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
            sql = (
                "SELECT  Name, Population "
                "FROM country "
                "WHERE Region = %s "
                "ORDER BY Name ASC "
            )
            cursor.execute(sql,(usr_region,))
            rows=cursor.fetchall()
            if not rows:
                print("No countries found")
            else:
               for name,population in rows:
                    print(f"{name} has a population of {population}")
except Error as e:
    print(f"Error while connecting to MySQL: {e}")