<%@ page import="com.bankingapp.dao.AccountDAO,com.bankingapp.entity.Account" %>
<%@ page import="java.util.*" %>
<%
    AccountDAO adao = new AccountDAO();
    List<Account> accounts = adao.getAccountsByCustomerId(1);
%>
<html>
<head><title>Deposit/Withdraw</title></head>
<body>
<h2>Deposit / Withdraw</h2>
<form method="post" action="transactionForm.jsp">
    Select Account:
    <select name="accountId">
        <% for(Account a : accounts){ %>
        <option value="<%=a.getId()%>"><%=a.getAccountNumber()%> (Balance: <%=a.getBalance()%>)</option>
        <% } %>
    </select><br><br>
    Type:
    <select name="type">
        <option value="DEPOSIT">Deposit</option>
        <option value="WITHDRAW">Withdraw</option>
    </select><br><br>
    Amount: <input type="number" step="0.01" name="amount" required><br><br>
    <input type="submit" value="Submit">
</form>

<%
    if (request.getParameter("accountId") != null) {
        int accId = Integer.parseInt(request.getParameter("accountId"));
        String type = request.getParameter("type");
        double amount = Double.parseDouble(request.getParameter("amount"));

        com.bankingapp.service.BankingService service = new com.bankingapp.service.BankingService();
        String result = service.processTransaction(accId, type, amount);

        out.println("<p><b>" + result + "</b></p>");
    }
%>
<a href="index.jsp">Back</a>
</body>
</html>
