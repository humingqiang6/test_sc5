#!/usr/bin/env python3
"""
Python script to connect to PostgreSQL using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os
from typing import Optional


def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "password",
    port: str = "5432"
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host
        database: Database name
        user: Database user
        password: Database password
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Create connection string
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
    
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a SQL query on the given connection
    
    Args:
        connection: Active PostgreSQL connection
        query: SQL query to execute
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch results
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            for row in results:
                print(row)
        
        # Commit changes for non-SELECT queries
        else:
            connection.commit()
            print("Query executed successfully")
        
        cursor.close()
    
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    print("Connecting to PostgreSQL...")
    
    # You can set environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "password")
    db_port = os.getenv("DB_PORT", "5432")
    
    # Connect to database
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        # Example: Get PostgreSQL version
        execute_query(conn, "SELECT version();")
        
        # Example: List all tables
        execute_query(conn, "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        
        # Close connection
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to connect to database.")


if __name__ == "__main__":
    main()