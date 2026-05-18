from models.models import Provider, UserRegistration, BookingSimulation
import json
import os

DB_FILE = os.path.join(os.path.dirname(__file__), 'database.json')

MOCK_USERS = []
MOCK_BOOKINGS = []
MOCK_PROVIDERS = []

def save_db():
    with open(DB_FILE, 'w') as f:
        json.dump({
            'users': MOCK_USERS,
            'bookings': MOCK_BOOKINGS,
            'providers': [p.dict() for p in MOCK_PROVIDERS]
        }, f, indent=4)

def load_db():
    global MOCK_USERS, MOCK_BOOKINGS, MOCK_PROVIDERS
    if os.path.exists(DB_FILE):
        with open(DB_FILE, 'r') as f:
            data = json.load(f)
            MOCK_USERS = data.get('users', [])
            MOCK_BOOKINGS = data.get('bookings', [])
            MOCK_PROVIDERS = [Provider(**p) for p in data.get('providers', [])]
    else:
        # Start completely empty, no dummy data
        MOCK_PROVIDERS = []
        save_db()

# Load DB on module initialization
load_db()
