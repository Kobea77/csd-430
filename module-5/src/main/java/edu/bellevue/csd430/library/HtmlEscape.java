package edu.bellevue.csd430.library;

/**
 * Author: Kobe Alexander
 * Date: November 22, 2026
 * Course: CSD-430
 * Assignment: Module 5, Part 2 - JavaBean MySQL Record Lookup
 * Purpose: Escape database text before displaying it in HTML.
 */
public final class HtmlEscape {
    private HtmlEscape() { }

    // Prevent stored text from being interpreted as HTML markup.
    public static String escape(String input) {
        if (input == null) {
            return "";
        }
        return input.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}
