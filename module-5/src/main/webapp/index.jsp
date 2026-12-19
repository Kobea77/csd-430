<%--
    Author: Kobe Alexander
    Date: December 13, 2026
    Course: CSD-430
    Assignment: Library Database Project, Part 4 - Delete Record
    Purpose: Link the completed library database Create, Read, Update, and Delete deliverables.
    AI Attribution: Developed with assistance from OpenAI ChatGPT (GPT-6, 2026).
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Describe the fixed database and table names expected by the instructor.
    String databaseName = "CSD430";
    String tableName = "kobelibrarydata";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>CSD-430 | Library Database Project</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Database Project</p>
        <h1>Library Database Project</h1>
        <p>Manage MySQL library records through a JavaBean with JSP Scriptlets.</p>
    </header>
    <section class="card">
        <h2>Database overview</h2>
        <dl>
            <div><dt>Database</dt><dd><%= databaseName %></dd></div>
            <div><dt>Table</dt><dd><%= tableName %></dd></div>
            <div><dt>Fields per record</dt><dd>7</dd></div>
            <div><dt>Initial sample records</dt><dd>10</dd></div>
        </dl>
    </section>
    <section class="card">
        <h2>Module deliverables and CRUD navigation</h2>
        <ul class="module-list">
            <li><strong>Module 5.2 — Create/populate database</strong><span>See sql/kobecreateTable.sql and sql/kobepopulateTable.sql (project files).</span></li>
            <li><strong>Module 5, Part 2 — Read a record</strong><a href="<%= request.getContextPath() %>/selectBook.jsp">Open book ID selector</a></li>
            <li><strong>Project Part 2 — Create record</strong><a href="<%= request.getContextPath() %>/addBook.jsp">Add a library book</a></li>
            <li><strong>Project Part 2 — View all records</strong><a href="<%= request.getContextPath() %>/saveBook.jsp">View library table</a></li>
            <li><strong>Project Part 3 — Update record</strong><a href="<%= request.getContextPath() %>/selectBookToUpdate.jsp">Choose a book to update</a></li>
            <li><strong>Project Part 4 — Delete record</strong><a href="<%= request.getContextPath() %>/listBooksForDeletion.jsp">View all records and delete a book</a></li>
        </ul>
        <p class="small-note">Run the supplied SQL scripts using a MySQL administrator outside of the JavaBean.</p>
    </section>
</main>
</body>
</html>
