<!DOCTYPE html>
<html>
<head>
    <title>Edit Author</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Edit Author</h1>

<form method="post" action="/authors/edit/${author.id}">

    <label>Name:</label>
    <input type="text" name="name" value="${author.name}" />

    <label>Birthdate:</label>
    <input type="date" name="birthdate" value="${author.birthdate}" />

    <label>Nationality:</label>
    <input type="text" name="nationality" value="${author.nationality}" />

    <button type="submit">Update</button>
</form>

<br>
<a href="/authors">← Back to list</a>

</div>
</body>
</html>
