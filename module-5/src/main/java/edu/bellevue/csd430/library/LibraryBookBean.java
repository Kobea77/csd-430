package edu.bellevue.csd430.library;

import java.io.Serial;
import java.io.Serializable;

/**
 * Author: Kobe Alexander
 * Date: November 22, 2026
 * Course: CSD-430
 * Assignment: Module 5, Part 2 - JavaBean MySQL Record Lookup
 * Purpose: Represent one library database record as a serializable JavaBean.
 */
public class LibraryBookBean implements Serializable {
    @Serial
    private static final long serialVersionUID = 1L;

    private int bookId;
    private String bookTitle;
    private String authorName;
    private String genre;
    private int publicationYear;
    private String shelfLocation;
    private boolean available;

    // Required public no-argument constructor for JavaBean conventions.
    public LibraryBookBean() { }

    public int getBookId() { return bookId; }
    public void setBookId(int bookId) { this.bookId = bookId; }

    public String getBookTitle() { return bookTitle; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }

    public String getAuthorName() { return authorName; }
    public void setAuthorName(String authorName) { this.authorName = authorName; }

    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }

    public int getPublicationYear() { return publicationYear; }
    public void setPublicationYear(int publicationYear) { this.publicationYear = publicationYear; }

    public String getShelfLocation() { return shelfLocation; }
    public void setShelfLocation(String shelfLocation) { this.shelfLocation = shelfLocation; }

    public boolean isAvailable() { return available; }
    public void setAvailable(boolean available) { this.available = available; }
}
