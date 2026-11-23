# CSD-430 — MySQL Library Database Project (Initial Setup)

**Author:** Kobe Alexander  
**Date:** November 22, 2026  
**Purpose:** Create the CSD430 MySQL database and populate a library table with ten records.

## Required assignment names
- Database: `CSD430`
- MySQL username: `student1`
- MySQL password: `pass` (classroom-only; do **not** reuse for a real system)
- Table: `kobelibrarydata`
- SQL scripts: `kobecreateTable.sql`, `kobepopulateTable.sql`, `kobedropTable.sql`

## Run scripts in MySQL Workbench
1. Connect using a MySQL administrator account (such as `root`). This is needed to create the `student1` user and issue GRANT statements.
2. Open `sql/kobecreateTable.sql` and run **all statements**. Confirm that `DESCRIBE kobelibrarydata` lists seven fields and identifies `book_id` as PRI.
3. Open `sql/kobepopulateTable.sql` and run **all statements once**. The last two queries display the ten records and a count of `10`.
4. Verify login as `student1` with password `pass` on localhost and run `USE CSD430; SELECT * FROM kobelibrarydata;`.
5. **Do not run `kobedropTable.sql` before taking screenshots** — it deletes the table and records.

If `student1` already exists with a different password, `CREATE USER IF NOT EXISTS` will leave that password alone. An administrator can update it with `ALTER USER 'student1'@'localhost' IDENTIFIED BY 'pass';` if needed.

### Screenshots to submit
- Database/schema list showing `CSD430`.
- Table columns showing `book_id` as primary key and at least five fields (`DESCRIBE CSD430.kobelibrarydata;`).
- Result grid from `SELECT * FROM CSD430.kobelibrarydata ORDER BY book_id;` showing ten records.
- Result of `SELECT COUNT(*) AS total_records FROM CSD430.kobelibrarydata;` showing `10`.

## Starter JSP index
The provided `src/main/webapp/index.jsp` is a *navigation starting point*, not a database CRUD implementation. When later modules are completed, replace the future placeholders with working links to the actual CRUD JSP pages. Its `css/styles.css` is external styling. Open `pom.xml` as a Maven project in IntelliJ and deploy a Tomcat 10.1 `war exploded` artifact with application context `/module-5` if you want to preview it. MySQL itself does not need Tomcat to create/populate the table.

## Project layout
```
module-5/
  sql/
    kobecreateTable.sql
    kobepopulateTable.sql
    kobedropTable.sql
  src/main/webapp/
    index.jsp
    css/styles.css
  pom.xml
  README.md
```

## Attribution
Original assignment implementation drafted with assistance from OpenAI ChatGPT (GPT-6, 2026); review and verify before academic submission.
