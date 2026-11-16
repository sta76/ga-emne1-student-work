from flask import Flask
from flask import render_template
from flask import request

from mysql.connector import Error
from database import get_cities

app = Flask(__name__)
app.url_map.strict_slashes = False

@app.route("/")
def index():
    return render_template("index.html", heading = "Jobber med oppgave3", heading2 = "Fremdeles en test")

@app.route("/about")
def about():
    return render_template("about.html", author = "Ståle Sætre")

@app.route("/greet")
def greet():
    name = request.args.get("name", "").strip() or "Guest"

    return render_template("greet.html",message = "Hello, ",name=name)

@app.route("/cities")
def cities():
    code = request.args.get("country", "NOR").strip().upper()
    if (len(code) != 3) or not code.isascii() or not code.isalpha():
        return "invalid code", 400
    try:
        rows = get_cities(code)
    except Error:
        app.logger.exception("Database query failed")
        return "Database unavaileble", 503
    return render_template("cities.html", code = code, rows = rows, count = len(rows))