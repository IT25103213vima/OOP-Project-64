package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import dao.InstructorDAOImpl;
import dao.StudentDAOImpl;
import dao.LessonDAOImpl;
import dao.PaymentDAOImpl;
import dao.VehicleDAOImpl;
import java.util.List;

public class AdminDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // compute quick stats using DAOs
        try {
            StudentDAOImpl studentDAO = new StudentDAOImpl();
            InstructorDAOImpl instructorDAO = new InstructorDAOImpl();
            LessonDAOImpl lessonDAO = new LessonDAOImpl();
            PaymentDAOImpl paymentDAO = new PaymentDAOImpl();
            VehicleDAOImpl vehicleDAO = new VehicleDAOImpl();
            List<?> students = studentDAO.getAll();
            List<?> instructors = instructorDAO.getAll();
            List<?> lessons = lessonDAO.getAll();
            List<?> payments = paymentDAO.getAll();
            List<?> vehicles = vehicleDAO.getAll();
            int totalStudents = students != null ? students.size() : 0;
            int totalInstructors = instructors != null ? instructors.size() : 0;
            int totalLessons = lessons != null ? lessons.size() : 0;
            int totalPayments = payments != null ? payments.size() : 0;
            int totalVehicles = vehicles != null ? vehicles.size() : 0;
            request.setAttribute("totalStudents", totalStudents);
            request.setAttribute("totalInstructors", totalInstructors);
            request.setAttribute("totalLessons", totalLessons);
            request.setAttribute("totalPayments", totalPayments);
            request.setAttribute("totalVehicles", totalVehicles);
        } catch (Exception e) {
            // log and continue with zeros
            System.out.println("[AdminDashboardServlet] error computing stats: " + e.getMessage());
            request.setAttribute("totalStudents", 0);
            request.setAttribute("totalInstructors", 0);
            request.setAttribute("totalLessons", 0);
            request.setAttribute("totalPayments", 0);
            request.setAttribute("totalVehicles", 0);
        }
        request.getRequestDispatcher("/adminDashboard.jsp").forward(request, response);
    }
}
