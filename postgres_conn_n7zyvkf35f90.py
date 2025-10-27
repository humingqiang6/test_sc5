#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Database user
        password (str): User password
        port (int): Database port (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        sys.exit(1)


def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        results: Query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            return results
        else:
            # For non-SELECT queries
            connection.commit()
            print("Query executed successfully!")
            return None
            
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")
        connection.rollback()
        return None
    finally:
        if cursor:
            cursor.close()


def main():
    """Main function to demonstrate PostgreSQL connection"""
    
    # Database connection parameters
    # These would typically come from environment variables or config files
    db_config = {
        'host': 'localhost',      # Replace with your host
        'database': 'mydb',       # Replace with your database name
        'user': 'myuser',         # Replace with your username
        'password': 'mypass',     # Replace with your password
        'port': 5432              # Default PostgreSQL port
    }
    
    print("Attempting to connect to PostgreSQL...")
    
    # Connect to the database
    conn = connect_to_postgres(**db_config)
    
    try:
        # Example: Execute a simple query
        result = execute_query(conn, "SELECT version();")
        if result:
            print("PostgreSQL version:", result[0][0])
        
        # Example: List all tables
        result = execute_query(conn, "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        if result:
            print("Tables in the database:")
            for table in result:
                print(f"  - {table[0]}")
    
    except Exception as e:
        print(f"Error during operations: {e}")
    
    finally:
        # Close the connection
        if conn:
            conn.close()
            print("PostgreSQL connection is closed.")


if __name__ == "__main__":
    main()