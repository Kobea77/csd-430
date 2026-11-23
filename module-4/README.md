# CSD-430 Module 4 — Mistborn JavaBean Data Display

**Author:** Kobe Alexander  
**Date:** November 15, 2026  
**Assignment:** Module 4 JavaBean Data Display

## Purpose

Move the original seven Module 2 *Mistborn: The Final Empire* character records from JSP arrays into JavaBeans and display them in a formatted JSP table.

## File overview

- `src/main/java/edu/bellevue/csd430/beans/MistbornCharacterBean.java`: Implements `java.io.Serializable`, has a no-argument constructor, five data fields, and getters/setters.
- `src/main/java/edu/bellevue/csd430/beans/MistbornCatalogBean.java`: Implements `java.io.Serializable`, stores the original seven records and book descriptions, and exposes them to the JSP.
- `src/main/webapp/index.jsp`: Uses scriptlets to instantiate and iterate over the JavaBeans; all HTML tags are outside scriptlet sections.
- `src/main/webapp/css/styles.css`: External stylesheet.
- `pom.xml`: Maven WAR project targeting Java 21 and Tomcat 10.1.

## Five data fields per character

1. Record ID (new sequential identifier)
2. Name (from Module 2)
3. Role (from Module 2)
4. Description (from Module 2)
5. Category (from Module 2 group labels)

## How to run in your existing repository

1. Copy the `module-4` folder to `G:\github\csd-430\module-4`.
2. Open `module-4/pom.xml` as a Maven project in IntelliJ.
3. Run Maven **clean** and **package**.
4. Create **Tomcat Server → Local** configuration; add the **csd430-module4:war exploded** artifact.
5. Set the **Application context** to `/module-4` (this must match the browser URL).
6. Run Tomcat and open `http://localhost:8080/module-4/`.

## Recommended submission screenshots

- Browser showing the header and complete table (scroll if needed).
- `MistbornCharacterBean.java` showing `implements Serializable` and five fields.
- `MistbornCatalogBean.java` showing the seven original records.
- `index.jsp` showing bean access inside scriptlets and HTML table outside them.
- `styles.css` and successful Tomcat deployment output.

## Attribution

Data adapted from the user's CSD-430 Module 2 JSP project. Book reference: Sanderson, B. *The Mistborn Saga — The Original Trilogy*. https://www.brandonsanderson.com/pages/the-mistborn-saga-the-original-trilogy

Source code and documentation were drafted with assistance from OpenAI ChatGPT (GPT-6, 2026). Review and customize before academic submission.
