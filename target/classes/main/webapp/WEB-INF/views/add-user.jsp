<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add User</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: inline-block;
            width: 80px;
        }
        .error {
            color: red;
            font-size: 0.9em;
        }
        .btn {
            padding: 5px 15px;
            margin-right: 10px;
            text-decoration: none;
            color: white;
            border-radius: 3px;
            border: none;
            cursor: pointer;
        }
        .btn-add {
            background-color: #4CAF50;
        }
        .btn-cancel {
            background-color: #f44336;
        }
    </style>
</head>
<body>
<h1>Add New User</h1>

<c:if test="${not empty success}">
    <div style="color:green">${success}</div>
</c:if>

<form:form method="post" action="/users/add" modelAttribute="user">
    <div class="form-group">
        <form:label path="name">Name:</form:label>
        <form:input path="name"/>
        <form:errors path="name" cssClass="error"/>
    </div>

    <div class="form-group">
        <form:label path="email">Email:</form:label>
        <form:input path="email" type="email"/>
        <form:errors path="email" cssClass="error"/>
    </div>

    <div class="form-group">
        <form:label path="age">Age:</form:label>
        <form:input path="age" type="number"/>
        <form:errors path="age" cssClass="error"/>
    </div>

    <button type="submit" class="btn btn-add">Add</button>
    <a href="<c:url value='/users'/>" class="btn btn-cancel">Cancel</a>
</form:form>
</body>
</html>