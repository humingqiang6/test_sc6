import random
import string

def generate_sqlite_script():
    # Generate a random filename
    random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

    # Content for the SQLite script
    script_content = '''import sqlite3
import random
import string

def create_table():
    # Generate a random database name
    db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = ''.join(random.choices(string.ascii_lowercase, k=8))
    cursor.execute(f"""CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )""")
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Created table \'{table_name}\' in database \'{db_name}\'")

if __name__ == "__main__":
    create_table()
'''

    # Write the content to the randomly named file
    with open('/workspace/' + random_filename, 'w') as f:
        f.write(script_content)

    print(f'Created SQLite script: {random_filename}')

if __name__ == "__main__":
    generate_sqlite_script()