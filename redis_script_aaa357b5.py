import redis

# Connect to Redis (assumes Redis is running on localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    
    # Set a key-value pair
    key = 'my_key'
    value = 'my_value'
    r.set(key, value)
    
    print(f'Successfully set {key} = {value} in Redis')
    
    # Verify the value was set
    retrieved_value = r.get(key)
    print(f'Retrieved {key} = {retrieved_value} from Redis')
    
except redis.ConnectionError:
    print('Could not connect to Redis. Make sure Redis server is running.')
except Exception as e:
    print(f'An error occurred: {e}')
