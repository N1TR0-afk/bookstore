<!DOCTYPE html>
<html>
<head>
    <title>Create Book</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Create Book</h1>

<form method="post" action="/books/create">

    <label>Title:</label>
    <input type="text" name="title" />

    <label>Author:</label>
    <select name="author.id">
        <c:forEach var="a" items="${authors}">
            <option value="${a.id}">${a.name}</option>
        </c:forEach>
    </select>

    <label>Category:</label>
    <select name="category.id">
        <c:forEach var="c" items="${categories}">
            <option value="${c.id}">${c.name}</option>
        </c:forEach>
    </select>

    <label>Published Date:</label>
    <input type="date" name="published_date" />

    <label>ISBN:</label>
    <input type="text" name="isbn" />

    <button type="submit">Save</button>
</form>

<br>
<a href="/books">← Back to list</a>

</div>
</body>
</html>
