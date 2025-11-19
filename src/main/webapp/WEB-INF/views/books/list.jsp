<!DOCTYPE html>
<html>
<head>
    <title>Books</title>
</head>
<body>

<h1>Books</h1>

<a href="/books/create">Create New Book</a>

<table border="1" cellpadding="5">
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Author</th>
        <th>Category</th>
        <th>Published</th>
        <th>ISBN</th>
        <th>Actions</th>
    </tr>

    <%
        java.util.List<com.myapp.bookstore.model.Book> books =
                (java.util.List<com.myapp.bookstore.model.Book>) request.getAttribute("books");

        for (com.myapp.bookstore.model.Book b : books) {
    %>
        <tr>
            <td><%= b.getId() %></td>
            <td><%= b.getTitle() %></td>
            <td><%= b.getAuthor() != null ? b.getAuthor().getName() : "" %></td>
            <td><%= b.getCategory() != null ? b.getCategory().getName() : "" %></td>
            <td><%= b.getPublished_date() %></td>
            <td><%= b.getIsbn() %></td>
            <td>
                <a href="/books/edit/<%= b.getId() %>">Edit</a>

                <form action="/books/delete/<%= b.getId() %>" method="post" style="display:inline;">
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
