import mysql.connector
from werkzeug.security import generate_password_hash

db = mysql.connector.connect(
    host='localhost',
    user='root',
    password='Veer@1008',
    database='carbon_trade_db'
)

cursor = db.cursor()

users = [
    ('alice',  generate_password_hash('pass123')),
    ('bob',    generate_password_hash('pass123')),
    ('carol',  generate_password_hash('pass123')),
    ('dave',   generate_password_hash('pass123')),
    ('admin1', generate_password_hash('pass123')),
]

for username, hashed in users:
    cursor.execute(
        "UPDATE users SET password_hash=%s WHERE username=%s",
        (hashed, username)
    )

db.commit()
db.close()
print("All passwords hashed successfully!")