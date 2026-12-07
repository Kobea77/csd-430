<%--
    Author: Kobe Alexander
    Date: December 6, 2026
    Course: CSD-430
    Assignment: Library Database Project, Part 3 - Update Record
    Purpose: Load primary keys from MySQL for selecting a library record to update.
    AI Attribution: Developed with assistance from OpenAI ChatGPT (GPT-6, 2026).
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.util.List" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%
    // Look up the keys using the existing database JavaBean, not a hardcoded list.
    List<Integer> bookIds = null;
    String errorMessage = null;
    try {
        bookIds = new LibraryDatabaseBean().getBookIds();
    } catch (SQLException exception) {
        application.log("Unable to load book IDs for update", exception);
        errorMessage = "Could not load book IDs. Verify the JDBC driver and SELECT permission.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Choose a Book to Update | CSD-430</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Library Project Part 3</p>
        <h1>Select a Library Book to Update</h1>
        <p>Select a unique book ID from the database to load its existing fields.</p>
    </header>
    <section class="card">
        <h2>Choose a record</h2>
        <p class="small-note"><strong>Field description:</strong> Book ID is the unique, non-editable primary key of the library table.</p>
        <% if (errorMessage != null) { %>
            <p class="alert" role="alert"><%= errorMessage %></p>
        <% } else if (bookIds == null || bookIds.isEmpty()) { %>
            <p class="alert">There are no library records to update.</p>
        <% } else { %>
            <form method="get" action="<%= request.getContextPath() %>/editBook.jsp" class="book-form">
                <label for="bookId">Book ID (primary key)</label>
                <select id="bookId" name="bookId" required>
                    <% for (Integer id : bookIds) { %>
                        <option value="<%= id %>">Book ID <%= id %></option>
                    <% } %>
                </select>
                <button type="submit">Load book for editing</button>
            </form>
        <% } %>
    </section>
    <p><a href="<%= request.getContextPath() %>/index.jsp">Back to project index</a></p>
</main>
</body>
</html>
