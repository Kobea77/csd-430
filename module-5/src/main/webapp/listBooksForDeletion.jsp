<%--
    Author: Kobe Alexander
    Date: December 13, 2026
    Course: CSD-430
    Assignment: Library Database Project, Part 4 - Delete Record
    Purpose: Load all library records and present a deletion dropdown.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.util.List" %>
<%@ page import="edu.bellevue.csd430.library.LibraryBookBean" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%@ page import="edu.bellevue.csd430.library.HtmlEscape" %>
<%
    // Read the current table contents using the existing JavaBean.
    List<LibraryBookBean> books = null;
    String errorMessage = null;
    String successMessage = null;
    try {
        books = new LibraryDatabaseBean().getAllBooks();
    } catch (SQLException exception) {
        application.log("Unable to load library records for deletion", exception);
        errorMessage = "Unable to load library records. Check MySQL and the JDBC driver.";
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
