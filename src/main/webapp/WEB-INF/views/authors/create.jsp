<!DOCTYPE html>
<html>
<head>
    <title>Create Author</title>
</head>
<body>

<h1>Create Author</h1>

<form method="post" action="/authors/create">

    Name: <input type="text" name="name" /><br><br>
    Birthdate: <input type="date" name="birthdate" /><br><br>
    Nationality: <input type="text" name="nationality" /><br><br>

    <button type="submit">Save</button>
</form>

<br>
<a href="/authors">Back to List</a>

</body>
</html>
