<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit User</title>
    <style>
        .error { color: red; }
        .btn {
            padding: 5px 15px;
            margin-right: 10px;
            text-decoration: none;
            color: white;
            border-radius: 3px;
            border: none;
            cursor: pointer;
        }
        .btn-update { background-color: #4CAF50; }
        .btn-cancel { background-color: #f44336; }
    </style>
</head>
<body>
<h1>Edit User</h1>

<form:form method="post" modelAttribute="user">
    <form:hidden path="id"/>

    <div>
        <form:label path="name">Name:</form:label>
        <form:input path="name"/>
        <form:errors path="name" cssClass="error"/>
    </div>

    <div>
        <form:label path="email">Email:</form:label>
        <form:input path="email" type="email"/>
        <form:errors path="email" cssClass="error"/>
    </div>

    <div>
        <form:label path="age">Age:</form:label>
        <form:input path="age" type="number"/>
        <form:errors path="age" cssClass="error"/>
    </div>

    <button type="submit" class="btn btn-update">Update</button>
    <a href="${pageContext.request.contextPath}/users" class="btn btn-cancel">Cancel</a>
</form:form>
</body>
</html>