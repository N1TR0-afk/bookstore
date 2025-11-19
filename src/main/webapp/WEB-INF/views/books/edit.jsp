<!DOCTYPE html>
<html>
<head>
    <title>Edit Book</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Edit Book</h1>

<form method="post" action="/books/edit/${book.id}">

    <label>Title:</label>
    <input type="text" name="title" value="${book.title}" />

    <label>Author:</label>
    <select name="author.id">
        <c:forEach var="a" items="${authors}">
            <option value="${a.id}" ${book.author.id == a.id ? "selected" : ""}>
                ${a.name}
            </option>
        </c:forEach>
    </select>

    <label>Category:</label>
    <select name="category.id">
        <c:forEach var="c" items="${categories}">
            <option value="${c.id}" ${book.category.id == c.id ? "selected" : ""}>
                ${c.name}
            </option>
        </c:forEach>
    </select>

    <label>Published Date:</label>
    <input type="date" name="published_date" value="${book.published_date}" />

    <label>ISBN:</label>
    <input type="text" name="isbn" value="${book.isbn}" />

    <button type="submit">Update</button>
</form>

<br>
<a href="/books">← Back to list</a>

</div>
</body>
</html>
