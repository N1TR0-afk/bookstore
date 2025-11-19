<!DOCTYPE html>
<html>
<head>
    <title>Edit Category</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Edit Category</h1>

<form method="post" action="/categories/edit/${category.id}">
    <label>Name:</label>
    <input type="text" name="name" value="${category.name}" />

    <button type="submit">Update</button>
</form>

<br>
<a href="/categories">← Back to list</a>

</div>
</body>
</html>
