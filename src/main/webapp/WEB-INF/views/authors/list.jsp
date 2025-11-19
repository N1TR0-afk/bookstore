<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authors</title>
    <link rel="stylesheet" href="/static/styles.css" />
</head>
<body>
<div style="max-width:800px;margin:auto;">

<h1>Authors</h1>

<a href="/authors/create">+ Create Author</a>
<br><br>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Birthdate</th>
        <th>Nationality</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="a" items="${authors}">
        <tr>
            <td>${a.id}</td>
            <td>${a.name}</td>
            <td>${a.birthdate}</td>
            <td>${a.nationality}</td>
            <td>
                <a href="/authors/edit/${a.id}">Edit</a>

                <form method="post" action="/authors/delete/${a.id}" class="action-buttons">
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</table>

</div>
</body>
</html>
