<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Account</title>
</head>
<body>
<h2>Create New Account</h2>
<a href="index.jsp">Home</a><br/><br/>

<form action="AccountServlet" method="post">
    <label>Customer ID:</label>
    <input type="number" name="customerId" required/><br/><br/>

    <label>Initial Balance:</label>
    <input type="number" name="balance" step="0.01" required/><br/><br/>

    <input type="submit" value="Create Account"/>
</form>
</body>
</html>
