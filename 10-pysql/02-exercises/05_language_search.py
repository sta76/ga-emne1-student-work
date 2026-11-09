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
            country_code = input("Skriv inn landkoden(3 bokstaver): ")
            sql = (
                "SELECT Language, Percentage, IsOfficial "
                "FROM countrylanguage "
                "WHERE CountryCode = %s "
                "ORDER BY Language ASC ")
            cursor.execute(sql,(country_code,))
            rows=cursor.fetchall()
            if not rows:
                print("No countries found")
            else:
                print(f"{'Språk':<25} {'Prosent':<4} {'Status':>13}")
                print("-"*60)
                for language, percentage, is_official in rows:
                    status_tekst = "IS" if is_official== 'T' else "IS NOT"
                    print(f"{language:<25} {percentage:>3.1f}% {status_tekst:>13} official")
                print(f"Det er totalt {len(rows)} språk rader")

except Error as e:
    print(f"Error while connecting to MySQL: {e}")