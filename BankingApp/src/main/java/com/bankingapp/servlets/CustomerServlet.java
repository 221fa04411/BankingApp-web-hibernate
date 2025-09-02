package com.bankingapp.servlets;

import com.bankingapp.dao.CustomerDAO;
import com.bankingapp.entity.Customer;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/CustomerServlet") // Servlet mapping via annotation
public class CustomerServlet extends HttpServlet {

    private CustomerDAO customerDAO;

    @Override
    public void init() throws ServletException {
        customerDAO = new CustomerDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read form parameters
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        // Create Customer object
        Customer customer = new Customer();
        customer.setName(name);
        customer.setEmail(email);
        customer.setPhone(phone);

        // Save customer to DB
        customerDAO.saveCustomer(customer);

        // Redirect to GET to show updated list
        response.sendRedirect(request.getContextPath() + "/CustomerServlet");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get all customers
        List<Customer> customers = customerDAO.getAllCustomers();
        request.setAttribute("customers", customers);

        // Forward to JSP
        RequestDispatcher dispatcher = request.getRequestDispatcher("customer.jsp");
        dispatcher.forward(request, response);
    }
}
