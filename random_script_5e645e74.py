import mysql.connector
import uuid
import os

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Establish connection to MySQL
        # Note: You'll need to update these connection parameters
        connection = mysql.connector.connect(
            host='localhost',  # Update as needed
            database='your_database',  # Update as needed
            user='your_username',  # Update as needed
            password='your_password'  # Update as needed
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            cursor = connection.cursor()
            
            # Execute a SELECT query
            # Update this query as needed for your database
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Update table name
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()