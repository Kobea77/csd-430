/*
 * Author: Kobe Alexander
 * Date: November 15, 2026
 * Course: CSD-430
 * Assignment: Module 4 - JavaBean Data Display
 * Purpose: Represent one Mistborn character record with five data fields.
 * Data source: Module 2 Mistborn character table (November 1, 2026).
 * Book reference: Brandon Sanderson, The Mistborn Saga - The Original Trilogy.
 * https://www.brandonsanderson.com/pages/the-mistborn-saga-the-original-trilogy
 */
package edu.bellevue.csd430.beans;

import java.io.Serializable;

/** A standard JavaBean representing one record in the character dataset. */
public class MistbornCharacterBean implements Serializable {

    private static final long serialVersionUID = 1L;

    private int recordId;
    private String name;
    private String role;
    private String description;
    private String category;

    // The no-argument constructor is required by JavaBean conventions.
    public MistbornCharacterBean() {
    }

    // Initialize all five properties for each saved Module 2 record.
    public MistbornCharacterBean(int recordId, String name, String role,
                                String description, String category) {
        this.recordId = recordId;
        this.name = name;
        this.role = role;
        this.description = description;
        this.category = category;
    }

    // Standard getters and setters expose the fields to the JSP page.
    public int getRecordId() { return recordId; }
    public void setRecordId(int recordId) { this.recordId = recordId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
}
