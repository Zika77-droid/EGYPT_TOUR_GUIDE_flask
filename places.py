from flask import Blueprint, render_template, request, abort
from database import query_db

places_bp = Blueprint('places', __name__)


@places_bp.route('/places/<int:place_id>')
def place_details(place_id):
    place = query_db("""
        SELECT p.*, g.name_ar AS gov_name_ar, g.name_en AS gov_name_en
        FROM tourist_places p
        JOIN governorates g ON p.governorate_id = g.governorate_id
        WHERE p.place_id = %s AND p.is_active = 1
    """, (place_id,), one=True)
    if not place:
        abort(404)

    hours = query_db("SELECT * FROM opening_hours WHERE place_id = %s", (place_id,))
    images = query_db("SELECT * FROM place_images WHERE place_id = %s", (place_id,))

    # توليد رابط اتجاهات Google Maps مباشرة من الإحداثيات
    maps_url = None
    if place['latitude'] and place['longitude']:
        maps_url = f"https://www.google.com/maps/dir/?api=1&destination={place['latitude']},{place['longitude']}"

    return render_template('place_details.html', place=place, hours=hours, images=images, maps_url=maps_url)


@places_bp.route('/search')
def search():
    q = request.args.get('q', '').strip()
    category = request.args.get('category', '').strip()

    sql = """
        SELECT p.*, g.name_ar AS gov_name_ar, g.name_en AS gov_name_en
        FROM tourist_places p
        JOIN governorates g ON p.governorate_id = g.governorate_id
        WHERE p.is_active = 1
    """
    params = []
    if q:
        sql += " AND (p.name_ar LIKE %s OR p.name_en LIKE %s OR g.name_ar LIKE %s OR g.name_en LIKE %s)"
        like_q = f"%{q}%"
        params.extend([like_q, like_q, like_q, like_q])
    if category:
        sql += " AND p.category = %s"
        params.append(category)

    places = query_db(sql, tuple(params))
    return render_template('places.html', places=places, search_query=q, selected_category=category, governorate=None)