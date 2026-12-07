<%--
    Author: Kobe Alexander
    Date: December 6, 2026
    Course: CSD-430
    Assignment: Library Database Project, Part 3 - Update Record
    Purpose: Validate the submitted book changes, update its database row, and display the updated record.
    AI Attribution: Developed with assistance from OpenAI ChatGPT (GPT-6, 2026).
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="edu.bellevue.csd430.library.LibraryBookBean" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%@ page import="edu.bellevue.csd430.library.HtmlEscape" %>
<%
    // Update operations are allowed only for submitted forms.
    request.setCharacterEncoding("UTF-8");
    LibraryBookBean updatedBook = null;
    String errorMessage = null;
    boolean saved = false;

    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        errorMessage = "Submit an edit form to update a book.";
    } else {
        try {
            // Independently validate every value received from the browser.
            String title = request.getParameter("bookTitle");
            String author = request.getParameter("authorName");
            String genre = request.getParameter("genre");
            String shelf = request.getParameter("shelfLocation");
            String availability = request.getParameter("isAvailable");
            title = title == null ? "" : title.trim();
            author = author == null ? "" : author.trim();
            genre = genre == null ? "" : genre.trim();
            shelf = shelf == null ? "" : shelf.trim();
            if (title.isEmpty() || title.length() > 150 || author.isEmpty() || author.length() > 120
                    || genre.isEmpty() || genre.length() > 50 || shelf.isEmpty() || shelf.length() > 20) {
                throw new IllegalArgumentException("Complete all text fields within their length limits.");
            }
            int bookId = Integer.parseInt(request.getParameter("bookId"));
            int year = Integer.parseInt(request.getParameter("publicationYear"));
            if (bookId < 1 || year < 1 || year > 9999) {
                throw new IllegalArgumentException("Book ID and publication year must be valid positive numbers.");
            }
            if (!"true".equals(availability) && !"false".equals(availability)) {
                throw new IllegalArgumentException("Select a valid availability status.");
            }

            // The key identifies the record; the SQL statement does not update book_id.
            LibraryBookBean pendingBook = new LibraryBookBean();
            pendingBook.setBookId(bookId);
            pendingBook.setBookTitle(title);
            pendingBook.setAuthorName(author);
            pendingBook.setGenre(genre);
            pendingBook.setPublicationYear(year);
            pendingBook.setShelfLocation(shelf);
            pendingBook.setAvailable(Boolean.parseBoolean(availability));
            LibraryDatabaseBean databaseBean = new LibraryDatabaseBean();
            saved = databaseBean.updateBook(pendingBook);
            if (saved) {
                // Re-read the saved row to show actual database values, not just posted form values.
                updatedBook = databaseBean.getBookById(bookId);
                if (updatedBook == null) {
                    saved = false;
                    errorMessage = "The book could not be retrieved after updating.";
                }
            } else {
                errorMessage = "The book was not updated. It may have been removed.";
            }
        } catch (NumberFormatException exception) {
            errorMessage = "Enter a valid numeric Book ID and publication year.";
        } catch (IllegalArgumentException exception) {
            errorMessage = exception.getMessage();
        } catch (SQLException exception) {
            application.log("Unable to update library book", exception);
            errorMessage = "Database update failed. Check the JDBC driver and student1 UPDATE permission.";
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Updated Library Record | CSD-430</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Library Project Part 3</p>
        <h1>Updated Library Record</h1>
        <p>The selected database record and its seven fields are displayed below.</p>
    </header>
    <% if (saved) { %>
        <p class="success" role="status">Book ID <strong><%= updatedBook.getBookId() %></strong> updated successfully.</p>
    <% } else { %>
        <p class="alert" role="alert"><%= HtmlEscape.escape(errorMessage) %></p>
    <% } %>
    <section class="card">
        <h2>Saved book details</h2>
        <p class="small-note"><strong>Record description:</strong> This table contains the updated book record, reloaded from the CSD430 database. The primary key remains unchanged.</p>
        <p class="small-note"><strong>Field descriptions:</strong> Book ID = unique primary key; Title and Author = book identity; Genre = classification; Publication Year = original publication; Shelf = storage location; Available = circulation status.</p>
        <% if (updatedBook != null && saved) { %>
            <div class="table-scroll">
                <table>
                    <thead>
                        <tr>
                            <th scope="col">Book ID</th>
                            <th scope="col">Title</th>
                            <th scope="col">Author</th>
                            <th scope="col">Genre</th>
                            <th scope="col">Publication Year</th>
                            <th scope="col">Shelf Location</th>
                            <th scope="col">Available</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><%= updatedBook.getBookId() %></td>
                            <td><%= HtmlEscape.escape(updatedBook.getBookTitle()) %></td>
                            <td><%= HtmlEscape.escape(updatedBook.getAuthorName()) %></td>
                            <td><%= HtmlEscape.escape(updatedBook.getGenre()) %></td>
                            <td><%= updatedBook.getPublicationYear() %></td>
                            <td><%= HtmlEscape.escape(updatedBook.getShelfLocation()) %></td>
                            <td><%= updatedBook.isAvailable() ? "Yes" : "No" %></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        <% } %>
    </section>
    <p><a href="<%= request.getContextPath() %>/selectBookToUpdate.jsp">Update another record</a> | <a href="<%= request.getContextPath() %>/index.jsp">Project index</a></p>
</main>
</body>
</html>
