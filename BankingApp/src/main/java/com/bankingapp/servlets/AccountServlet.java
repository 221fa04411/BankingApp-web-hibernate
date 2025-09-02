package com.bankingapp.servlets;

import com.bankingapp.dao.AccountDAO;
import com.bankingapp.dao.CustomerDAO;
import com.bankingapp.entity.Account;
import com.bankingapp.entity.Customer;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AccountServlet extends HttpServlet {
    private AccountDAO accountDAO = new AccountDAO();
    private CustomerDAO customerDAO = new CustomerDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int customerId = Integer.parseInt(request.getParameter("customerId"));
        double balance = Double.parseDouble(request.getParameter("balance"));

        Customer customer = customerDAO.getCustomerById(customerId);

        Account account = new Account();
        account.setCustomer(customer);
        account.setBalance(balance);

        accountDAO.saveAccount(account);

        // Get updated account list
        List<Account> accounts = accountDAO.getAllAccounts();
        request.setAttribute("accounts", accounts);

        // Forward to JSP
        RequestDispatcher dispatcher = request.getRequestDispatcher("accounts.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show list of accounts
        List<Account> accounts = accountDAO.getAllAccounts();
        request.setAttribute("accounts", accounts);

        RequestDispatcher dispatcher = request.getRequestDispatcher("accounts.jsp");
        dispatcher.forward(request, response);
    }
}
