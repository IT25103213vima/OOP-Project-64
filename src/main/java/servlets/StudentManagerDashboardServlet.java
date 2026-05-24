package servlets;

import dao.StudentDAO;
import dao.StudentDAOImpl;
import models.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class StudentManagerDashboardServlet extends HttpServlet {
    private final StudentDAO studentDAO = new StudentDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!RoleAccess.requireRole(request, response, RoleAccess.STUDENT_MANAGER)) {
            return;
        }

        List<Student> students = studentDAO.getAll();
        request.setAttribute("students", students);
        request.setAttribute("totalStudents", students != null ? students.size() : 0);
        request.getRequestDispatcher("/pages/student-manager-dashboard.jsp").forward(request, response);
    }
}


