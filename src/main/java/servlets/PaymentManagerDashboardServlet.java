package servlets;

import dao.PaymentDAO;
import dao.PaymentDAOImpl;
import models.Payment;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class PaymentManagerDashboardServlet extends HttpServlet {
    private final PaymentDAO paymentDAO = new PaymentDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!RoleAccess.requireRole(request, response, RoleAccess.PAYMENT_MANAGER)) {
            return;
        }

        List<Payment> payments = paymentDAO.getAll();
        request.setAttribute("payments", payments);
        request.setAttribute("totalPayments", payments != null ? payments.size() : 0);
        request.getRequestDispatcher("/pages/payment-manager-dashboard.jsp").forward(request, response);
    }
}


