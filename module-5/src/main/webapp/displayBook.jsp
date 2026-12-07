<%--
    Author: Kobe Alexander
    Date: November 22, 2026
    Course: CSD-430
    Assignment: Module 5, Part 2 - JavaBean MySQL Record Lookup
    Purpose: Display all columns of one selected library book in a formatted HTML table.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%@ page import="edu.bellevue.csd430.library.LibraryBookBean" %>
<%@ page import="edu.bellevue.csd430.library.HtmlEscape" %>
<%
    // Validate the submitted primary key before querying through the JavaBean.
    String submittedBookId = request.getParameter("bookId");
    LibraryBookBean selectedBook = null;
    boolean invalidSelection = false;
    boolean databaseUnavailable = false;
    int requestedBookId = -1;

    try {
        requestedBookId = Integer.parseInt(submittedBookId);
        if (requestedBookId <= 0) {
            invalidSelection = true;
        }
    } catch (NumberFormatException exception) {
        invalidSelection = true;
    }

    if (!invalidSelection) {
        try {
            LibraryDatabaseBean databaseBean = new LibraryDatabaseBean();
            selectedBook = databaseBean.getBookById(requestedBookId);
        } catch (SQLException exception) {
            application.log("Unable to retrieve library book", exception);
            databaseUnavailable = true;
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Selected Library Record | CSD-430</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Module 5, Part 2</p>
        <h1>Selected Library Record</h1>
        <p>The table below shows the complete record for one primary key selected from the MySQL database.</p>
    </header>

    <section class="card">
        <h2>Book details</h2>
        <p><strong>Table description:</strong> Each column represents one of the seven fields in the <code>kobelibrarydata</code> table.</p>
        <% if (invalidSelection) { %>
            <p class="alert" role="alert">Please return to the selection form and choose a valid book ID.</p>
        <% } else if (databaseUnavailable) { %>
            <p class="alert" role="alert">The record could not be loaded. Verify MySQL is running and the database user has SELECT privileges.</p>
        <% } else if (selectedBook == null) { %>
            <p class="alert">No book exists for the selected ID.</p>
        <% } else { %>
            <p class="small-note"><strong>Record description:</strong> Book ID <%= selectedBook.getBookId() %> corresponds to <%= HtmlEscape.escape(selectedBook.getBookTitle()) %>.</p>
            <div class="table-scroll">
                <table>
                    <thead>
                        <tr>
                            <th scope="col">Book ID</th>
                            <th scope="col">Book Title</th>
                            <th scope="col">Author</th>
                            <th scope="col">Genre</th>
                            <th scope="col">Publication Year</th>
                            <th scope="col">Shelf Location</th>
                            <th scope="col">Available</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><%= selectedBook.getBookId() %></td>
                            <td><%= HtmlEscape.escape(selectedBook.getBookTitle()) %></td>
                            <td><%= HtmlEscape.escape(selectedBook.getAuthorName()) %></td>
                            <td><%= HtmlEscape.escape(selectedBook.getGenre()) %></td>
                            <td><%= selectedBook.getPublicationYear() %></td>
                            <td><%= HtmlEscape.escape(selectedBook.getShelfLocation()) %></td>
                            <td><%= selectedBook.isAvailable() ? "Yes" : "No" %></td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <p class="small-note"><strong>Field descriptions:</strong> Book ID = primary key; Title = book name; Author = writer; Genre = category; Publication Year = release year; Shelf Location = library storage label; Available = whether the sample library currently holds an available copy.</p>
        <% } %>
    </section>
    <p><a href="<%= request.getContextPath() %>/selectBook.jsp">Choose another book</a> · <a href="<%= request.getContextPath() %>/index.jsp">Project index</a></p>
</main>
</body>
</html>
