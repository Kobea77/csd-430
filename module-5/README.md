# CSD-430 Module 5 — MySQL Database Project, Part 2

**Author:** Kobe Alexander  
**Date:** November 22, 2026  
**Purpose:** Retrieve a selected MySQL library record through JavaBeans and display it in a JSP HTML table.  
**AI attribution:** Developed with assistance from OpenAI ChatGPT (GPT-6, 2026); review the project and cite per course policy.

## Exact instructor database names
- Database: `CSD430`
- Table: `kobelibrarydata`
- Database user: `student1`
- Database password: `pass` (course's local development credential)
- Primary key: `book_id`
- Columns: `book_id`, `book_title`, `author_name`, `genre`, `publication_year`, `shelf_location`, `is_available`
- Initial data: 10 records (Brandon Sanderson library examples)

## MySQL setup (Workbench, administrator connection)
1. Run `sql/kobecreateTable.sql` to create the schema and table. If already created in Part 5.2, skip this.
2. Run `sql/kobepopulateTable.sql` **only on an empty table**; it inserts the ten sample books. Skip this if you already have data.
3. Run `sql/kobegrantAccess.sql` as your MySQL administrator, **not through JSP or the JavaBean**. It grants SELECT access to both `student1`@`localhost` and `student1`@`127.0.0.1` for the current assignment. If the account already exists with a different password, `CREATE USER IF NOT EXISTS` won't reset it; use your administrator account to correct it if needed.
4. Confirm that MySQL listens on TCP port 3306 on the same computer running Tomcat. JDBC uses `127.0.0.1:3306`.
5. Verify credentials with `mysql -h 127.0.0.1 -u student1 -p CSD430` and a `SELECT * FROM kobelibrarydata;` query (if the mysql CLI is installed).

### Credential configuration
The bean reads optional environment variable `CSD430_DB_PASSWORD` and otherwise uses the classroom password `pass`. Do not use this password or database-user design in a publicly reachable production application. Never place database permissions or DDL statements inside a bean.

## IntelliJ Ultimate / Java 21 / Tomcat 10.1
1. Copy this updated project to `G:\github\csd-430\module-5` (preserve the original SQL scripts).
2. Open `module-5/pom.xml` as a Maven project, then run **clean** and **package**.
3. Configure a local Tomcat 10.1 server with the `csd430-module5:war exploded` artifact.
4. In **Deployment**, set application context `/module-5` and check the URL on the Server tab.
5. Open `http://localhost:8080/module-5/` for the updated index, then click **Open book ID selector**.
6. Choose a book ID and submit. You should be taken to `displayBook.jsp?bookId=1` with one row and seven table headers.

## Structure
- `index.jsp` — links to delivered read functionality and future CRUD pages
- `selectBook.jsp` — populates the key dropdown from the JavaBean
- `displayBook.jsp` — uses the bean to retrieve and display a selected record
- `LibraryBookBean.java` — serializable JavaBean with seven database fields
- `LibraryDatabaseBean.java` — JDBC-backed bean for listing primary keys and looking up the selected record
- `HtmlEscape.java` — escapes database text for safe HTML display
- `css/styles.css` — external stylesheet for forms and tables
- `sql/kobecreateTable.sql`, `sql/kobepopulateTable.sql`, `sql/kobedropTable.sql` — original Part 5.2 scripts
- `sql/kobegrantAccess.sql` — new read permission script

## Required assignment screenshots
1. `SHOW GRANTS` output proving student1 SELECT permission.
2. The database table with at least 10 records in MySQL Workbench.
3. The `selectBook.jsp` dropdown showing IDs populated from database.
4. The `displayBook.jsp` page showing one record and **thead** headers for all seven columns.
5. IntelliJ source showing JavaBean, serializable data class, and JSP scriptlets, plus successful Tomcat deployment if desired.

## Notes
- This assignment is **read-only**. Insert, update, and delete are placeholders in `index.jsp` until subsequent modules are built.
- SQL scripts require permissions appropriate to their operation. `kobedropTable.sql` deletes table and data; **do not execute it** for normal testing.
- This project has not been executed against your local MySQL or Tomcat; confirm that both servers are operational and take real screenshots of running application.
