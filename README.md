# 🏛️ Egypt Tourism Guide & Explorer (Full-Stack Web Application)

A dynamic web application designed to showcase Egypt's top tourist attractions, historical landmarks, and cultural destinations. Built using **Python (Flask)**, **MySQL**, and **Bootstrap**, featuring secure mobile authentication and database-driven content management.

---

## 👥 Team Members
* **Zaki Mahmoud Zaki**
* **Farida Hemida**
* **Nourhan Ahmed**
* **Mohamed Ahmed**

---

## 🌟 Key Features
- **Secure Phone Number Authentication:** Validates Egyptian mobile numbers (`010`, `011`, `012`, `015`) against the MySQL database with OTP verification.
- **Dynamic Tourist Places Directory:** Displays curated historical and recreational destinations fetched dynamically from the `tourist_places` database table.
- **Responsive Modern UI:** Clean template inheritance (`base.html`) ensuring a seamless user experience across desktop and mobile devices.
- **Modular Backend Architecture:** Separated database connection logic (`database.py`) and application routing (`app.py`) for maintainability and scalability.

---

## 🛠️ Tech Stack
- **Backend:** Python, Flask
- **Database:** MySQL (XAMPP / phpMyAdmin), `mysql-connector-python`
- **Frontend:** HTML5, CSS3, Bootstrap

---

## 🚀 Setup & Installation
1. **Database Setup:**
   - Open `http://localhost/phpmyadmin`, create the database, and import the included `.sql` file.
2. **Install Dependencies:**
   ```bash
   pip install flask mysql-connector-python
