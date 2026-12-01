from flask import Blueprint, render_template, request, redirect, url_for, session, flash
from database import get_db_connection

admin_bp = Blueprint('admin', __name__, url_prefix='/admin')

def is_admin():
    return session.get('user_id') and session.get('role') == 'admin'

@admin_bp.route('/dashboard')
def dashboard():
    if not is_admin():
        flash("غير مصرح لك بدخول لوحة تحكم الأدمن!", "danger")
        return redirect(url_for('governorates.index'))

    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    # جلب كل المزارات من جدول tourist_places
    cursor.execute("""
        SELECT p.*, g.name_ar AS gov_name_ar
        FROM tourist_places p
        JOIN governorates g ON p.governorate_id = g.governorate_id
        ORDER BY p.place_id DESC
    """)
    places = cursor.fetchall()

    # جلب المحافظات لإضافة مزار جديد
    cursor.execute("SELECT * FROM governorates")
    governorates = cursor.fetchall()

    # جلب كل المستخدمين وعدد مفضلات كل كاستمر
    cursor.execute("""
        SELECT u.*, COUNT(f.place_id) AS fav_count
        FROM users u
        LEFT JOIN favorites f ON u.user_id = f.user_id
        GROUP BY u.user_id
        ORDER BY u.user_id DESC
    """)
    users = cursor.fetchall()

    cursor.close()
    conn.close()
    return render_template('admin.html', places=places, governorates=governorates, users=users)

@admin_bp.route('/update_place/<int:place_id>', methods=['POST'])
def update_place(place_id):
    if not is_admin():
        return redirect(url_for('governorates.index'))

    ticket_price = request.form.get('ticket_price', 0)
    visit_minutes = request.form.get('estimated_visit_minutes', 60)

    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("""
        UPDATE tourist_places
        SET ticket_price = %s, estimated_visit_minutes = %s
        WHERE place_id = %s
    """, (ticket_price, visit_minutes, place_id))
    conn.commit()
    cursor.close()
    conn.close()

    flash("تم تحديث سعر التذكرة ومدة الزيارة بنجاح!", "success")
    return redirect(url_for('admin.dashboard'))

@admin_bp.route('/add_place', methods=['POST'])
def add_place():
    if not is_admin():
        return redirect(url_for('governorates.index'))

    gov_id = request.form.get('governorate_id')
    name_ar = request.form.get('name_ar')
    name_en = request.form.get('name_en')
    category = request.form.get('category')
    description_ar = request.form.get('description_ar')
    ticket_price = request.form.get('ticket_price', 0)
    visit_minutes = request.form.get('estimated_visit_minutes', 90)
    address = request.form.get('address', 'مصر')

    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("""
        INSERT INTO tourist_places (governorate_id, name_ar, name_en, category, description_ar, description_en, ticket_price, currency, estimated_visit_minutes, address, latitude, longitude)
        VALUES (%s, %s, %s, %s, %s, %s, %s, 'EGP', %s, %s, 30.0444, 31.2357)
    """, (gov_id, name_ar, name_en, category, description_ar, name_en, ticket_price, visit_minutes, address))
    conn.commit()
    cursor.close()
    conn.close()

    flash(f"تمت إضافة المزار الجديد ({name_ar}) بنجاح!", "success")
    return redirect(url_for('admin.dashboard'))

@admin_bp.route('/delete_place/<int:place_id>', methods=['POST'])
def delete_place(place_id):
    if not is_admin():
        return redirect(url_for('governorates.index'))

    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM favorites WHERE place_id = %s", (place_id,))
    cursor.execute("DELETE FROM opening_hours WHERE place_id = %s", (place_id,))
    cursor.execute("DELETE FROM tourist_places WHERE place_id = %s", (place_id,))
    conn.commit()
    cursor.close()
    conn.close()

    flash("تم حذف المزار من قاعدة البيانات.", "warning")
    return redirect(url_for('admin.dashboard'))