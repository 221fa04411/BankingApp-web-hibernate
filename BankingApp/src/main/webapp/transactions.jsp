<%@ page import="java.util.List,com.bankingapp.entity.Transaction" %>
<%
    List<Transaction> txns = (List<Transaction>) request.getAttribute("transactions");
    String accountId = request.getAttribute("accountId") != null ? request.getAttribute("accountId").toString() : "";
%>
<html>
<head><title>Transactions</title></head>
<body>
<h2>Recent Transactions</h2>
<a href="index.jsp">Home</a><br/><br/>

<form action="TransactionServlet" method="get">
    <label>Account ID:</label>
    <input type="text" name="accountId" value="<%= accountId %>" required/>
    <input type="submit" value="View Transactions"/>
</form>

<%
    if (txns != null && !txns.isEmpty()) {
%>
    <h3>Transactions for Account ID: <%= accountId %></h3>
    <table border="1">
        <tr><th>Type</th><th>Amount</th><th>Timestamp</th></tr>
        <%
            for (Transaction t : txns) {
        %>
        <tr>
            <td><%= t.getType() %></td>
            <td><%= t.getAmount() %></td>
            <td><%= t.getTimestamp() %></td>
        </tr>
        <%
            }
        %>
    </table>
<%
    } else if (accountId != null && !accountId.isEmpty()) {
%>
    <p>No transactions found for Account ID: <%= accountId %></p>
<%
    }
%>
</body>
</html>
