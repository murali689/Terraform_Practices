from flask import Flask
import psycopg2
import os

app = Flask(__name__)

DB_HOST = os.environ["DB_HOST"]
DB_NAME = os.environ["DB_NAME"]
DB_USER = os.environ["DB_USER"]
DB_PASSWORD = os.environ["DB_PASSWORD"]

@app.route("/")
def home():
    conn = psycopg2.connect(
        host=DB_HOST,
        database=DB_NAME,
        user=DB_USER,
        password=DB_PASSWORD,
        sslmode="require"
    )

    cursor = conn.cursor()

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS users (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100),
            email VARCHAR(150)
        )
    """)

    cursor.execute("SELECT * FROM users ORDER BY id")
    rows = cursor.fetchall()

    conn.commit()
    cursor.close()
    conn.close()

    html = """
    <html>
    <head>
        <title>AKS Private Database Demo</title>
        <style>
            body {
                font-family: Arial;
                margin: 40px;
            }
            table {
                border-collapse: collapse;
                width: 600px;
            }
            th, td {
                border: 1px solid black;
                padding: 10px;
                text-align: left;
            }
        </style>
    </head>
    <body>
        <h1>AKS + PostgreSQL Private Database</h1>
        <h2>Users</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
            </tr>
    """

    for row in rows:
        html += f"""
            <tr>
                <td>{row[0]}</td>
                <td>{row[1]}</td>
                <td>{row[2]}</td>
            </tr>
        """

    html += """
        </table>
    </body>
    </html>
    """

    return html

@app.route("/health")
def health():
    return "Application is healthy"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)