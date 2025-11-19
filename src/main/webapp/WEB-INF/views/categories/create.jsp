<!DOCTYPE html>
<html>
<head>
    <title>Create Category</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Create Category</h1>

<form method="post" action="/categories/create">
    <label>Name:</label>
    <input type="text" name="name" />

    <button type="submit">Save</button>
</form>

<br>
<a href="/categories">← Back to list</a>

</div>
</body>
</html>
