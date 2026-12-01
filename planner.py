import math
from datetime import datetime, timedelta
from flask import Blueprint, render_template, request, session
from database import query_db

planner_bp = Blueprint('planner', __name__)


def haversine_km(lat1, lon1, lat2, lon2):
    """حساب المسافة الحقيقية بالكيلومتر بين نقطتين"""
    if None in (lat1, lon1, lat2, lon2):
        return 10.0
    R = 6371.0
    phi1, phi2 = math.radians(float(lat1)), math.radians(float(lat2))
    dphi = math.radians(float(lat2) - float(lat1))
    dlambda = math.radians(float(lon2) - float(lon1))
    a = math.sin(dphi / 2) ** 2 + math.cos(phi1) * math.cos(phi2) * math.sin(dlambda / 2) ** 2
    return R * (2 * math.atan2(math.sqrt(a), math.sqrt(1 - a)))


def estimate_travel_minutes(dist_km, mode):
    """تقدير وقت الطريق بالدقائق حسب وسيلة التنقل (مع معامل زحام واقعي 1.3)"""
    speeds = {'driving': 40.0, 'transit': 25.0, 'walking': 5.0}
    speed = speeds.get(mode, 35.0)
    road_dist = dist_km * 1.3
    return max(10, int(round((road_dist / speed) * 60)))


@planner_bp.route('/planner', methods=['GET', 'POST'])
def smart_planner():
    governorates = query_db("SELECT * FROM governorates")
    trip_plan = None
    remaining_minutes = 0
    total_used_minutes = 0
    warning_msg = None

    if request.method == 'POST':
        gov_id = int(request.form.get('governorate_id'))
        available_minutes = int(request.form.get('available_minutes', 360))
        transport_mode = request.form.get('transport_mode', 'driving')
        trip_style = request.form.get('trip_style', 'balanced')
        start_time_str = request.form.get('start_time', '09:00')

        places = query_db("""
            SELECT * FROM tourist_places 
            WHERE governorate_id = %s AND is_active = 1
        """, (gov_id,))

        if not places:
            warning_msg = "لا توجد أماكن مسجلة لهذه المحافظة حالياً."
        else:
            # ترتيب الأماكن حسب نمط الرحلة المطلوب
            if trip_style == 'quick':
                places.sort(key=lambda x: x['estimated_visit_minutes'])
            elif trip_style == 'relaxed':
                places.sort(key=lambda x: x['estimated_visit_minutes'], reverse=True)

            selected_stops = []
            unvisited = places.copy()
            current_time = datetime.strptime(start_time_str, "%H:%M")
            day_name = datetime.now().strftime('%A')

            # اختيار أول مكان يناسب الوقت
            current_place = None
            for p in unvisited:
                if p['estimated_visit_minutes'] <= available_minutes:
                    current_place = p
                    break

            if current_place:
                unvisited.remove(current_place)
                arrival = current_time
                departure = arrival + timedelta(minutes=current_place['estimated_visit_minutes'])
                selected_stops.append({
                    'place': current_place,
                    'order': 1,
                    'travel_mins': 0,
                    'arrival': arrival.strftime("%I:%M %p"),
                    'departure': departure.strftime("%I:%M %p")
                })
                total_used_minutes += current_place['estimated_visit_minutes']
                current_time = departure

                # خوارزمية أقرب جار (Nearest Neighbor) لباقي المحطات
                while unvisited:
                    nearest = min(unvisited, key=lambda p: haversine_km(
                        current_place['latitude'], current_place['longitude'],
                        p['latitude'], p['longitude']
                    ))
                    dist = haversine_km(current_place['latitude'], current_place['longitude'],
                                        nearest['latitude'], nearest['longitude'])
                    travel_mins = estimate_travel_minutes(dist, transport_mode)
                    needed_mins = travel_mins + nearest['estimated_visit_minutes']

                    if total_used_minutes + needed_mins <= available_minutes:
                        # التحقق من ساعات العمل
                        hours_info = query_db("""
                            SELECT * FROM opening_hours 
                            WHERE place_id = %s AND day_of_week = %s
                        """, (nearest['place_id'], day_name), one=True)

                        if hours_info and hours_info['is_closed']:
                            unvisited.remove(nearest)
                            continue

                        arrival = current_time + timedelta(minutes=travel_mins)
                        departure = arrival + timedelta(minutes=nearest['estimated_visit_minutes'])
                        selected_stops.append({
                            'place': nearest,
                            'order': len(selected_stops) + 1,
                            'travel_mins': travel_mins,
                            'arrival': arrival.strftime("%I:%M %p"),
                            'departure': departure.strftime("%I:%M %p")
                        })
                        total_used_minutes += needed_mins
                        current_time = departure
                        current_place = nearest
                    unvisited.remove(nearest)

            remaining_minutes = available_minutes - total_used_minutes
            trip_plan = selected_stops

            # حفظ الخطة في قاعدة البيانات تلقائياً
            user_id = session.get('user_id')
            trip_id = query_db("""
                INSERT INTO trip_plans (user_id, governorate_id, available_minutes, transport_mode, trip_style)
                VALUES (%s, %s, %s, %s, %s)
            """, (user_id, gov_id, available_minutes, transport_mode, trip_style), commit=True)

            for stop in selected_stops:
                query_db("""
                    INSERT INTO trip_stops (trip_id, place_id, stop_order, travel_minutes_from_previous)
                    VALUES (%s, %s, %s, %s)
                """, (trip_id, stop['place']['place_id'], stop['order'], stop['travel_mins']), commit=True)

    return render_template('planner.html', governorates=governorates, trip_plan=trip_plan,
                           total_used_minutes=total_used_minutes, remaining_minutes=remaining_minutes,
                           warning_msg=warning_msg)