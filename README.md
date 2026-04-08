# 🗄️ Exam Registration Database — SQL Project

A fully designed and implemented **PostgreSQL relational database** for managing student exam registrations, built as a freelance project. Includes schema design, ERD, data population, 9 transaction types (A–I) with full query outputs, and screenshot evidence.

---

## 📌 What This Project Does

Designs and implements a **4-table relational database** for an exam registration system that:

- Stores students, exams, registrations (entries), and cancellation records
- Enforces **business rules via SQL constraints** (exam must be in November, time within 09:00–18:00, unique registration per student per exam)
- Handles **soft deletes** via a `cancel` audit table
- Implements **9 transaction types** covering all CRUD operations + reporting queries
- Grades students as `Distinction / Pass / Fail / Not taken` using `CASE` logic

---

## 📁 Project Structure

```
SQL_Project/
│
├── part1_definition.sql                      # Schema — CREATE TABLE with all constraints
├── part2_transactions_own_data.sql           # Transactions A–I on custom dataset
├── Transactions_A-to-I_(on_new_data).sql     # Transactions A–I on reassessment dataset
├── sample_test_data.sql                      # Sample INSERT data (5 students, 5 exams)
├── reassess_data.sql                         # Reassessment INSERT data (clean slate)
├── verifying_transactions(optional_queries).sql  # Optional verification queries
├── CgTableDef (1).txt                        # Original table definition spec
├── ERD1.png                                  # Entity Relationship Diagram
├── Project-Documentation(Own_data).docx     # Full documentation with results
├── Complete_Assessment_documentation.doc    # Complete assessment writeup
└── Screenshots Sql Queries/                 # Query output screenshots (A1–I)
    ├── A1.PNG, A2.PNG
    ├── B1.PNG, B2.PNG
    ├── C1.PNG, C2.PNG
    ├── D1.PNG, D2.PNG, D3.PNG
    ├── E1.PNG, E2.PNG, E3.PNG
    ├── F1.PNG, F2.PNG, F3.PNG, F4.PNG
    ├── G.PNG
    ├── Hq.PNG, Hr.PNG
    └── I.PNG
```

---

## 🏗️ Database Schema

**4 tables with full constraints and foreign keys:**

```
student ──────────────────────┐
  sno (PK)                    │
  sname                       │
  semail (UNIQUE)             │
                              ▼
exam ──────────► entry ◄──────┘
  excode (PK)     eno (PK)
  extitle (UNIQUE) excode (FK)
  exlocation      sno (FK)
  exdate ✓ Nov    egrade (0–100)
  extime ✓ 09–18       │
                        ▼
                    cancel
                      eno (PK, FK→entry)
                      excode
                      sno
                      cdate (auto timestamp)
                      cuser
```

**Key constraints enforced:**
- Exam date must be in **November** (`CHECK EXTRACT(MONTH) = 11`)
- Exam time between **09:00 and 18:00**
- A student can only register **once per exam** (`UNIQUE excode, sno`)
- Grades must be between **0 and 100**
- Cancellations are **soft-deleted** — logged in `cancel` before removal

---

## 🔄 Transactions Implemented (A–I)

| Transaction | Operation | Description |
|---|---|---|
| **A** | INSERT | Add a new student |
| **B** | INSERT | Add a new exam |
| **C** | DELETE | Remove a student & log their entries in `cancel` |
| **D** | DELETE | Delete an exam only if no active entries exist |
| **E** | INSERT | Register a student for an exam (with conflict check) |
| **F** | UPDATE | Set/update a student's grade for an entry |
| **G** | SELECT | Show full exam timetable for a specific student |
| **H** | SELECT | Show all results with Distinction/Pass/Fail/Not taken |
| **I** | SELECT | Show results for a specific exam only |

---

## 📊 Sample Data

**Students:** Sana Malik, Ali Khan, Sara Javed, Bilal Arif, Hira Yousaf

**Exams:**

| Code | Title | Location | Date | Time |
|---|---|---|---|---|
| DB01 | Database Systems | Lahore Center | 2024-11-10 | 10:00 |
| AI02 | Artificial Intelligence | Karachi Hall | 2024-11-11 | 14:00 |
| SE03 | Software Engineering | Islamabad Hub | 2024-11-12 | 11:00 |
| WD04 | Web Development | Lahore Center | 2024-11-13 | 09:00 |
| ML05 | Machine Learning | Karachi Hall | 2024-11-14 | 16:00 |

**Sample results (Transaction H output):**

| Exam | Student | Result |
|---|---|---|
| AI02 | Hira Yousaf | Distinction |
| DB01 | Sana Malik | Distinction |
| SE03 | Ali Khan | Pass |
| WD04 | Sara Javed | Fail |
| AI02 | Sana Malik | Not taken |

---

## 🚀 How to Run

**Prerequisites:** PostgreSQL 12+ and pgAdmin or psql CLI

```bash
# Step 1 — Create the schema
psql -U postgres -d your_db -f part1_definition.sql

# Step 2 — Load sample data
psql -U postgres -d your_db -f sample_test_data.sql

# Step 3 — Run transactions
psql -U postgres -d your_db -f part2_transactions_own_data.sql

# Optional — Use reassessment data instead
psql -U postgres -d your_db -f reassess_data.sql
psql -U postgres -d your_db -f Transactions_A-to-I_\(on_new_data\).sql
```

Or open any `.sql` file directly in **pgAdmin Query Tool** and run it.

---

## 🔧 Technologies Used

- **PostgreSQL** — relational database
- **pgAdmin 4** — query execution and screenshots
- **SQL** — DDL (CREATE, DROP), DML (INSERT, UPDATE, DELETE), DQL (SELECT, JOIN, CASE)
