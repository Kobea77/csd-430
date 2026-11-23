<%--
    Author: Kobe Alexander
    Date: November 22, 2026
    Course: CSD-430
    Assignment: Database Project - Module 5 Starter Index
    Purpose: Provide a central navigation page for current and future library CRUD deliverables.
    AI Attribution: Developed with assistance from OpenAI ChatGPT (GPT-6, 2026).
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Centralize the database and table names for the project overview.
    String databaseName = "CSD430";
    String tableName = "kobelibrarydata";
    int expectedRecordCount = 10;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CSD-430 | Library Database Project</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Database Project</p>
        <h1>Library Database Project</h1>
        <p>Module 5 begins the database project with a MySQL schema and sample book records.</p>
    </header>

    <section class="card" aria-labelledby="overview-title">
        <h2 id="overview-title">Database overview</h2>
        <dl>
            <div><dt>Database</dt><dd><%= databaseName %></dd></div>
            <div><dt>Table</dt><dd><%= tableName %></dd></div>
            <div><dt>Minimum records</dt><dd><%= expectedRecordCount %></dd></div>
            <div><dt>Topic</dt><dd>Library</dd></div>
        </dl>
    </section>

    <section class="card" aria-labelledby="modules-title">
        <h2 id="modules-title">Project deliverables</h2>
        <p>Update this page with working links as each future CRUD module is completed.</p>
        <ul class="module-list">
            <li><strong>Module 5 — Database setup</strong><span>SQL scripts in the project’s sql/ folder (not served through the website).</span></li>
            <li><strong>Future — Create records</strong><span>Link will be added when implemented.</span></li>
            <li><strong>Future — Read records</strong><span>Link will be added when implemented.</span></li>
            <li><strong>Future — Update records</strong><span>Link will be added when implemented.</span></li>
            <li><strong>Future — Delete records</strong><span>Link will be added when implemented.</span></li>
        </ul>
    </section>
</main>
</body>
</html>
