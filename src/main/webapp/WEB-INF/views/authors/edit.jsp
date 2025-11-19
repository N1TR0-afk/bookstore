<!DOCTYPE html>
<html>
<head>
    <title>Edit Author</title>
</head>
<body>

<h1>Edit Author</h1>

<%
    com.myapp.bookstore.model.Author a =
            (com.myapp.bookstore.model.Author) request.getAttribute("author");
%>

<form method="post" action="/authors/edit/<%= a.getId() %>">

    Name:
    <input type="text" name="name" value="<%= a.getName() %>" /><br><br>

    Birthdate:
    <input type="date" name="birthdate" value="<%= a.getBirthdate() %>" /><br><br>

    Nationality:
    <input type="text" name="nationality" value="<%= a.getNationality() %>" /><br><br>

    <button type="submit">Update</button>
</form>

<br>
<a href="/authors">Back to List</a>

</body>
</html>
