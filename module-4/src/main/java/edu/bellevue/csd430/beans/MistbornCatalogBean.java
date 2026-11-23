/*
 * Author: Kobe Alexander
 * Date: November 15, 2026
 * Course: CSD-430
 * Assignment: Module 4 - JavaBean Data Display
 * Purpose: Store the original seven Module 2 records and book descriptions.
 * Data source: Module 2 Mistborn character table (November 1, 2026).
 * Book reference: Brandon Sanderson, The Mistborn Saga - The Original Trilogy.
 * https://www.brandonsanderson.com/pages/the-mistborn-saga-the-original-trilogy
 */
package edu.bellevue.csd430.beans;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/** A JavaBean holding the book details and all seven Module 2 records. */
public class MistbornCatalogBean implements Serializable {

    private static final long serialVersionUID = 1L;

    private String bookTitle;
    private String bookAuthor;
    private String bookDescription;
    private String tableDescription;
    private List<MistbornCharacterBean> characters;

    // Load the same character names, roles, descriptions, and groups as Module 2.
    public MistbornCatalogBean() {
        bookTitle = "Mistborn: The Final Empire";
        bookAuthor = "Brandon Sanderson";
        bookDescription = "A fantasy heist story about rebellion, trust, and Allomancy in the Final Empire.";
        tableDescription = "Each record identifies a character or group, their role, and their connection to the story.";

        characters = new ArrayList<>();
        characters.add(new MistbornCharacterBean(1, "Vin", "Main protagonist",
                "A young thief who discovers her Mistborn abilities.", "Heroes & Allies"));
        characters.add(new MistbornCharacterBean(2, "Kelsier", "Rebellion leader",
                "A skilled Mistborn who organizes a plan against the empire.", "Heroes & Allies"));
        characters.add(new MistbornCharacterBean(3, "Sazed", "Scholar and mentor",
                "A Terris Keeper who preserves knowledge and guides the crew.", "Heroes & Allies"));
        characters.add(new MistbornCharacterBean(4, "Elend Venture", "Nobleman",
                "A thoughtful nobleman who questions the empire's social order.", "Heroes & Allies"));
        characters.add(new MistbornCharacterBean(5, "Marsh", "Kelsier's brother",
                "A serious-minded ally with ties to the rebellion.", "Heroes & Allies"));
        characters.add(new MistbornCharacterBean(6, "The Lord Ruler", "Empire's ruler",
                "The seemingly immortal ruler who dominates the Final Empire.", "Opposition & Authority"));
        characters.add(new MistbornCharacterBean(7, "Steel Inquisitors", "Imperial enforcers",
                "Feared agents who enforce the Steel Ministry's authority.", "Opposition & Authority"));
    }

    // JavaBean getters provide access to the title, descriptions, and records.
    public String getBookTitle() { return bookTitle; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }

    public String getBookAuthor() { return bookAuthor; }
    public void setBookAuthor(String bookAuthor) { this.bookAuthor = bookAuthor; }

    public String getBookDescription() { return bookDescription; }
    public void setBookDescription(String bookDescription) { this.bookDescription = bookDescription; }

    public String getTableDescription() { return tableDescription; }
    public void setTableDescription(String tableDescription) { this.tableDescription = tableDescription; }

    public List<MistbornCharacterBean> getCharacters() { return characters; }
    public void setCharacters(List<MistbornCharacterBean> characters) { this.characters = characters; }
}
