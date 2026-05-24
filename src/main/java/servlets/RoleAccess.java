package servlets;

import models.User;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

public final class RoleAccess {
    public static final String ADMIN = "admin";
    public static final String STUDENT = "student";
    public static final String INSTRUCTOR = "instructor";
    public static final String STUDENT_MANAGER = "student_manager";
    public static final String INSTRUCTOR_MANAGER = "instructor_manager";
    public static final String LESSON_CREATOR = "lesson_creator";
    public static final String VEHICLE_MANAGER = "vehicle_manager";
    public static final String PAYMENT_MANAGER = "payment_manager";

    private RoleAccess() {}

    public static User currentUser(HttpServletRequest request) {
        return (User) (request.getSession(false) != null ? request.getSession(false).getAttribute("user") : null);
    }

    public static boolean hasAnyRole(User user, String... allowedRoles) {
        if (user == null || user.getRole() == null) {
            return false;
        }
        Set<String> allowed = new HashSet<>(Arrays.asList(allowedRoles));
        return allowed.contains(user.getRole());
    }

    public static boolean requireRole(HttpServletRequest request, HttpServletResponse response, String... allowedRoles) throws IOException {
        User user = currentUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return false;
        }
        if (!hasAnyRole(user, allowedRoles)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
            return false;
        }
        return true;
    }

    public static String dashboardPathForRole(String role) {
        if (role == null) {
            return "/login.jsp";
        }
        switch (role.toLowerCase(Locale.ROOT)) {
            case ADMIN:
                return "/AdminDashboardServlet";
            case STUDENT:
                return "/StudentDashboardServlet";
            case INSTRUCTOR:
                return "/InstructorDashboardServlet";
            case STUDENT_MANAGER:
                return "/StudentManagerDashboardServlet";
            case INSTRUCTOR_MANAGER:
                return "/InstructorManagerDashboardServlet";
            case LESSON_CREATOR:
                return "/LessonCreatorDashboardServlet";
            case VEHICLE_MANAGER:
                return "/VehicleManagerDashboardServlet";
            case PAYMENT_MANAGER:
                return "/PaymentManagerDashboardServlet";
            default:
                return "/login.jsp";
        }
    }

    public static String displayNameForRole(String role) {
        if (role == null) {
            return "User";
        }
        switch (role.toLowerCase(Locale.ROOT)) {
            case ADMIN:
                return "Administrator";
            case STUDENT:
                return "Student";
            case INSTRUCTOR:
                return "Instructor";
            case STUDENT_MANAGER:
                return "Student Manager";
            case INSTRUCTOR_MANAGER:
                return "Instructor Manager";
            case LESSON_CREATOR:
                return "Lesson Creator";
            case VEHICLE_MANAGER:
                return "Vehicle Manager";
            case PAYMENT_MANAGER:
                return "Payment Manager";
            default:
                return role;
        }
    }

    public static boolean isDashboardPath(String uri, String... fragments) {
        if (uri == null) {
            return false;
        }
        for (String fragment : fragments) {
            if (uri.endsWith(fragment) || uri.contains(fragment)) {
                return true;
            }
        }
        return false;
    }
}

