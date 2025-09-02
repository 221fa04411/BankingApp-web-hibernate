<%@ page import="java.util.List,com.bankingapp.entity.Customer,com.bankingapp.entity.Account" %>
<html>
<head><title>Customers & Accounts</title></head>
<body>
<h2>Customers and Their Accounts</h2>
<a href="index.jsp">Home</a><br/><br/>

<%
    List<Customer> customers = (List<Customer>) request.getAttribute("customers");
    if (customers != null) {
        for (Customer c : customers) {
%>
        <h3><%= c.getName() %> (<%= c.getEmail() %>, Phone: <%= c.getPhone() %>)</h3>
        <ul>
        <%
            if (c.getAccounts() != null) {
                for (Account a : c.getAccounts()) {
        %>
            <li>Account No: <%= a.getAccountNumber() %> | Balance: <%= a.getBalance() %></li>
        <%
                }
            }
        %>
        </ul>
<%
        }
    } else {
%>
    <p>No customers found.</p>
<%
    }
%>
</body>
</html>
