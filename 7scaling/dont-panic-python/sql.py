import sqlite3

# use sql live through python
db = input("Database Name: ")
query = input("Query: ")


with sqlite3.connect(db) as conn:
    try:
        cursor = conn.cursor()
        cursor.execute(query)
        print(cursor.fetchall())
    except sqlite3.OperationalError:
        print("Enter Valid SQL Query")

