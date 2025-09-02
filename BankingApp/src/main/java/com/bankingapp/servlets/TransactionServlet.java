package com.bankingapp.servlets;

import com.bankingapp.dao.AccountDAO;
import com.bankingapp.dao.TransactionDAO;
import com.bankingapp.entity.Account;
import com.bankingapp.entity.Transaction;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Date;
import java.util.List;

public class TransactionServlet extends HttpServlet {
    private TransactionDAO transactionDAO = new TransactionDAO();
    private AccountDAO accountDAO = new AccountDAO();

    // Handle deposit/withdraw
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int accountId = Integer.parseInt(request.getParameter("accountId"));
        String type = request.getParameter("type");
        double amount = Double.parseDouble(request.getParameter("amount"));

        Account account = accountDAO.getAccountById(accountId);

        String message = "";

        if ("DEPOSIT".equalsIgnoreCase(type)) {
            account.setBalance(account.getBalance() + amount);
            message = "Deposit successful!";
        } else if ("WITHDRAW".equalsIgnoreCase(type)) {
            if (account.getBalance() >= amount) {
                account.setBalance(account.getBalance() - amount);
                message = "Withdrawal successful!";
            } else {
                message = "Insufficient balance!";
            }
        }

        Transaction txn = new Transaction();
        txn.setAccount(account);
        txn.setType(type.toUpperCase());
        txn.setAmount(amount);
        txn.setTimestamp(new Date());

        transactionDAO.saveTransaction(txn);
        accountDAO.updateAccount(account);

        request.setAttribute("message", message);
        request.setAttribute("accountId", accountId);

        // Forward back to transaction form with message
        RequestDispatcher dispatcher = request.getRequestDispatcher("transactionForm.jsp");
        dispatcher.forward(request, response);
    }

    // Handle viewing transactions
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int accountId = Integer.parseInt(request.getParameter("accountId"));
        List<Transaction> txns = transactionDAO.getTransactionsByAccountId(accountId);

        request.setAttribute("transactions", txns);
        request.setAttribute("accountId", accountId);

        RequestDispatcher dispatcher = request.getRequestDispatcher("transactions.jsp");
        dispatcher.forward(request, response);
    }
}
