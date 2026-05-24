package servlets;

import models.User;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("[AuthFilter] initialized");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        String uri = httpRequest.getRequestURI();

        // Allow access to login and index pages
        if (uri.endsWith("login.jsp") || uri.endsWith("index.jsp") || uri.endsWith("index.html")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = httpRequest.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);
        if (user == null) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
            return;
        }

        String requiredRole = requiredRoleForUri(uri);
        if (requiredRole != null && !requiredRole.equals(user.getRole())) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
            return;
        }

        chain.doFilter(request, response);
    }

    private String requiredRoleForUri(String uri) {
        if (uri == null) {
            return null;
        }

        if (RoleAccess.isDashboardPath(uri, "AdminDashboardServlet", "adminDashboard.jsp", "pages/admin-dashboard.jsp")) {
            return RoleAccess.ADMIN;
        }
        if (RoleAccess.isDashboardPath(uri, "StudentDashboardServlet", "studentDashboard.jsp", "student-dashboard.jsp", "pages/student-dashboard.jsp")) {
            return RoleAccess.STUDENT;
        }
        if (RoleAccess.isDashboardPath(uri, "InstructorDashboardServlet", "instructorDashboard.jsp", "instructor-dashboard.jsp", "pages/instructor-dashboard.jsp")) {
            return RoleAccess.INSTRUCTOR;
        }
        if (RoleAccess.isDashboardPath(uri, "StudentManagerDashboardServlet", "student-manager-dashboard.jsp")) {
            return RoleAccess.STUDENT_MANAGER;
        }
        if (RoleAccess.isDashboardPath(uri, "InstructorManagerDashboardServlet", "instructor-manager-dashboard.jsp")) {
            return RoleAccess.INSTRUCTOR_MANAGER;
        }
        if (RoleAccess.isDashboardPath(uri, "LessonCreatorDashboardServlet", "lesson-creator-dashboard.jsp")) {
            return RoleAccess.LESSON_CREATOR;
        }
        if (RoleAccess.isDashboardPath(uri, "VehicleManagerDashboardServlet", "vehicle-manager-dashboard.jsp")) {
            return RoleAccess.VEHICLE_MANAGER;
        }
        if (RoleAccess.isDashboardPath(uri, "PaymentManagerDashboardServlet", "payment-manager-dashboard.jsp")) {
            return RoleAccess.PAYMENT_MANAGER;
        }

        if (RoleAccess.isDashboardPath(uri, "/StudentServlet", "/admin/students.jsp", "/admin/addStudent.jsp", "/admin/editStudent.jsp")) {
            return RoleAccess.STUDENT_MANAGER;
        }
        if (RoleAccess.isDashboardPath(uri, "/InstructorServlet", "/admin/instructors.jsp", "/admin/addInstructor.jsp", "/admin/editInstructor.jsp")) {
            return RoleAccess.INSTRUCTOR_MANAGER;
        }
        if (RoleAccess.isDashboardPath(uri, "/LessonServlet", "/admin/lessons.jsp", "/admin/addLesson.jsp", "/admin/editLesson.jsp")) {
            return RoleAccess.LESSON_CREATOR;
        }
        if (RoleAccess.isDashboardPath(uri, "/VehicleServlet", "/admin/vehicles.jsp", "/admin/addVehicle.jsp", "/admin/editVehicle.jsp")) {
            return RoleAccess.VEHICLE_MANAGER;
        }
        if (RoleAccess.isDashboardPath(uri, "/PaymentServlet", "/admin/payments.jsp", "/admin/addPayment.jsp", "/admin/editPayment.jsp")) {
            return RoleAccess.PAYMENT_MANAGER;
        }

        return null;
    }

    @Override
    public void destroy() {
        System.out.println("[AuthFilter] destroyed");
    }
}
