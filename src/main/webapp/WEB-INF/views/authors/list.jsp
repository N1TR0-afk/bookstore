<!DOCTYPE html>
<html>
<head>
    <title>Authors</title>
</head>
<body>

<h1>Authors</h1>

<a href="/authors/create">Create New Author</a>

<table border="1" cellpadding="5">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Birthdate</th>
        <th>Nationality</th>
        <th>Actions</th>
    </tr>

    <%
        java.util.List<com.myapp.bookstore.model.Author> authors =
                (java.util.List<com.myapp.bookstore.model.Author>) request.getAttribute("authors");

        for (com.myapp.bookstore.model.Author a : authors) {
    %>
        <tr>
            <td><%= a.getId() %></td>
            <td><%= a.getName() %></td>
            <td><%= a.getBirthdate() %></td>
            <td><%= a.getNationality() %></td>
            <td>
                <a href="/authors/edit/<%= a.getId() %>">Edit</a>

                <form action="/authors/delete/<%= a.getId() %>" method="post" style="display:inline;">
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
    <%
        }
    %>

</table>

</body>
</html>
