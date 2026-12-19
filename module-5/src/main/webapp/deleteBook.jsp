<%--
    Author: Kobe Alexander
    Date: December 13, 2026
    Course: CSD-430
    Assignment: Library Database Project, Part 4 - Delete Record
    Purpose: Delete a selected record on POST, then show all remaining records and keys.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.util.List" %>
<%@ page import="edu.bellevue.csd430.library.LibraryBookBean" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%@ page import="edu.bellevue.csd430.library.HtmlEscape" %>
<%
    // Always reload current records, including when the POST fails validation.
    List<LibraryBookBean> books = null;
    String errorMessage = null;
    String successMessage = null;
    LibraryDatabaseBean databaseBean = new LibraryDatabaseBean();

    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        response.setStatus(405);
        errorMessage = "Deletion requires submitting the form on the Delete Records page.";
    } else {
        try {
            // Parse only a positive integer key and delete by parameterized SQL.
            String submittedKey = request.getParameter("bookId");
            int bookId = Integer.parseInt(submittedKey == null ? "" : submittedKey);
            if (bookId < 1) {
                throw new IllegalArgumentException("Select a valid positive Book ID.");
            }
            if (databaseBean.deleteBookById(bookId)) {
                successMessage = "Book ID " + bookId + " was deleted successfully.";
            } else {
                errorMessage = "Book ID " + bookId + " was not found; it may already have been removed.";
            }
        } catch (NumberFormatException exception) {
            errorMessage = "Select a valid numeric Book ID.";
        } catch (IllegalArgumentException exception) {
            errorMessage = exception.getMessage();
        } catch (SQLException exception) {
            application.log("Unable to delete library record", exception);
            errorMessage = "The database could not delete that book. Verify student1 DELETE permission.";
        }
    }

    try {
        books = databaseBean.getAllBooks();
    } catch (SQLException exception) {
        application.log("Unable to reload remaining library records", exception);
        errorMessage = "Unable to load remaining records. Check the database connection.";
        successMessage = null;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Delete Library Records | CSD-430</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Library Project Part 4</p>
        <h1>Delete Library Records</h1>
        <p>Review the full library table and choose the unique Book ID to delete. After deletion, all remaining records and keys are shown again.</p>
    </header>
    <%@ include file="deleteBookContent.jspf" %>
    <p><a href="<%= request.getContextPath() %>/index.jsp">Back to project index</a></p>
</main>
</body>
</html>
