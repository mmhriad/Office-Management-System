# Office Management System (OMS)

A relational database and procedural SQL project built using **Oracle SQL** and **PL/SQL**, designed and tested on [OneCompiler](https://onecompiler.com/oracle/44vuv29uc).

---

## Course & Author Information

- **Course:** Database Design Lab (`CSE384`)
- **Institution:** Southeast University — Department of Computer Science and Engineering
- **Session:** Summer 2026
- **Author:** Md. Mahmud Hossain
- **Live Workspace:** [OneCompiler — Oracle OMS](https://onecompiler.com/oracle/44vuv29uc)

---

## Overview

The **Office Management System (OMS)** models an organization's core structure and operations in a normalized Oracle relational database. It enforces referential integrity through primary and foreign keys and demonstrates a full progression from conceptual ER design to relational schema implementation, analytical SQL queries, views, and PL/SQL procedural programming.

---

## Database Schema

The database consists of **10 core relational tables** (plus a practice table `OMS_Creator` used to demonstrate `UPDATE`, `ALTER`, `RENAME`, `DELETE`, and `DROP TABLE`):

| Table | Description |
| :--- | :--- |
| `company` | Stores company ID, name, and industry type |
| `office` | Office locations linked to `company` |
| `department` | Departments linked to `company` and `office` |
| `board_member` | Board members and roles (e.g., CEO, CFO, CTO) linked to `company` |
| `employee` | Employees assigned to a `department` |
| `security` | Security staff linked to `employee` |
| `intern` | Interns supervised by an `employee` |
| `task` | Tasks with status (`complete` / `incomplete`), assigned to `employee` and `intern` |
| `employee_work` | Junction table mapping many-to-many relationships between `employee` and `task` |
| `intern_work` | Junction table mapping many-to-many relationships between `intern` and `task` |

---

## Features & Topics Covered

### Oracle SQL
- **DDL & DML:** `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `DESC`, `INSERT INTO`, `UPDATE`, `ALTER`, `RENAME`, `DELETE`, `DROP TABLE`
- **Filtering & Conditions:** `WHERE` with `AND`, `OR`, `NOT`
- **Set Operations:** `UNION`, `UNION ALL`, `INTERSECT`, `MINUS`
- **Subqueries:** `IN`, `NOT IN`, `SOME`, `ALL`, `EXISTS`, `NOT EXISTS`, `UNIQUE`
- **Pattern Matching:** `LIKE` with `%` and `_` wildcards
- **Joins:** `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL JOIN`
- **Aggregation & Grouping:** `COUNT`, `SUM`, `AVG`, `MAX`, `MIN`, `GROUP BY`, `HAVING`
- **Views:** `Employee_Task_View` for reusable employee–department–task reporting

### PL/SQL Procedural Programming
- Anonymous `BEGIN ... END;` blocks with `DBMS_OUTPUT.PUT_LINE`
- Variables, `%TYPE`, and `%ROWTYPE` anchored declarations
- Conditional logic (`IF ... ELSIF ... ELSE ... END IF`)
- Collections: Associative Array (`INDEX BY PLS_INTEGER`) and `VARRAY`
- Loops: Basic `LOOP`, `WHILE LOOP`, and `FOR LOOP`
- Stored `PROCEDURE` (`greet_employee`) and `FUNCTION` (`get_company_count`)
- Explicit `CURSOR` (`OPEN`, `FETCH`, `EXIT WHEN c1%NOTFOUND`, `CLOSE`)

---

## How to Run

1. **Online (Recommended):** Open the project directly on [OneCompiler](https://onecompiler.com/oracle/44vuv29uc) and click **Run**.
2. **Local Oracle Database / SQL*Plus / SQL Developer:**
   ```sql
   SET SERVEROUTPUT ON;
   @OMS.sql
   ```

---

## Diagrams & Resources

- **ER Diagram:** [View on Google Drive](https://drive.google.com/file/d/1DuLhuu0oc7qqx0MCJhlmMES1s7iYb-sj/view?usp=sharing)
- **Relational Schema Diagram:** [View on Google Drive](https://drive.google.com/file/d/1diCTo8LUQIS5cqkInOawPZapWQ2wxCH3/view?usp=sharing)
