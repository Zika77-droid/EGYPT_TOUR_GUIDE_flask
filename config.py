import os

class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'egypt_tour_guide_secret_2026')
    DB_HOST = os.environ.get('DB_HOST', '127.0.0.1')
    DB_USER = os.environ.get('DB_USER', 'root')
    DB_PASSWORD = os.environ.get('DB_PASSWORD', '')
    DB_NAME = os.environ.get('DB_NAME', 'egypt_tour_guide')
