<!DOCTYPE html>
<html>
<head>
    <title>Create Author</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Create Author</h1>

<form method="post" action="/authors/create">

    <label>Name:</label>
    <input type="text" name="name" />

    <label>Birthdate:</label>
    <input type="date" name="birthdate" />

    <label>Nationality:</label>
    <input type="text" name="nationality" />

    <button type="submit">Save</button>
</form>

<br>
<a href="/authors">← Back to list</a>

</div>
</body>
</html>
