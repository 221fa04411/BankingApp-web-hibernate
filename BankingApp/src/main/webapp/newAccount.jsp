<html>
<head><title>Create New Account</title></head>
<body>
<h2>Create New Account</h2>
<a href="index.jsp">Home</a><br/><br/>

<form action="NewAccountServlet" method="post">
    <label>Customer ID:</label>
    <input type="text" name="customerId" required/><br/>
    <label>Initial Balance:</label>
    <input type="number" name="balance" step="0.01" required/><br/>
    <input type="submit" value="Create Account"/>
</form>
</body>
</html>
