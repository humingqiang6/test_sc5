from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from Flask',
        'status': 'active'
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Flask API is running!'})

if __name__ == '__main__':
    # Generate a random port number between 8000 and 9999
    random_port = random.randint(8000, 9999)
    print(f"Starting Flask app on port {random_port}")
    app.run(host='0.0.0.0', port=random_port, debug=True)