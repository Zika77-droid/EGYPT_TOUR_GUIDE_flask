from flask import Flask, session, redirect, url_for, request
from database import init_admin_and_schema
from routes.auth import auth_bp
from routes.governorates import gov_bp
from routes.places import places_bp
from routes.planner import planner_bp
from routes.admin import admin_bp

app = Flask(__name__)
app.secret_key = "egypt_tour_guide_secret_key_2026"

# تحديث قاعدة البيانات وإنشاء حساب الأدمن الافتراضي تلقائياً عند التشغيل
with app.app_context():
    init_admin_and_schema()

# قفل الموقع بالكامل: يمنع أي زائر من دخول أي صفحة قبل تسجيل الدخول
@app.before_request
def require_login():
    allowed_endpoints = {'auth.login', 'static'}
    if request.endpoint not in allowed_endpoints and not session.get('user_id'):
        return redirect(url_for('auth.login'))

app.register_blueprint(auth_bp)
app.register_blueprint(gov_bp)
app.register_blueprint(places_bp)
app.register_blueprint(planner_bp)
app.register_blueprint(admin_bp)

if __name__ == '__main__':
    app.run(debug=True)