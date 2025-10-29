import sqlite3
import random
import string

def create_connection(db_file):
    """Create a database connection to the SQLite database specified by db_file"""
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f"Connected to SQLite database: {db_file}")
    except sqlite3.Error as e:
        print(f"Error connecting to database: {e}")
    return conn

def create_table(conn):
    """Create a sample table in the SQLite database"""
    try:
        sql_create_sample_table = """CREATE TABLE IF NOT EXISTS sample_data (
                                        id integer PRIMARY KEY,
                                        name text NOT NULL,
                                        email text,
                                        created_at datetime DEFAULT CURRENT_TIMESTAMP
                                    );"""
        cursor = conn.cursor()
        cursor.execute(sql_create_sample_table)
        print("Table 'sample_data' created successfully")
    except sqlite3.Error as e:
        print(f"Error creating table: {e}")

def insert_sample_data(conn):
    """Insert sample data into the table"""
    try:
        cursor = conn.cursor()
        sample_records = [
            ('John Doe', 'john@example.com'),
            ('Jane Smith', 'jane@example.com'),
            ('Bob Johnson', 'bob@example.com')
        ]
        cursor.executemany("INSERT INTO sample_data (name, email) VALUES (?, ?)", sample_records)
        conn.commit()
        print(f"Inserted {len(sample_records)} sample records")
    except sqlite3.Error as e:
        print(f"Error inserting data: {e}")

def main():
    # Generate a random database name
    random_db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Create a database connection
    conn = create_connection(random_db_name)
    
    if conn is not None:
        # Create table
        create_table(conn)
        
        # Insert sample data
        insert_sample_data(conn)
        
        # Close connection
        conn.close()
        print(f"Database '{random_db_name}' created with sample table and data")
    else:
        print("Error: Cannot create database connection")

if __name__ == '__main__':
    main()