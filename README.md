# 🧪 User Service DB Test Setup (Flyway + Docker + CI/CD Ready)

This project demonstrates how to set up a **repeatable test database environment** using:

* 🐘 PostgreSQL (Docker)
* 🔁 Flyway for database migrations
* 🐳 Docker Compose for orchestration
* 🧪 Simple test validation using SQL

It mirrors how real-world CI/CD pipelines prepare test data before running automated tests.

---

## 📦 Tech Stack

* **Database:** PostgreSQL 15
* **Migrations:** Flyway
* **Containerization:** Docker + Docker Compose
* **CI/CD (optional):** GitHub Actions

---

## 📁 Project Structure

```
project/
│
├── docker-compose.yml
├── sql/
│   ├── V1__create_users.sql
│   └── V2__insert_data.sql
│
├── test.sh / test.ps1
└── README.md
```

---

## 🚀 How It Works

1. **PostgreSQL container starts**
2. **Flyway runs migrations**

    * Creates schema
    * Inserts test data
3. **Tests query the database**
4. Environment can be reset and reused

---

## ▶️ Running Locally

### 1. Start DB + Run Migrations

```bash
docker-compose up --abort-on-container-exit flyway
```

---

### 2. Run Test Query

#### Linux / WSL / Git Bash:

```bash
./test.sh
```

#### Windows PowerShell:

```powershell
.\test.ps1
```

---

### ✅ Expected Output

```
 id | name
----+-------
 1  | Tom
 2  | Jerry
```

---

## 🔄 Reset Database (Clean Run)

To ensure a fresh database each run:

```bash
docker-compose down -v
docker-compose up --abort-on-container-exit flyway
```

---

## 🧠 Key Concepts Demonstrated

* Containerized databases for testing
* Schema versioning with Flyway
* Deterministic test data setup
* Service-to-service networking in Docker
* CI/CD-ready test environments

---

## ⚠️ Common Pitfalls

### 1. Flyway Migrations Not Running

Ensure filenames follow:

```
V1__description.sql
```

✔ Must include **double underscore (`__`)**

---

### 2. Database Connection Issues

Correct JDBC format:

```
jdbc:postgresql://db:5432/testdb
```

---

### 3. Docker Permissions (WSL/Linux)

If you see permission errors:

```bash
sudo docker-compose up
```

Or add user to docker group:

```bash
sudo usermod -aG docker $USER
```

---

## 🔗 CI/CD Integration (GitHub Actions)

This setup can be integrated into GitHub Actions to:

* Start PostgreSQL
* Run Flyway migrations
* Execute automated tests

Example step:

```yaml
- name: Run Flyway migrations
  run: |
    flyway \
      -url=jdbc:postgresql://localhost:5432/testdb \
      -user=postgres \
      -password=pass \
      -locations=filesystem:./sql \
      migrate
```

---

## 🌐 Frontend Testing Use Case

In a real application:

```
Frontend → Backend API → Database (prepared by Flyway)
```

This ensures:

* UI tests run against **real, predictable data**
* No flaky tests due to inconsistent DB state

Works well with:

* Playwright
* Cypress

---

## 🚀 Future Improvements

* Add backend service (Spring Boot / Node.js)
* Add E2E tests (Playwright/Cypress)
* Add full Docker Compose test stack
* Add GitHub Actions pipeline

---

## 📌 Summary

This project demonstrates a **production-style testing pattern**:

✔ Database is created on demand
✔ Schema is version-controlled
✔ Test data is reproducible
✔ Tests run against real infrastructure

---

## 👨‍💻 Author

Tiyani Baloyi
---
