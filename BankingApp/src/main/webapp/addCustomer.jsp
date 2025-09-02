<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Customer</title>
</head>
<body>
<h2>Add New Customer</h2>
<a href="index.jsp">Home</a><br/><br/>

<form action="CustomerServlet" method="post">
    <label>Name:</label>
    <input type="text" name="name" required/><br/><br/>

    <label>Email:</label>
    <input type="email" name="email" required/><br/><br/>

    <label>Phone:</label>
    <input type="text" name="phone" required/><br/><br/>

    <input type="submit" value="Add Customer"/>
</form>
</body>
</html>
