package servlets;

import dao.LessonDAO;
import dao.LessonDAOImpl;
import dao.PaymentDAO;
import dao.PaymentDAOImpl;
import dao.InstructorDAO;
import dao.InstructorDAOImpl;
import dao.VehicleDAO;
import dao.VehicleDAOImpl;
import dao.StudentDAO;
import dao.StudentDAOImpl;
import models.Lesson;
import models.Payment;
import models.Instructor;
import models.Student;
import models.User;
import models.Vehicle;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

public class StudentDashboardServlet extends HttpServlet {
    private final StudentDAO studentDAO = new StudentDAOImpl();
    private final LessonDAO lessonDAO = new LessonDAOImpl();
    private final PaymentDAO paymentDAO = new PaymentDAOImpl();
    private final InstructorDAO instructorDAO = new InstructorDAOImpl();
    private final VehicleDAO vehicleDAO = new VehicleDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);
        if (user == null || !RoleAccess.STUDENT.equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Student student = studentDAO.findByUserId(user.getId());
        if (student == null) {
            request.setAttribute("lessons", Collections.emptyList());
            request.setAttribute("payments", Collections.emptyList());
            request.setAttribute("instructors", instructorDAO.getAll());
            request.setAttribute("vehicles", vehicleDAO.getAll());
            request.setAttribute("error", "No student profile exists for this account yet.");
            request.getRequestDispatcher("/studentDashboard.jsp").forward(request, response);
            return;
        }

        List<Lesson> lessons = lessonDAO.getByStudentId(student.getId());
        List<Payment> payments = paymentDAO.getByStudentId(student.getId());
        List<Instructor> instructors = instructorDAO.getAll();
        List<Vehicle> vehicles = vehicleDAO.getAll();

        request.setAttribute("lessons", lessons);
        request.setAttribute("payments", payments);
        request.setAttribute("instructors", instructors);
        request.setAttribute("vehicles", vehicles);
        request.getRequestDispatcher("/studentDashboard.jsp").forward(request, response);
    }
}
