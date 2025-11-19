<!DOCTYPE html>
<html>
<head>
    <title>Edit Book</title>
</head>
<body>

<h1>Edit Book</h1>

<%
    com.myapp.bookstore.model.Book b =
            (com.myapp.bookstore.model.Book) request.getAttribute("book");

    java.util.List<com.myapp.bookstore.model.Author> authors =
            (java.util.List<com.myapp.bookstore.model.Author>) request.getAttribute("authors");

    java.util.List<com.myapp.bookstore.model.Category> categories =
            (java.util.List<com.myapp.bookstore.model.Category>) request.getAttribute("categories");
%>

<form method="post" action="/books/edit/<%= b.getId() %>">

    Title:
    <input type="text" name="title" value="<%= b.getTitle() %>" /><br><br>

    Author:
    <select name="author.id">
        <%
            for (com.myapp.bookstore.model.Author a : authors) {
                boolean selected = (b.getAuthor() != null && b.getAuthor().getId().equals(a.getId()));
        %>
            <option value="<%= a.getId() %>" <%= selected ? "selected" : "" %>>
                <%= a.getName() %>
            </option>
        <%
            }
        %>
    </select>
    <br><br>

    Category:
    <select name="category.id">
        <%
            for (com.myapp.bookstore.model.Category c : categories) {
                boolean selected = (b.getCategory() != null && b.getCategory().getId().equals(c.getId()));
        %>
            <option value="<%= c.getId() %>" <%= selected ? "selected" : "" %>>
                <%= c.getName() %>
            </option>
        <%
            }
        %>
    </select>
    <br><br>

    Published Date:
    <input type="date" name="published_date" value="<%= b.getPublished_date() %>" /><br><br>

    ISBN:
    <input type="text" name="isbn" value="<%= b.getIsbn() %>" /><br><br>

    <button type="submit">Update</button>
</form>

<br>
<a href="/books">Back to List</a>

</body>
</html>
