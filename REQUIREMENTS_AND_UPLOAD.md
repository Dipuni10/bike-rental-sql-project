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
2. Copy files into the container or run mysql client from host to execute the `.sql` files like in the CLI step.

---

## 4) How to upload the project to GitHub

You can use **Method 1 (GitHub web UI)** — easiest, or **Method 2 (Git CLI)** — full control.

### Method 1 — GitHub Web UI (no git on your machine required)
1. Go to https://github.com and **sign in** (or create an account).
2. Click **New → New repository**.
   - Repository name: `bike-rental-sql-project`
   - Description: `SQL project - Bike Rental Management System`
   - Visibility: **Public** (recommended for resume)
   - Do NOT initialize with README (we already have one) — it's okay either way.
3. After repo is created, click **Add file → Upload files**.
4. Drag & drop the files from the extracted folder (all `.sql`, `README.md`, and this `REQUIREMENTS_AND_UPLOAD.md`).
5. Commit the upload by filling "Commit changes" message, then click **Commit changes**.
6. Your repo link will be `https://github.com/YOUR_USERNAME/bike-rental-sql-project`. Copy it and add to your resume.

### Method 2 — Git CLI (recommended if comfortable with terminal)
1. Open terminal in the project folder (where the files are).
2. Configure git (if not set):
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```
3. Initialize and push:
   ```bash
   git init
   git add .
   git commit -m "Initial commit - Bike Rental SQL Project"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/bike-rental-sql-project.git
   git push -u origin main
   ```
4. If GitHub asks for credentials, either sign in via the prompt or use a Personal Access Token (PAT) in place of your password, or set up SSH keys.

---

## 5) Make the repo look professional (quick tips)
- Keep the existing `README.md` (it explains the project).
- Add a short project description on GitHub (top of the repo).
- Add an MIT license (create `LICENSE` file) if you want to allow reuse.
- Add a screenshot (create `screenshots/` folder) showing example query output or schema diagram.
- Add topics (tags) like `sql`, `database`, `data-engineering`, `mysql`.

---

## 6) Example resume entry (one line)
```
Bike Rental Management System — SQL project (MySQL): Designed schema, populated sample data, and wrote analytics queries. Repo: https://github.com/YOUR_USERNAME/bike-rental-sql-project
```

---

## 7) Troubleshooting (common issues)
- **"ERROR 1007: Can't create database; database exists"** → either `DROP DATABASE bike_rental_db;` first or change the `CREATE DATABASE` line.
- **Foreign key / order errors** → make sure `bike_rental_schema.sql` is run fully before inserting data.
- **Access denied for user** → use correct credentials or run as admin/root.
- **Git push fails** → check remote URL, branch name, and authentication (use PAT or SSH).

---

## 8) Need help?
If you want, I can:
- Add a `LICENSE` file and a sample `.gitignore`.
- Create a short README badge section (tech badges).
- Prepare the exact one-line resume text with your GitHub link and role-specific keywords.
- Walk you through the Git push step-by-step in your terminal (I'll provide the exact commands to copy/paste).

Good luck — once uploaded, share the repo link and I can suggest any improvements to make it stand out.
