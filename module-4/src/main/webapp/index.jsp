<%--
    Author: Kobe Alexander
    Date: November 15, 2026
    Course: CSD-430
    Assignment: Module 4 - JavaBean Data Display
    Purpose: Read the Mistborn JavaBeans and show seven records in a formatted HTML table.
    Data source: Module 2 Mistborn character data (November 1, 2026).
    Reference: https://www.brandonsanderson.com/pages/the-mistborn-saga-the-original-trilogy
    AI Attribution: JSP prepared with OpenAI ChatGPT (GPT-6, 2026).
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="edu.bellevue.csd430.beans.MistbornCatalogBean" %>
<%@ page import="edu.bellevue.csd430.beans.MistbornCharacterBean" %>
<%
    // Instantiate the catalog JavaBean and read its records and book metadata.
    MistbornCatalogBean mistbornCatalog = new MistbornCatalogBean();
    int totalRecords = mistbornCatalog.getCharacters().size();
    String currentCategory = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Module 4 | Mistborn JavaBean Character Guide</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>
    <main class="page">
        <header class="hero">
            <p class="eyebrow">CSD-430 / MODULE 4 / JAVA BEANS</p>
            <h1>Mistborn Character Guide</h1>
            <p class="subtitle"><%= mistbornCatalog.getBookTitle() %> by <%= mistbornCatalog.getBookAuthor() %></p>
            <p class="summary"><%= mistbornCatalog.getBookDescription() %></p>
        </header>

        <section class="details" aria-label="Dataset information">
            <div><span class="detail-label">Data source</span><strong>Module 2 JavaBean records</strong></div>
            <div><span class="detail-label">Categories</span><strong>Allies &amp; Opposition</strong></div>
            <div><span class="detail-label">Records</span><strong><%= totalRecords %></strong></div>
        </section>

        <section class="table-section" aria-labelledby="table-title">
            <h2 id="table-title">Characters of the Final Empire</h2>
            <p class="table-description"><%= mistbornCatalog.getTableDescription() %></p>
            <p class="table-description">Each record contains five JavaBean fields: record ID, name, role, description, and category. Categories are shown as table section headings.</p>
            <div class="table-scroll">
                <table>
                    <caption>Seven records from Module 2, grouped into Heroes &amp; Allies and Opposition &amp; Authority.</caption>
                    <thead>
                        <tr>
                            <th scope="col">Record ID</th>
                            <th scope="col">Name</th>
                            <th scope="col">Role</th>
                            <th scope="col">Description</th>
                            <th scope="col">Category</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            // Iterate over JavaBeans; output a category heading when the group changes.
                            for (MistbornCharacterBean character : mistbornCatalog.getCharacters()) {
                                if (!character.getCategory().equals(currentCategory)) {
                                    currentCategory = character.getCategory();
                        %>
                        <tr class="group-row">
                            <th scope="rowgroup" colspan="5"><%= currentCategory %></th>
                        </tr>
                        <%
                                }
                        %>
                        <tr>
                            <td><%= character.getRecordId() %></td>
                            <th scope="row"><%= character.getName() %></th>
                            <td><%= character.getRole() %></td>
                            <td><%= character.getDescription() %></td>
                            <td><%= character.getCategory() %></td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </section>

        <footer>
            <p>Student: Kobe Alexander · Bellevue University · Module 4</p>
            <p>Book reference: <a href="https://www.brandonsanderson.com/pages/the-mistborn-saga-the-original-trilogy">Brandon Sanderson — The Original Trilogy</a></p>
        </footer>
    </main>
</body>
</html>
