<!DOCTYPE html>
<html>
<head>
    <title>Categories</title>
</head>
<body>

<h1>Categories</h1>

<a href="/categories/create">Create New Category</a>

<table border="1" cellpadding="5">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Actions</th>
    </tr>

    <%
        java.util.List<com.myapp.bookstore.model.Category> categories =
                (java.util.List<com.myapp.bookstore.model.Category>) request.getAttribute("categories");

        for (com.myapp.bookstore.model.Category c : categories) {
    %>
        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getName() %></td>
            <td>
                <a href="/categories/edit/<%= c.getId() %>">Edit</a>

                <form action="/categories/delete/<%= c.getId() %>" method="post" style="display:inline;">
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
