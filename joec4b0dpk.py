import redis

# Connect to Redis (assuming default localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    
    # Set a key-value pair in Redis
    key = "example_key"
    value = "example_value"
    r.set(key, value)
    
    # Verify the key was set
    retrieved_value = r.get(key)
    print(f"Key '{key}' was set to '{retrieved_value}' in Redis")
    
except redis.ConnectionError:
    print("Could not connect to Redis. Make sure Redis server is running.")
except Exception as e:
    print(f"An error occurred: {e}")