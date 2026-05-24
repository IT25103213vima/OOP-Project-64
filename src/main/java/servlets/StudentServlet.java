package servlets;

import dao.StudentDAO;
import dao.StudentDAOImpl;
import dao.UserDAO;
import dao.UserDAOImpl;
import models.Student;
import models.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

public class StudentServlet extends HttpServlet {
    private final StudentDAO studentDAO = new StudentDAOImpl();
    private final UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!RoleAccess.requireRole(request, response, RoleAccess.STUDENT_MANAGER)) {
            return;
        }
        String action = request.getParameter("action");
        if ("list".equals(action) || action == null) {
            List<Student> students = studentDAO.getAll();
            request.setAttribute("students", students);
            request.getRequestDispatcher("/admin/students.jsp").forward(request, response);
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Student student = studentDAO.read(id);
            User user = userDAO.read(student.getUserId());
            request.setAttribute("student", student);
            request.setAttribute("user", user);
            request.getRequestDispatcher("/admin/editStudent.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Student student = studentDAO.read(id);
            if (student != null) {
                // Read the linked user and only delete if the role is actually 'student'
                User linkedUser = userDAO.read(student.getUserId());
                if (linkedUser != null) {
                    if ("student".equalsIgnoreCase(linkedUser.getRole())) {
                        userDAO.delete(linkedUser.getId());
                    } else {
                        // Safety: do not delete users of other roles
                        System.err.println("[StudentServlet] Skipped deleting user id=" + linkedUser.getId() + " because role=" + linkedUser.getRole());
                    }
                }
            }
            studentDAO.delete(id);
            response.sendRedirect(request.getContextPath() + "/StudentServlet?action=list");
        } else if ("add".equals(action)) {
            request.getRequestDispatcher("/admin/addStudent.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (!RoleAccess.requireRole(request, response, RoleAccess.STUDENT_MANAGER)) {
            return;
        }
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            // Create user first
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            User user = new User(0, username, password, "student");
            userDAO.create(user);
            // user.getId() is already set by create() method

            // Create student
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            Date dob = Date.valueOf(request.getParameter("dob"));
            Date enrollment = new Date(System.currentTimeMillis());

            Student student = new Student(0, user.getId(), firstName, lastName, email, phone, address, dob, enrollment);
            studentDAO.create(student);
            response.sendRedirect(request.getContextPath() + "/StudentServlet?action=list");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Student student = studentDAO.read(id);
            student.setFirstName(request.getParameter("firstName"));
            student.setLastName(request.getParameter("lastName"));
            student.setEmail(request.getParameter("email"));
            student.setPhone(request.getParameter("phone"));
            student.setAddress(request.getParameter("address"));
            student.setDateOfBirth(Date.valueOf(request.getParameter("dob")));
            studentDAO.update(student);
            
            // Update password if provided
            String newPassword = request.getParameter("password");
            if (newPassword != null && !newPassword.isEmpty()) {
                User user = userDAO.read(student.getUserId());
                user.setPassword(newPassword);
                userDAO.update(user);
            }
            
            response.sendRedirect("StudentServlet?action=list");
        }
    }
}
