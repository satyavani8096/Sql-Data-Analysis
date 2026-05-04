# 🗄️ Employee Payroll SQL Data Analysis

A structured SQL project that models and analyzes a company's HR and payroll system using relational database design, joins, aggregations, and business-driven queries.

---

## 📌 Project Overview

This project builds a complete **Employee Management Database** from scratch and answers real business questions across 5 key domains — employee insights, department analysis, qualifications, leave patterns, and payroll compensation.

---

## 🗂️ Database Schema

The database `sql_project` consists of **6 interrelated tables:**

```
JobDepartment ──< SalaryBonus
      │
      └──< Employee ──< Qualification
                │
                └──< Leaves
                │
                └──< Payroll >── SalaryBonus
                              └── Leaves
```

| Table | Description |
|---|---|
| `JobDepartment` | Job roles, departments, descriptions, salary ranges |
| `SalaryBonus` | Base salary, annual pay, and bonus per job |
| `Employee` | Employee personal details and job assignment |
| `Qualification` | Employee positions, requirements, and joining dates |
| `Leaves` | Leave records with dates and reasons |
| `Payroll` | Monthly payroll reports linking employees, jobs, salary, and leaves |

---

## ❓ Business Questions Answered

### 👤 1. Employee Insights
- How many unique employees are in the system?
- Which departments have the highest headcount?
- Who are the top 5 highest-paid employees?
- What is the total salary expenditure across the company?
- What is the average salary per department?

### 🏢 2. Job Role & Department Analysis
- How many job roles exist per department?
- Which job roles offer the highest salary?
- Which departments have the highest total salary allocation?
- What is the average salary range per department?

### 🎓 3. Qualification & Skills Analysis
- How many employees have at least one qualification listed?
- Which positions require the most qualifications?
- Which employees hold the highest number of qualifications?

### 🌿 4. Leave & Absence Patterns
- Which year had the most employees taking leaves?
- Which employees have taken the most leaves?
- What is the total number of leave days company-wide?
- What is the average leave count per department?
- How do leave days correlate with payroll amounts?

### 💰 5. Payroll & Compensation Analysis
- What is the total monthly payroll processed?
- What is the average bonus given per department?
- Which department receives the highest total bonuses?
- What is the average pay after leave deductions?

---

## 🛠️ Tools Used

| Tool | Purpose |
|---|---|
| MySQL | Database creation and querying |
| SQL Joins | Combining data across 6 tables |
| Aggregations | SUM, AVG, COUNT, MAX for business metrics |
| Subqueries | Nested logic for complex analysis |
| GROUP BY / ORDER BY | Ranking and trend identification |

---

## ⚙️ How to Run

### 1. Clone the Repository
```bash
git clone https://github.com/satyavani8096/Sql-Data-Analysis.git
cd Sql-Data-Analysis
```

### 2. Set Up the Database
Open MySQL and run:
```bash
mysql -u root -p < sql_project_code.sql
```

Or paste the SQL file contents directly into **MySQL Workbench** and execute.

### 3. Explore the Queries
All business queries are organized by section inside `sql_project_code.sql`. Run them individually or all at once.

---

## 📁 Project Structure

```
Sql-Data-Analysis/
├── sql_project_code.sql     # Full schema + all analysis queries
└── README.md                # Project documentation
```

---

## 💡 Key SQL Concepts Demonstrated

- **DDL** — `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `ON DELETE CASCADE`
- **DML** — `SELECT`, `JOIN`, `GROUP BY`, `ORDER BY`, `LIMIT`
- **Aggregate Functions** — `SUM()`, `AVG()`, `COUNT()`, `MAX()`
- **Multi-table Joins** — Up to 4 tables joined in a single query
- **Subqueries** — Nested SELECT for department-level leave analysis
- **Date Functions** — `YEAR()`, `MONTH()` for time-based payroll reporting

---

## 🔮 Future Improvements

- [ ] Add INSERT statements with sample data so queries return real results
- [ ] Add stored procedures for monthly payroll generation
- [ ] Connect to Python (pandas + sqlalchemy) for visual analysis
- [ ] Build a Power BI dashboard on top of this schema

---

## 👩‍💻 Author

**Satyavani Reguri**  
📧 satyavani8096@gmail.com  
🔗 [LinkedIn](https://linkedin.com/in/regurisatyavani) | 🐙 [GitHub](https://github.com/satyavani8096)


