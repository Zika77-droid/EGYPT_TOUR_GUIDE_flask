from flask import Blueprint, render_template, abort
from database import query_db

gov_bp = Blueprint('governorates', __name__)

@gov_bp.route('/')
def index():
    governorates = query_db("SELECT * FROM governorates")
    featured_places = query_db("""
        SELECT p.*, g.name_ar AS gov_name_ar, g.name_en AS gov_name_en 
        FROM tourist_places p
        JOIN governorates g ON p.governorate_id = g.governorate_id
        WHERE p.is_active = 1 LIMIT 6
    """)
    return render_template('index.html', governorates=governorates, places=featured_places)

@gov_bp.route('/governorates')
def list_governorates():
    governorates = query_db("SELECT * FROM governorates")
    return render_template('governorates.html', governorates=governorates)

@gov_bp.route('/governorates/<int:gov_id>/places')
def governorate_places(gov_id):
    governorate = query_db("SELECT * FROM governorates WHERE governorate_id = %s", (gov_id,), one=True)
    if not governorate:
        abort(404)
    places = query_db("""
        SELECT * FROM tourist_places 
        WHERE governorate_id = %s AND is_active = 1
    """, (gov_id,))
    return render_template('places.html', governorate=governorate, places=places)