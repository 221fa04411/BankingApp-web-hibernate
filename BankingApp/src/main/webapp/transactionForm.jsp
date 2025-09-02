<%@ page import="java.util.List,com.bankingapp.entity.Account" %>
<%
    List<Account> accounts = (List<Account>) request.getAttribute("accounts");
    String message = request.getAttribute("message") != null ? request.getAttribute("message").toString() : "";
%>
<html>
<head>
    <title>Deposit / Withdraw</title>
</head>
<body>
<h2>Deposit / Withdraw</h2>
<a href="index.jsp">Home</a><br/><br/>

<!-- Step 1: Enter Customer ID -->
<% if (accounts == null) { %>
    <form method="get" action="TransactionAccountsServlet">
        <label>Enter Customer ID:</label>
        <input type="number" name="customerId" required/>
        <input type="submit" value="Show Accounts"/>
    </form>
<% } else { %>

    <% if (!message.isEmpty()) { %>
        <p><b><%= message %></b></p>
    <% } %>

    <form method="post" action="TransactionServlet">
        <label>Select Account:</label>
        <select name="accountId">
            <% for(Account a : accounts) { %>
                <option value="<%=a.getId()%>">
                    <%=a.getAccountNumber()%> (Balance: <%=a.getBalance()%>)
                </option>
            <% } %>
        </select><br><br>

        <label>Type:</label>
        <select name="type">
            <option value="DEPOSIT">Deposit</option>
            <option value="WITHDRAW">Withdraw</option>
        </select><br><br>

        <label>Amount:</label>
        <input type="number" step="0.01" name="amount" required/><br><br>

        <input type="submit" value="Submit"/>
    </form>
<% } %>
</body>
</html>
