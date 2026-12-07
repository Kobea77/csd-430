<%--
    Author: Kobe Alexander
    Date: December 6, 2026
    Course: CSD-430
    Assignment: Library Database Project, Part 3 - Update Record
    Purpose: Display a selected book with a locked key and editable fields.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="edu.bellevue.csd430.library.LibraryBookBean" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%@ page import="edu.bellevue.csd430.library.HtmlEscape" %>
<%
    // Parse and validate the selected primary key before database access.
    LibraryBookBean selectedBook = null;
    String errorMessage = null;
    try {
        int bookId = Integer.parseInt(request.getParameter("bookId"));
        if (bookId < 1) {
            throw new NumberFormatException("Book ID must be positive.");
        }
        selectedBook = new LibraryDatabaseBean().getBookById(bookId);
        if (selectedBook == null) {
            errorMessage = "No book exists for that ID.";
        }
    } catch (NumberFormatException exception) {
        errorMessage = "Choose a valid book ID from the selection page.";
    } catch (SQLException exception) {
        application.log("Unable to load selected library book", exception);
        errorMessage = "Database lookup failed. Verify MySQL and the JDBC driver.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Edit Library Book | CSD-430</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Library Project Part 3</p>
        <h1>Edit Library Book</h1>
        <p>Update any book attribute except its unique primary key.</p>
    </header>
    <section class="card">
        <h2>Book information</h2>
        <p class="small-note"><strong>Record description:</strong> Each entry represents one book in CSD430.kobelibrarydata. Edit the six data fields; the Book ID cannot be changed.</p>
        <% if (errorMessage != null) { %>
            <p class="alert" role="alert"><%= HtmlEscape.escape(errorMessage) %></p>
        <% } else { %>
            <form method="post" action="<%= request.getContextPath() %>/updateBook.jsp" class="book-form" accept-charset="UTF-8">
                <label>Book ID (read-only primary key)</label>
                <p class="readonly-id"><%= selectedBook.getBookId() %></p>
                <%-- The hidden ID identifies which row to update; no editable key control appears. --%>
                <input type="hidden" name="bookId" value="<%= selectedBook.getBookId() %>">

                <label for="bookTitle">Book title</label>
                <input id="bookTitle" name="bookTitle" type="text" maxlength="150" value="<%= HtmlEscape.escape(selectedBook.getBookTitle()) %>" required>

                <label for="authorName">Author name</label>
                <input id="authorName" name="authorName" type="text" maxlength="120" value="<%= HtmlEscape.escape(selectedBook.getAuthorName()) %>" required>

                <label for="genre">Genre</label>
                <input id="genre" name="genre" type="text" maxlength="50" value="<%= HtmlEscape.escape(selectedBook.getGenre()) %>" required>

                <label for="publicationYear">Publication year</label>
                <input id="publicationYear" name="publicationYear" type="number" min="1" max="9999" value="<%= selectedBook.getPublicationYear() %>" required>

                <label for="shelfLocation">Shelf location</label>
                <input id="shelfLocation" name="shelfLocation" type="text" maxlength="20" value="<%= HtmlEscape.escape(selectedBook.getShelfLocation()) %>" required>

                <label for="isAvailable">Availability</label>
                <select id="isAvailable" name="isAvailable" required>
                    <option value="true" <%= selectedBook.isAvailable() ? "selected" : "" %>>Available</option>
                    <option value="false" <%= selectedBook.isAvailable() ? "" : "selected" %>>Checked out</option>
                </select>
                <button type="submit">Save changes</button>
            </form>
        <% } %>
    </section>
    <p><a href="<%= request.getContextPath() %>/selectBookToUpdate.jsp">Choose another book</a> | <a href="<%= request.getContextPath() %>/index.jsp">Project index</a></p>
</main>
</body>
</html>
