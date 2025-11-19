<!DOCTYPE html>
<html>
<head>
    <title>Books</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Books</h1>

<a href="/books/create">+ Create Book</a>
<br><br>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Author</th>
        <th>Category</th>
        <th>Published</th>
        <th>ISBN</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="b" items="${books}">
        <tr>
            <td>${b.id}</td>
            <td>${b.title}</td>
            <td>${b.author.name}</td>
            <td>${b.category.name}</td>
            <td>${b.published_date}</td>
            <td>${b.isbn}</td>
            <td>
                <a href="/books/edit/${b.id}">Edit</a>

                <form method="post" action="/books/delete/${b.id}" class="action-buttons">
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>

</table>

</div>
</body>
</html>
