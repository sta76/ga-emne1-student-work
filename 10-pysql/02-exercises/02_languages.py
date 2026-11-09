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
            sql = (
                "SELECT Language, Percentage "
                "FROM countrylanguage "
                "WHERE CountryCode = 'SWE' "
                "ORDER BY Language ASC ")
            cursor.execute(sql)
            rows=cursor.fetchall()
            for language, percent in rows:
                print(f"Language:{language}, Percentage:{percent}")

except Error as e:
    print(f"Error while connecting to MySQL: {e}")