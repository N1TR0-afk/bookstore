<!DOCTYPE html>
<html>
<head>
    <title>Edit Category</title>
</head>
<body>

<h1>Edit Category</h1>

<%
    com.myapp.bookstore.model.Category c =
            (com.myapp.bookstore.model.Category) request.getAttribute("category");
%>

<form method="post" action="/categories/edit/<%= c.getId() %>">
    Name:
    <input type="text" name="name" value="<%= c.getName() %>" />

    <br><br>
    <button type="submit">Update</button>
</form>

<br>
<a href="/categories">Back to List</a>

</body>
</html>
