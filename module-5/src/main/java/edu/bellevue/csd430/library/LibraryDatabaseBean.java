package edu.bellevue.csd430.library;

import java.io.Serial;
import java.io.Serializable;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * Author: Kobe Alexander
 * Date: December 13, 2026
 * Course: CSD-430
 * Assignment: Library CRUD Project - Parts 1-4
 * Purpose: Create, retrieve, update, and delete library records in the existing CSD430 database.
 */
public class LibraryDatabaseBean implements Serializable {
    @Serial
    private static final long serialVersionUID = 1L;

    // Local database settings match the course database/table names.
    // Read credentials from environment if configured; use course defaults locally.
    private static final String DATABASE_URL =
            "jdbc:mysql://127.0.0.1:3306/CSD430?connectionTimeZone=LOCAL";
    private static final String DATABASE_USER = "student1";

    public LibraryDatabaseBean() { }


    /**
     * Opens a connection to the existing CSD430 MySQL database.
     * Logs JDBC errors to help diagnose database connectivity issues.
     *
     * @return an active database connection
     * @throws SQLException if the driver or connection fails
     */
    private Connection openConnection() throws SQLException {

        // Retrieve the configured password or use the course default.
        String password = System.getenv("CSD430_DB_PASSWORD");

        if (password == null || password.isBlank()) {
            password = "pass";
        }

        // Explicitly load MySQL Connector/J.
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            System.out.println(
                    "CSD-430: MySQL JDBC driver loaded successfully."
            );

        } catch (ClassNotFoundException exception) {

            System.err.println(
                    "CSD-430: MySQL JDBC driver not found."
            );

            exception.printStackTrace();

            throw new SQLException(
                    "MySQL Connector/J is missing from the runtime classpath.",
                    exception
            );
        }

        // Establish the connection and log any SQL errors.
        try {
            Connection connection = DriverManager.getConnection(
                    DATABASE_URL,
                    DATABASE_USER,
                    password
            );

            System.out.println(
                    "CSD-430: Database connection established successfully."
            );

            return connection;

        } catch (SQLException exception) {

            System.err.println(
                    "CSD-430: Database connection failed."
            );

            System.err.println(
                    "SQL State: " + exception.getSQLState()
            );

            System.err.println(
                    "Error Code: " + exception.getErrorCode()
            );

            exception.printStackTrace();

            throw exception;
        }
    }


    // Insert one validated record; MySQL generates the AUTO_INCREMENT book_id.
    public int addBook(LibraryBookBean book) throws SQLException {
        String insertSql = "INSERT INTO kobelibrarydata "
                + "(book_title, author_name, genre, publication_year, shelf_location, is_available) "
                + "VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(
                     insertSql, java.sql.Statement.RETURN_GENERATED_KEYS)) {
            statement.setString(1, book.getBookTitle());
            statement.setString(2, book.getAuthorName());
            statement.setString(3, book.getGenre());
            statement.setInt(4, book.getPublicationYear());
            statement.setString(5, book.getShelfLocation());
            statement.setBoolean(6, book.isAvailable());
            if (statement.executeUpdate() != 1) {
                throw new SQLException("Insert did not create exactly one record.");
            }
            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                }
            }
            throw new SQLException("Insert completed without a generated book ID.");
        }
    }

    // Retrieve every record so the post-submission page can display the full table.
    public List<LibraryBookBean> getAllBooks() throws SQLException {
        List<LibraryBookBean> books = new ArrayList<>();
        String selectSql = "SELECT book_id, book_title, author_name, genre, "
                + "publication_year, shelf_location, is_available "
                + "FROM kobelibrarydata ORDER BY book_id";
        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(selectSql);
             ResultSet results = statement.executeQuery()) {
            while (results.next()) {
                LibraryBookBean book = new LibraryBookBean();
                book.setBookId(results.getInt("book_id"));
                book.setBookTitle(results.getString("book_title"));
                book.setAuthorName(results.getString("author_name"));
                book.setGenre(results.getString("genre"));
                book.setPublicationYear(results.getInt("publication_year"));
                book.setShelfLocation(results.getString("shelf_location"));
                book.setAvailable(results.getBoolean("is_available"));
                books.add(book);
            }
        }
        return books;
    }

    // Populate the form from the actual primary keys currently stored in MySQL.
    public List<Integer> getBookIds() throws SQLException {
        List<Integer> bookIds = new ArrayList<>();
        String query = "SELECT book_id FROM kobelibrarydata ORDER BY book_id";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(query);
             ResultSet results = statement.executeQuery()) {
            while (results.next()) {
                bookIds.add(results.getInt("book_id"));
            }
        }
        return bookIds;
    }

    // Use a parameterized query to retrieve exactly one selected primary key.
    // Return null when no matching record exists.
    public LibraryBookBean getBookById(int bookId) throws SQLException {
        String query = "SELECT book_id, book_title, author_name, genre, "
                + "publication_year, shelf_location, is_available "
                + "FROM kobelibrarydata WHERE book_id = ?";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setInt(1, bookId);
            try (ResultSet results = statement.executeQuery()) {
                if (!results.next()) {
                    return null;
                }

                // Map all seven table columns into the serializable JavaBean.
                LibraryBookBean book = new LibraryBookBean();
                book.setBookId(results.getInt("book_id"));
                book.setBookTitle(results.getString("book_title"));
                book.setAuthorName(results.getString("author_name"));
                book.setGenre(results.getString("genre"));
                book.setPublicationYear(results.getInt("publication_year"));
                book.setShelfLocation(results.getString("shelf_location"));
                book.setAvailable(results.getBoolean("is_available"));
                return book;
            }
        }
    }

    // Update only the six editable fields for an existing book ID.
    // The parameterized WHERE condition protects the primary key from modification.
    public boolean updateBook(LibraryBookBean book) throws SQLException {
        String updateSql = "UPDATE kobelibrarydata SET book_title = ?, "
                + "author_name = ?, genre = ?, publication_year = ?, "
                + "shelf_location = ?, is_available = ? WHERE book_id = ?";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(updateSql)) {
            statement.setString(1, book.getBookTitle());
            statement.setString(2, book.getAuthorName());
            statement.setString(3, book.getGenre());
            statement.setInt(4, book.getPublicationYear());
            statement.setString(5, book.getShelfLocation());
            statement.setBoolean(6, book.isAvailable());
            statement.setInt(7, book.getBookId());
            return statement.executeUpdate() == 1;
        }
    }


    // Delete one matching primary key using a prepared statement.
    // Return false if the record was already deleted or does not exist.
    public boolean deleteBookById(int bookId) throws SQLException {
        if (bookId < 1) {
            throw new IllegalArgumentException("Book ID must be positive.");
        }
        String deleteSql = "DELETE FROM kobelibrarydata WHERE book_id = ?";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(deleteSql)) {
            statement.setInt(1, bookId);
            return statement.executeUpdate() == 1;
        }
    }
}
