import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would need to be updated with actual values
        connection_params = {
            'host': 'localhost',      # or your database host
            'database': 'your_db',    # your database name
            'user': 'your_username',  # your username
            'password': 'your_password',  # your password
            'port': '5432'           # default PostgreSQL port
        }
        
        # Establish the connection
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return False

if __name__ == "__main__":
    success = connect_to_postgres()
    if success:
        print("Successfully connected to PostgreSQL!")
    else:
        print("Failed to connect to PostgreSQL!")
        sys.exit(1)