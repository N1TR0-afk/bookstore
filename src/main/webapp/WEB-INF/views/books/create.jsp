<!DOCTYPE html>
<html>
<head>
    <title>Create Book</title>
</head>
<body>

<h1>Create Book</h1>

<form method="post" action="/books/create">

    Title: <input type="text" name="title" /><br><br>

    Author:
    <select name="author.id">
        <%
            java.util.List<com.myapp.bookstore.model.Author> authors =
                    (java.util.List<com.myapp.bookstore.model.Author>) request.getAttribute("authors");

            for (com.myapp.bookstore.model.Author a : authors) {
        %>
            <option value="<%= a.getId() %>"><%= a.getName() %></option>
        <%
            }
        %>
    </select>
    <br><br>

    Category:
    <select name="category.id">
        <%
            java.util.List<com.myapp.bookstore.model.Category> categories =
                    (java.util.List<com.myapp.bookstore.model.Category>) request.getAttribute("categories");

            for (com.myapp.bookstore.model.Category c : categories) {
        %>
            <option value="<%= c.getId() %>"><%= c.getName() %></option>
        <%
            }
        %>
    </select>
    <br><br>

    Published Date:
    <input type="date" name="published_date" /><br><br>

    ISBN:
    <input type="text" name="isbn" /><br><br>

    <button type="submit">Save</button>
</form>

<br>
<a href="/books">Back to List</a>

</body>
</html>
