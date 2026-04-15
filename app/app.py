from flask import Flask, render_template
import mysql.connector
import time

app = Flask(__name__)

def get_db_connection():
    for _ in range(10):
        try:
            connection = mysql.connector.connect(
                host="db",
                user="ecommerce_user",
                password="ecommerce_pass",
                database="ecommerce"
            )
            return connection
        except mysql.connector.Error:
            time.sleep(3)
    return None

@app.route("/")
def home():
    connection = get_db_connection()
    products = []

    if connection:
        cursor = connection.cursor(dictionary=True)
        cursor.execute("SELECT id, name, price, description, image, category FROM products")
        products = cursor.fetchall()
        cursor.close()
        connection.close()

    return render_template("index.html", products=products)

@app.route("/health")
def health():
    return "OK", 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)