# 🚲 Bike Rental Management System (SQL Project)

## 📌 Overview
This is a **SQL-based Bike Rental Management System** that manages:
- Customers
- Bikes
- Rentals
- Payments

It demonstrates **database design**, **SQL queries**, and **data analysis**.

---

## 📂 Project Files
- `bike_rental_schema.sql` → Creates tables.
- `bike_rental_data.sql` → Inserts sample data.
- `bike_rental_queries.sql` → Example SQL queries.
- `README.md` → Project description.
- `REQUIREMENTS_AND_UPLOAD.md` → Requirements and upload instructions.

---

## 🛠 How to Run
1. Open MySQL Workbench.
2. Create and select a new database.
3. Run `bike_rental_schema.sql` to create tables.
4. Run `bike_rental_data.sql` to insert data.
5. Run queries from `bike_rental_queries.sql`.

---

## 🎯 Features
- Track customers and rentals.
- Check available bikes.
- Calculate revenue.
- View rental history.

---

## 📸 Example Query Output
**Query:** Total Revenue
```sql
SELECT SUM(amount) AS total_revenue FROM Payments;
```
**Output:**
```
total_revenue
760.00
```

---

## 📜 License
Free to use for learning purposes.
