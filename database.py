import mysql.connector
from werkzeug.security import generate_password_hash
from config import Config

def get_db_connection():
    return mysql.connector.connect(
        host=Config.DB_HOST,
        user=Config.DB_USER,
        password=Config.DB_PASSWORD,
        database=Config.DB_NAME,
        charset='utf8mb4'
    )

def query_db(query, args=(), one=False, commit=False):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(query, args)
        if commit:
            conn.commit()
            return cursor.lastrowid
        rv = cursor.fetchall()
        return (rv[0] if rv else None) if one else rv
    finally:
        cursor.close()
        conn.close()
def init_admin_and_schema():
    """تحديث جدول المستخدمين تلقائياً وإضافة حساب الأدمن الافتراضي دون المساس بالبيانات"""
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute("SHOW COLUMNS FROM users LIKE 'phone'")
        if not cursor.fetchone():
            cursor.execute("ALTER TABLE users ADD COLUMN phone VARCHAR(20) UNIQUE NULL")

        cursor.execute("SHOW COLUMNS FROM users LIKE 'role'")
        if not cursor.fetchone():
            cursor.execute("ALTER TABLE users ADD COLUMN role ENUM('admin', 'customer') DEFAULT 'customer'")

        cursor.execute("ALTER TABLE users MODIFY email VARCHAR(150) NULL")
        cursor.execute("ALTER TABLE users MODIFY password_hash VARCHAR(255) NULL")

        cursor.execute("SELECT * FROM users WHERE email = 'admin@egypttour.com' OR role = 'admin'")
        if not cursor.fetchone():
            hashed_pw = generate_password_hash("admin123")
            cursor.execute("""
                INSERT INTO users (full_name, email, phone, password_hash, role)
                VALUES (%s, %s, %s, %s, 'admin')
            """, ("مدير النظام (Admin)", "admin@egypttour.com", "01000000000", hashed_pw))
        conn.commit()
    except Exception as e:
        print("Schema update notice:", e)
    finally:
        cursor.close()
        conn.close()