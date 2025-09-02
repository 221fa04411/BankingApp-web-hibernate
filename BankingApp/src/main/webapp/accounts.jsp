<%@ page import="java.util.List,com.bankingapp.entity.Account" %>
<html>
<head><title>Customer Accounts</title></head>
<body>
<h2>Accounts</h2>
<a href="index.jsp">Home</a><br/><br/>

<form action="AccountServlet" method="post">
    <label>Customer ID:</label>
    <input type="text" name="customerId" required/><br/>
    <label>Initial Balance:</label>
    <input type="number" name="balance" step="0.01" required/><br/>
    <input type="submit" value="Create Account"/>
</form>

<br/>
<%
    List<Account> accounts = (List<Account>) request.getAttribute("accounts");
    if (accounts != null) {
%>
    <h3>All Accounts</h3>
    <ul>
    <%
        for (Account a : accounts) {
    %>
        <li>Account No: <%= a.getAccountNumber() %> | Balance: <%= a.getBalance() %></li>
    <%
        }
    %>
    </ul>
<%
    }
%>
</body>
</html>
