package servlets;

import dao.InstructorDAO;
import dao.InstructorDAOImpl;
import models.Instructor;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class InstructorManagerDashboardServlet extends HttpServlet {
    private final InstructorDAO instructorDAO = new InstructorDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!RoleAccess.requireRole(request, response, RoleAccess.INSTRUCTOR_MANAGER)) {
            return;
        }

        List<Instructor> instructors = instructorDAO.getAll();
        request.setAttribute("instructors", instructors);
        request.setAttribute("totalInstructors", instructors != null ? instructors.size() : 0);
        request.getRequestDispatcher("/pages/instructor-manager-dashboard.jsp").forward(request, response);
    }
}


