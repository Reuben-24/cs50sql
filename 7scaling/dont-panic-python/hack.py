import sqlite3

password = input("Password: ")

with sqlite3.connect('dont-panic.db') as conn:
    cursor = conn.cursor()
    cursor.execute("UPDATE users SET password = ? WHERE username = 'admin';", (password,))




