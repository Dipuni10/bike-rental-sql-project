# Requirements & Step-by-step Upload Instructions

## 1) Project summary
**Bike Rental Management System (SQL)** — A simple SQL project demonstrating database design, sample data, and example queries.  
Files included:
- `bike_rental_schema.sql` — schema / table creation
- `bike_rental_data.sql` — sample insert data
- `bike_rental_queries.sql` — example queries (JOINs, aggregates)
- `README.md` — project overview and usage
- `REQUIREMENTS_AND_UPLOAD.md` — this file (requirements + upload steps)

---

## 2) System requirements (recommended)
- **OS:** Windows / macOS / Linux
- **MySQL Server:** version **8.0** or later (or compatible MySQL/MariaDB)
- **MySQL client / GUI:** MySQL Workbench, DBeaver, HeidiSQL, or the `mysql` CLI
- **Git:** version 2.x or later (for CLI method)  
- **Web browser:** for GitHub UI
- Optional:
  - **VS Code** (or any editor) to view/edit files
  - **Docker** (if you prefer running MySQL in a container)
  - **7-Zip / unzip** utility to extract ZIP files

---

## 3) How to run locally (step-by-step)

### A. Using MySQL Workbench (GUI)
1. Install and start **MySQL Server**.
2. Open **MySQL Workbench** and connect to your local server (e.g., user: `root`, password: your password).
3. From Workbench, open `bike_rental_schema.sql` (File → Open) and run the script to create the database and tables.
4. Open `bike_rental_data.sql` and run it to insert sample data.
5. Run queries from `bike_rental_queries.sql` in a new SQL tab to see results.

### B. Using the command line (mysql CLI)
1. Open terminal / command prompt.
2. Run:
   ```bash
   mysql -u root -p < bike_rental_schema.sql
   mysql -u root -p < bike_rental_data.sql
   ```
   Enter the root password when prompted.
3. Then use `mysql -u root -p` to open interactive client and run queries manually or source `bike_rental_queries.sql`.

### C. Using Docker (optional)
1. Run MySQL container:
   ```bash
   docker run --name mysql-local -e MYSQL_ROOT_PASSWORD=rootpw -d -p 3306:3306 mysql:8.0
   ```
2. Copy files into the container or run mysql client from host to execute the `.sql` files like in the CLI step

