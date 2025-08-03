<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Users List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .btn {
            display: inline-block;
            padding: 8px 15px;
            margin-bottom: 15px;
            text-decoration: none;
            color: white;
            background-color: #4CAF50;
            border-radius: 3px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        .actions {
            white-space: nowrap;
        }
        .action-btn {
            display: inline-block;
            padding: 3px 8px;
            margin-right: 5px;
            text-decoration: none;
            color: white;
            border-radius: 3px;
        }
        .edit-btn {
            background-color: #2196F3;
        }
        .delete-btn {
            background-color: #f44336;
            border: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
<h1>Users Management</h1>

<c:if test="${not empty success}">
    <div style="color:green">${success}</div>
</c:if>

<a href="<c:url value='/users/add'/>" class="btn">Add User</a>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Age</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="user" items="${users}">
        <tr>
            <td>${user.id}</td>
            <td>${user.name}</td>
            <td>${user.email}</td>
            <td>${user.age}</td>
            <td class="actions">
                <a href="<c:url value='/users/edit?id=${user.id}'/>" class="action-btn edit-btn">Edit</a>
                <form action="<c:url value='/users/delete'/>" method="post" style="display: inline;">
                    <input type="hidden" name="id" value="${user.id}">
                    <button type="submit" class="action-btn delete-btn"
                            onclick="return confirm('Are you sure?')">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>