<%--
    Author: Kobe Alexander
    Date: November 28, 2026
    Course: CSD-430
    Assignment: Module 6 - Library Create Record (Project Part 2)
    Purpose: Validate form data, insert a book using the JavaBean, and show all database records.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.util.List" %>
<%@ page import="edu.bellevue.csd430.library.LibraryBookBean" %>
<%@ page import="edu.bellevue.csd430.library.LibraryDatabaseBean" %>
<%@ page import="edu.bellevue.csd430.library.HtmlEscape" %>
<%
    // Reject non-POST insert attempts; a GET only displays existing records.
    request.setCharacterEncoding("UTF-8");
    LibraryDatabaseBean databaseBean = new LibraryDatabaseBean();
    String errorMessage = null;
    Integer createdBookId = null;
    List<LibraryBookBean> books = null;
    boolean submitted = "POST".equalsIgnoreCase(request.getMethod());

    if (submitted) {
        try {
            // Validate each field on the server before SQL execution.
            String title = request.getParameter("bookTitle");
            String author = request.getParameter("authorName");
            String genre = request.getParameter("genre");
            String yearText = request.getParameter("publicationYear");
            String shelf = request.getParameter("shelfLocation");
            String availabilityText = request.getParameter("isAvailable");

            title = title == null ? "" : title.trim();
            author = author == null ? "" : author.trim();
            genre = genre == null ? "" : genre.trim();
            shelf = shelf == null ? "" : shelf.trim();
            if (title.isEmpty() || title.length() > 150
                    || author.isEmpty() || author.length() > 120
                    || genre.isEmpty() || genre.length() > 50
                    || shelf.isEmpty() || shelf.length() > 20) {
                throw new IllegalArgumentException("Complete every text field within its allowed length.");
            }
            int year = Integer.parseInt(yearText == null ? "" : yearText);
            if (year < 1 || year > 9999) {
                throw new IllegalArgumentException("Publication year must be between 1 and 9999.");
            }
            if (!"true".equals(availabilityText) && !"false".equals(availabilityText)) {
                throw new IllegalArgumentException("Choose a valid availability option.");
            }

            // JavaBean holds the user values; MySQL generates the unique book ID.
            LibraryBookBean newBook = new LibraryBookBean();
            newBook.setBookTitle(title);
            newBook.setAuthorName(author);
            newBook.setGenre(genre);
            newBook.setPublicationYear(year);
            newBook.setShelfLocation(shelf);
            newBook.setAvailable(Boolean.parseBoolean(availabilityText));
            createdBookId = databaseBean.addBook(newBook);
        } catch (NumberFormatException exception) {
            errorMessage = "Enter a valid numeric publication year.";
        } catch (IllegalArgumentException exception) {
            errorMessage = exception.getMessage();
        } catch (SQLException exception) {
            application.log("Unable to insert a library record", exception);
            errorMessage = "Database insert failed. Verify that student1 has INSERT permission and the JDBC driver is packaged.";
        }
    }

    // Always list every book after a submission, not just the new record.
    try {
        books = databaseBean.getAllBooks();
    } catch (SQLException exception) {
        application.log("Unable to list all library records", exception);
        if (errorMessage == null) {
            errorMessage = "Could not retrieve the records. Check the database connection and SELECT permission.";
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Library Records | CSD-430</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
<main class="container">
    <header>
        <p class="eyebrow">CSD-430 / Library Project Part 2</p>
        <h1>Library Database Records</h1>
        <p>All books currently saved in the CSD430 database, including any newly created record.</p>
    </header>

    <% if (createdBookId != null) { %>
        <p class="success" role="status">Book added successfully with generated Book ID <strong><%= createdBookId %></strong>.</p>
    <% } %>
    <% if (errorMessage != null) { %>
        <p class="alert" role="alert"><%= HtmlEscape.escape(errorMessage) %></p>
    <% } %>

    <section class="card">
        <h2>All library books</h2>
        <p><strong>Record description:</strong> Every row represents one book. The seven fields are unique ID, title, author, genre, year, shelf, and availability.</p>
        <p class="small-note"><strong>Field descriptions:</strong> Book ID is the database-generated primary key; Shelf identifies the book's location; Available indicates whether the book can be borrowed.</p>
        <% if (books != null) { %>
            <p><strong>Total records:</strong> <%= books.size() %></p>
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
                        <% for (LibraryBookBean book : books) { %>
                            <tr>
                                <td><%= book.getBookId() %></td>
                                <td><%= HtmlEscape.escape(book.getBookTitle()) %></td>
                                <td><%= HtmlEscape.escape(book.getAuthorName()) %></td>
                                <td><%= HtmlEscape.escape(book.getGenre()) %></td>
                                <td><%= book.getPublicationYear() %></td>
                                <td><%= HtmlEscape.escape(book.getShelfLocation()) %></td>
                                <td><%= book.isAvailable() ? "Yes" : "No" %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </section>
    <p><a href="<%= request.getContextPath() %>/addBook.jsp">Add another book</a> | <a href="<%= request.getContextPath() %>/index.jsp">Project index</a></p>
</main>
</body>
</html>
