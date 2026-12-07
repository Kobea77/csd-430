<%--
    Author: Kobe Alexander
    Date: November 22, 2026
    Course: CSD-430
    Assignment: Module 5, Part 2 - JavaBean MySQL Record Lookup
    Purpose: Display a dropdown of primary keys retrieved from the CSD430 database.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%
    // Read primary keys using the database JavaBean (not a hard-coded array).
    LibraryDatabaseBean databaseBean = new LibraryDatabaseBean();
    List<Integer> bookIds = null;
    boolean databaseUnavailable = false;
    try {
        bookIds = databaseBean.getBookIds();
    } catch (SQLException exception) {
        application.log("Unable to load library IDs", exception);
        databaseUnavailable = true;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Library Record Lookup | CSD-430</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Module 5, Part 2</p>
        <h1>Find a Library Book</h1>
        <p>Choose one unique book ID from the MySQL database to view its complete record.</p>
    </header>

    <section class="card">
        <h2>Book record selection</h2>
        <p><strong>Field description:</strong> Book ID is the primary key and identifies one unique row in <code>CSD430.kobelibrarydata</code>.</p>
        <% if (databaseUnavailable) { %>
            <p class="alert" role="alert">The database could not be reached. Check that MySQL is running, the table exists, and the student1 account has SELECT permission.</p>
        <% } else if (bookIds.isEmpty()) { %>
            <p class="alert">No records were found. Run the population SQL script first.</p>
        <% } else { %>
            <form method="get" action="<%= request.getContextPath() %>/displayBook.jsp">
                <label for="bookId">Select a book ID</label>
                <select id="bookId" name="bookId" required>
                    <% for (Integer bookId : bookIds) { %>
                        <option value="<%= bookId %>">Book ID <%= bookId %></option>
                    <% } %>
                </select>
                <button type="submit">Display selected record</button>
            </form>
            <p class="small-note"><strong>Record description:</strong> Each selection returns one library book, including its title, author, genre, publication year, shelf location, and availability.</p>
        <% } %>
    </section>
    <p><a href="<%= request.getContextPath() %>/index.jsp">Back to project index</a></p>
</main>
</body>
</html>
