#!/usr/bin/env python3
"""
Redis key-value setter script
This script connects to a Redis server and sets a key-value pair.
"""

import redis
import sys

def set_redis_key_value():
    try:
        # Connect to Redis server (default host is localhost, port 6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Test the connection
        r.ping()
        print("Connected to Redis server successfully!")
        
        # Set a key-value pair
        key = "test_key"
        value = "test_value"
        
        result = r.set(key, value)
        
        if result:
            print(f"Successfully set key '{key}' with value '{value}'")
        else:
            print(f"Failed to set key '{key}'")
            
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for key '{key}': {retrieved_value}")
        
    except redis.ConnectionError:
        print("Error: Could not connect to Redis server. Please make sure Redis is running.")
        sys.exit(1)
    except Exception as e:
        print(f"An error occurred: {e}")
        sys.exit(1)

if __name__ == "__main__":
    set_redis_key_value()