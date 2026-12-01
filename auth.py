import re
import random
from flask import Blueprint, render_template, request, redirect, url_for, session, flash
from werkzeug.security import generate_password_hash, check_password_hash
from database import get_db_connection

auth_bp = Blueprint('auth', __name__)


@auth_bp.route('/login', methods=['GET', 'POST'])
def login():
    if session.get('user_id'):
        if session.get('role') == 'admin':
            return redirect(url_for('admin.dashboard'))
        return redirect(url_for('governorates.index'))

    if request.method == 'POST':
        action = request.form.get('action')
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)

        # 1. تسجيل الدخول بالإيميل والباسورد
        if action == 'login_email':
            email = request.form.get('email', '').strip()
            password = request.form.get('password', '')
            cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
            user = cursor.fetchone()
            cursor.close()
            conn.close()

            if user and user['password_hash'] and check_password_hash(user['password_hash'], password):
                session['user_id'] = user['user_id']
                session['user_name'] = user['full_name']
                session['role'] = user.get('role', 'customer')
                flash(f"أهلاً بك يا {user['full_name']}!", "success")
                if session['role'] == 'admin':
                    return redirect(url_for('admin.dashboard'))
                return redirect(url_for('governorates.index'))
            else:
                flash("البريد الإلكتروني أو كلمة المرور غير صحيحة.", "danger")

        # 2. إنشاء حساب جديد
        elif action == 'register':
            full_name = request.form.get('full_name', '').strip()
            email = request.form.get('email', '').strip()
            phone = request.form.get('phone', '').strip()
            password = request.form.get('password', '')

            cursor.execute("SELECT user_id FROM users WHERE email = %s OR (phone = %s AND phone != '')", (email, phone))
            if cursor.fetchone():
                flash("هذا البريد الإلكتروني أو رقم الموبايل مسجل بالفعل!", "warning")
            else:
                hashed_pw = generate_password_hash(password)
                cursor.execute(
                    "INSERT INTO users (full_name, email, phone, password_hash, role) VALUES (%s, %s, %s, %s, 'customer')",
                    (full_name, email, phone if phone else None, hashed_pw)
                )
                conn.commit()
                new_id = cursor.lastrowid
                session['user_id'] = new_id
                session['user_name'] = full_name
                session['role'] = 'customer'
                cursor.close()
                conn.close()
                flash("تم إنشاء حسابك وحفظه في قاعدة البيانات بنجاح!", "success")
                return redirect(url_for('governorates.index'))

            cursor.close()
            conn.close()

        # 3. التحقق من الرقم المصري والتأكد من وجوده في قاعدة البيانات
        elif action == 'send_otp':
            phone = request.form.get('phone', '').strip()
            if not re.match(r'^01[0125][0-9]{8}$', phone):
                cursor.close()
                conn.close()
                flash("رقم الموبايل غير صحيح! يجب أن يتكون من 11 رقماً ويبدأ بـ (010 / 011 / 012 / 015).", "danger")
            else:
                cursor.execute("SELECT user_id FROM users WHERE phone = %s", (phone,))
                existing_user = cursor.fetchone()
                cursor.close()
                conn.close()
                if not existing_user:
                    flash("هذا الرقم غير مسجل في قاعدة البيانات! يرجى إنشاء حساب جديد أولاً.", "warning")
                else:
                    otp_code = str(random.randint(1000, 9999))
                    session['pending_phone'] = phone
                    session['pending_otp'] = otp_code
                    flash(f"📩 رسالة SMS واردة على رقم ({phone}): رمز الدخول الخاص بك هو [ {otp_code} ]", "info")
                    return render_template('login.html', otp_step=True, phone=phone)

        # 4. تأكيد رمز التحقق والدخول الفوري
        elif action == 'verify_otp':
            entered_otp = request.form.get('otp', '').strip()
            phone = session.get('pending_phone')
            real_otp = session.get('pending_otp')

            if entered_otp and entered_otp == real_otp:
                cursor.execute("SELECT * FROM users WHERE phone = %s", (phone,))
                user = cursor.fetchone()
                cursor.close()
                conn.close()

                if user:
                    session.pop('pending_otp', None)
                    session.pop('pending_phone', None)
                    session['user_id'] = user['user_id']
                    session['user_name'] = user['full_name']
                    session['role'] = user.get('role', 'customer')
                    flash("تم التحقق من رقم الموبايل بنجاح! مرحباً بك في EGYPT TOUR GUIDE.", "success")
                    if session['role'] == 'admin':
                        return redirect(url_for('admin.dashboard'))
                    return redirect(url_for('governorates.index'))
            else:
                cursor.close()
                conn.close()
                flash("رمز التحقق غير صحيح! حاول مرة أخرى.", "danger")
                return render_template('login.html', otp_step=True, phone=phone)

    return render_template('login.html', otp_step=False)


@auth_bp.route('/logout')
def logout():
    session.clear()
    flash("تم تسجيل الخروج بنجاح.", "info")
    return redirect(url_for('auth.login'))


@auth_bp.route('/favorites')
def favorites():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("""
        SELECT p.*, g.name_ar AS gov_name_ar
        FROM favorites f
        JOIN tourist_places p ON f.place_id = p.place_id
        JOIN governorates g ON p.governorate_id = g.governorate_id
        WHERE f.user_id = %s
    """, (session['user_id'],))
    fav_places = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('favorites.html', places=fav_places)


@auth_bp.route('/toggle_favorite/<int:place_id>', methods=['POST'])
def toggle_favorite(place_id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM favorites WHERE user_id = %s AND place_id = %s", (session['user_id'], place_id))
    exists = cursor.fetchone()
    if exists:
        cursor.execute("DELETE FROM favorites WHERE user_id = %s AND place_id = %s", (session['user_id'], place_id))
        flash("تمت إزالة المكان من المفضلة.", "warning")
    else:
        cursor.execute("INSERT INTO favorites (user_id, place_id) VALUES (%s, %s)", (session['user_id'], place_id))
        flash("تمت إضافة المكان إلى المفضلة!", "success")
    conn.commit()
    cursor.close()
    conn.close()
    return redirect(request.referrer or url_for('governorates.index'))