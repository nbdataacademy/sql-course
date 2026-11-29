# Complete Beginner SQL Course (30 Chapters)

[![YouTube](https://img.shields.io/badge/YOUTUBE-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@nbdataacademy)
[![Website](https://img.shields.io/badge/NBDATAACADEMY.COM-0F172A?style=for-the-badge&logo=googlechrome&logoColor=white)](https://nbdataacademy.com)
[![Topmate](https://img.shields.io/badge/1:1_MENTORSHIP-059669?style=for-the-badge&logo=googlemeet&logoColor=white)](https://topmate.io/nagendrababu_lakavathu)
[![License: MIT](https://img.shields.io/badge/LICENSE-MIT-10B981?style=for-the-badge)](LICENSE)

The complete materials for the **30-Chapter Beginner to Production SQL Course (~30 Hours)** on **NB Data Academy**: the 205-row practice database (`Customers`, `Orders`, `Products`, `Employees`), every SQL script from all 30 chapters, editable Excalidraw whiteboard diagrams, study notes, and two end-to-end portfolio projects.

⭐ **If this course helps you, star the repository so other learners can find it too.**

**New here?** Start with [`00_setup/00_mydatabase_complete_ddl_dml_205_rows.sql`](./00_setup/00_mydatabase_complete_ddl_dml_205_rows.sql) to create `MyDatabase` and load all 4 linked course tables (`Customers`, `Orders`, `Products`, `Employees`) in PostgreSQL (pgAdmin) or SQL Server (SSMS).

```text
sql-course/
├── 00_setup/
│   └── 00_mydatabase_complete_ddl_dml_205_rows.sql               Complete 205-row DDL & INSERT setup script
├── 01_docs&scripts/
│   ├── 00-Video-00-SQL-Course-Tree-Overview-and-30-Chapter-Roadmap-30-Hours/
│   │   ├── excalidraw/                                           Playlist roadmap & structure diagrams
│   │   ├── chapter-00-notes.md                                   Course roadmap notes
│   │   └── chapter-00-youtube-description.txt                    Video overview & chapter timestamps
│   ├── 01-Chapter-01-What-Is-SQL-Databases-and-Career-Paths-From-Absolute-Zero/
│   │   ├── excalidraw/                                           Editable Excalidraw scene diagrams
│   │   ├── scripts/                                              Runnable .sql scripts for the lesson
│   │   ├── chapter-01-notes.md                                   Structured study notes
│   │   └── chapter-01-youtube-description.txt                    YouTube description & timestamps
│   ├── 02-Chapter-02-SQL-Environment-Setup-and-Loading-Practice-Databases/
│   │   ...
│   └── 30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio/
├── 02_manifest/
│   └── playlist-manifest.json                                    Complete 30-chapter metadata & asset index
├── LICENSE
└── README.md
```

Every chapter folder (`01` through `30`) inside [`01_docs&scripts`](./01_docs%26scripts) provides a self-contained learning bundle (`excalidraw/`, `scripts/`, `chapter-XX-notes.md`, and `chapter-XX-youtube-description.txt`) built around **`MyDatabase`**.

<details open>
<summary><b>📚 The 30 Chapters: exact folders, scripts, notes, and Excalidraw diagrams</b></summary>

| Chapter | Topic | Folder |
| :--- | :--- | :--- |
| **Setup** | Database Setup Script (`00_mydatabase_complete_ddl_dml_205_rows.sql`) | [`00_setup`](./00_setup) |
| **00** | SQL Course Tree Overview & 30-Chapter Roadmap (30 Hours) | [`00-Video-00-SQL-Course-Tree-Overview-and-30-Chapter-Roadmap-30-Hours`](./01_docs%26scripts/00-Video-00-SQL-Course-Tree-Overview-and-30-Chapter-Roadmap-30-Hours) |
| **01** | What Is SQL, Databases & Career Paths From Absolute Zero | [`01-Chapter-01-What-Is-SQL-Databases-and-Career-Paths-From-Absolute-Zero`](./01_docs%26scripts/01-Chapter-01-What-Is-SQL-Databases-and-Career-Paths-From-Absolute-Zero) |
| **02** | SQL Environment Setup & Loading Practice Databases | [`02-Chapter-02-SQL-Environment-Setup-and-Loading-Practice-Databases`](./01_docs%26scripts/02-Chapter-02-SQL-Environment-Setup-and-Loading-Practice-Databases) |
| **03** | SELECT, FROM & Aliases: Reading Your First Tables | [`03-Chapter-03-SELECT-FROM-and-Aliases-Reading-Your-First-Tables`](./01_docs%26scripts/03-Chapter-03-SELECT-FROM-and-Aliases-Reading-Your-First-Tables) |
| **04** | WHERE & ORDER BY: Filtering and Sorting Results | [`04-Chapter-04-WHERE-and-ORDER-BY-Filtering-and-Sorting-Results`](./01_docs%26scripts/04-Chapter-04-WHERE-and-ORDER-BY-Filtering-and-Sorting-Results) |
| **05** | GROUP BY, HAVING, DISTINCT & TOP / LIMIT | [`05-Chapter-05-GROUP-BY-HAVING-DISTINCT-and-TOP-LIMIT`](./01_docs%26scripts/05-Chapter-05-GROUP-BY-HAVING-DISTINCT-and-TOP-LIMIT) |
| **06** | SQL Coding Order vs. Execution Order & Practice Lab | [`06-Chapter-06-SQL-Coding-Order-vs-Execution-Order-and-Practice-Lab`](./01_docs%26scripts/06-Chapter-06-SQL-Coding-Order-vs-Execution-Order-and-Practice-Lab) |
| **07** | DDL: Data Types, CREATE TABLE & Constraints | [`07-Chapter-07-DDL-Data-Types-CREATE-TABLE-and-Constraints`](./01_docs%26scripts/07-Chapter-07-DDL-Data-Types-CREATE-TABLE-and-Constraints) |
| **08** | ALTER, DROP, TRUNCATE vs. DELETE: Evolving and Cleaning Tables | [`08-Chapter-08-ALTER-DROP-TRUNCATE-vs-DELETE-Evolving-and-Cleaning-Tables`](./01_docs%26scripts/08-Chapter-08-ALTER-DROP-TRUNCATE-vs-DELETE-Evolving-and-Cleaning-Tables) |
| **09** | DML Mastery: INSERT, UPDATE, DELETE & Safe Transactions | [`09-Chapter-09-DML-Mastery-INSERT-UPDATE-DELETE-and-Safe-Transactions`](./01_docs%26scripts/09-Chapter-09-DML-Mastery-INSERT-UPDATE-DELETE-and-Safe-Transactions) |
| **10** | Comparison & Logical Operators: AND, OR, NOT & Precedence | [`10-Chapter-10-Comparison-and-Logical-Operators-AND-OR-NOT-and-Precedence`](./01_docs%26scripts/10-Chapter-10-Comparison-and-Logical-Operators-AND-OR-NOT-and-Precedence) |
| **11** | Range, List & Pattern Filters: BETWEEN, IN, NOT IN & LIKE | [`11-Chapter-11-Range-List-and-Pattern-Filters-BETWEEN-IN-NOT-IN-and-LIKE`](./01_docs%26scripts/11-Chapter-11-Range-List-and-Pattern-Filters-BETWEEN-IN-NOT-IN-and-LIKE) |
| **12** | Keys, Relationships, INNER JOIN & LEFT JOIN | [`12-Chapter-12-Keys-Relationships-INNER-JOIN-and-LEFT-JOIN`](./01_docs%26scripts/12-Chapter-12-Keys-Relationships-INNER-JOIN-and-LEFT-JOIN) |
| **13** | RIGHT JOIN, FULL OUTER JOIN & Anti Joins | [`13-Chapter-13-RIGHT-JOIN-FULL-OUTER-JOIN-and-Anti-Joins`](./01_docs%26scripts/13-Chapter-13-RIGHT-JOIN-FULL-OUTER-JOIN-and-Anti-Joins) |
| **14** | CROSS JOIN, SELF JOIN & Multi-Table Joins (3+ Tables) | [`14-Chapter-14-CROSS-JOIN-SELF-JOIN-and-Multi-Table-Joins-3-and-Tables`](./01_docs%26scripts/14-Chapter-14-CROSS-JOIN-SELF-JOIN-and-Multi-Table-Joins-3-and-Tables) |
| **15** | SET Operators: UNION, UNION ALL, EXCEPT, INTERSECT & Join Lab | [`15-Chapter-15-SET-Operators-UNION-UNION-ALL-EXCEPT-INTERSECT-and-Join-Lab`](./01_docs%26scripts/15-Chapter-15-SET-Operators-UNION-UNION-ALL-EXCEPT-INTERSECT-and-Join-Lab) |
| **16** | String Functions: CONCAT, UPPER, LOWER, TRIM, SUBSTRING & REPLACE | [`16-Chapter-16-String-Functions-CONCAT-UPPER-LOWER-TRIM-SUBSTRING-and-REPLACE`](./01_docs%26scripts/16-Chapter-16-String-Functions-CONCAT-UPPER-LOWER-TRIM-SUBSTRING-and-REPLACE) |
| **17** | Numeric, Date/Time Functions & Safe Type Conversion | [`17-Chapter-17-Numeric-Date-Time-Functions-and-Safe-Type-Conversion`](./01_docs%26scripts/17-Chapter-17-Numeric-Date-Time-Functions-and-Safe-Type-Conversion) |
| **18** | NULL Mastery: Three-Valued Logic, IS NULL, COALESCE & NULLIF | [`18-Chapter-18-NULL-Mastery-Three-Valued-Logic-IS-NULL-COALESCE-and-NULLIF`](./01_docs%26scripts/18-Chapter-18-NULL-Mastery-Three-Valued-Logic-IS-NULL-COALESCE-and-NULLIF) |
| **19** | CASE WHEN Statements: Conditional Columns, Buckets & Flags | [`19-Chapter-19-CASE-WHEN-Statements-Conditional-Columns-Buckets-and-Flags`](./01_docs%26scripts/19-Chapter-19-CASE-WHEN-Statements-Conditional-Columns-Buckets-and-Flags) |
| **20** | Aggregate Functions: COUNT, SUM, AVG, MIN, MAX & NULL Rules | [`20-Chapter-20-Aggregate-Functions-COUNT-SUM-AVG-MIN-MAX-and-NULL-Rules`](./01_docs%26scripts/20-Chapter-20-Aggregate-Functions-COUNT-SUM-AVG-MIN-MAX-and-NULL-Rules) |
| **21** | Window Functions Core: OVER, PARTITION BY & Frame Clauses | [`21-Chapter-21-Window-Functions-Core-OVER-PARTITION-BY-and-Frame-Clauses`](./01_docs%26scripts/21-Chapter-21-Window-Functions-Core-OVER-PARTITION-BY-and-Frame-Clauses) |
| **22** | Window Aggregates & Ranking: Running Totals, ROW_NUMBER, RANK, DENSE_RANK | [`22-Chapter-22-Window-Aggregates-and-Ranking-Running-Totals-ROW-NUMBER-RANK-DENSE`](./01_docs%26scripts/22-Chapter-22-Window-Aggregates-and-Ranking-Running-Totals-ROW-NUMBER-RANK-DENSE) |
| **23** | Window Value Functions: LAG, LEAD, FIRST_VALUE, LAST_VALUE & Lab | [`23-Chapter-23-Window-Value-Functions-LAG-LEAD-FIRST-VALUE-LAST-VALUE-and-Lab`](./01_docs%26scripts/23-Chapter-23-Window-Value-Functions-LAG-LEAD-FIRST-VALUE-LAST-VALUE-and-Lab) |
| **24** | Subqueries: Scalar, Multi-Row, FROM Derived Tables & EXISTS | [`24-Chapter-24-Subqueries-Scalar-Multi-Row-FROM-Derived-Tables-and-EXISTS`](./01_docs%26scripts/24-Chapter-24-Subqueries-Scalar-Multi-Row-FROM-Derived-Tables-and-EXISTS) |
| **25** | Common Table Expressions (CTEs), Chained Pipelines & Recursive CTEs | [`25-Chapter-25-Common-Table-Expressions-CTEs-Chained-Pipelines-and-Recursive-CTEs`](./01_docs%26scripts/25-Chapter-25-Common-Table-Expressions-CTEs-Chained-Pipelines-and-Recursive-CTEs) |
| **26** | Views, CTAS, Temp Tables, Stored Procedures & Triggers | [`26-Chapter-26-Views-CTAS-Temp-Tables-Stored-Procedures-and-Triggers`](./01_docs%26scripts/26-Chapter-26-Views-CTAS-Temp-Tables-Stored-Procedures-and-Triggers) |
| **27** | Storage Pages, Indexes, Execution Plans, Partitions & SARGable Tuning | [`27-Chapter-27-Storage-Pages-Indexes-Execution-Plans-Partitions-and-SARGable-Tuning`](./01_docs%26scripts/27-Chapter-27-Storage-Pages-Indexes-Execution-Plans-Partitions-and-SARGable-Tuning) |
| **28** | AI & SQL Workflow: Prompting, Debugging, Translating & Tuning | [`28-Chapter-28-AI-and-SQL-Workflow-Prompting-Debugging-Translating-and-Tuning`](./01_docs%26scripts/28-Chapter-28-AI-and-SQL-Workflow-Prompting-Debugging-Translating-and-Tuning) |
| **29** | E2E Data Warehouse Project: Bronze, Silver & Gold Star Schema | [`29-Chapter-29-E2E-Data-Warehouse-Project-Bronze-Silver-and-Gold-Star-Schema`](./01_docs%26scripts/29-Chapter-29-E2E-Data-Warehouse-Project-Bronze-Silver-and-Gold-Star-Schema) |
| **30** | E2E Exploratory & Advanced Analytics Project & Portfolio | [`30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio`](./01_docs%26scripts/30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio) |

</details>

---

## 🎓 Learn with me

Watch free step-by-step courses on YouTube, or book structured training, mock interviews, and 1-on-1 mentorship on Topmate and my Academy.

| Course | YouTube | NB Data Academy | 1:1 Mentorship & Training |
| :--- | :--- | :--- | :--- |
| **SQL** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [SQL Training & Mock Interviews](https://topmate.io/nagendrababu_lakavathu) |
| **Snowflake** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [Snowflake Training & Mentorship](https://topmate.io/nagendrababu_lakavathu) |
| **Data Warehousing** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [Data Engineering Career Guidance](https://topmate.io/nagendrababu_lakavathu) |

## 🏗️ The SQL Projects

| Project | Chapter | Materials |
| :--- | :--- | :--- |
| **E2E Data Warehouse Project (Bronze, Silver & Gold Star Schema)** | Chapter 29 | [`chapter-29-scripts.sql`](./01_docs%26scripts/29-Chapter-29-E2E-Data-Warehouse-Project-Bronze-Silver-and-Gold-Star-Schema/scripts/chapter-29-scripts.sql) |
| **E2E Exploratory & Advanced Analytics Project & Portfolio** | Chapter 30 | [`chapter-30-scripts.sql`](./01_docs%26scripts/30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio/scripts/chapter-30-scripts.sql) |

## 🤝 Connect

[![LinkedIn](https://img.shields.io/badge/LINKEDIN-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/nagendrababu-lakavathu/)
[![Instagram](https://img.shields.io/badge/INSTAGRAM-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://instagram.com/nbdataacademy)
[![Topmate](https://img.shields.io/badge/TOPMATE-059669?style=for-the-badge&logo=googlecalendar&logoColor=white)](https://topmate.io/nagendrababu_lakavathu)
[![Website](https://img.shields.io/badge/WEBSITE-0F172A?style=for-the-badge&logo=googlechrome&logoColor=white)](https://nbdataacademy.com)

## 🛡️ License

[MIT](LICENSE). Use it, change it, share it, with attribution.

## 🌟 About me

Hi, I'm **Nagendrababu Lakavathu**. I am a Data Engineer specializing in Snowflake, SQL, dbt, and enterprise Data Warehousing. Through **NB Data Academy**, I teach data engineering and analytics visually, step by step, from zero to production.