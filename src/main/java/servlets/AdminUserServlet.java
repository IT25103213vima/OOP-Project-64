package servlets;

import dao.UserDAO;
import dao.UserDAOImpl;
import models.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

public class AdminUserServlet extends HttpServlet {
	private final UserDAO userDAO = new UserDAOImpl();
	// roles admin can create as new manager accounts
	private static final List<String> CREATABLE_ROLES = Arrays.asList(
			RoleAccess.STUDENT_MANAGER,
			RoleAccess.INSTRUCTOR_MANAGER,
			RoleAccess.LESSON_CREATOR,
			RoleAccess.VEHICLE_MANAGER,
			RoleAccess.PAYMENT_MANAGER
	);
	// roles admin can still view/edit in the account list
	private static final List<String> MANAGEABLE_ROLES = Arrays.asList(
			RoleAccess.ADMIN,
			RoleAccess.STUDENT_MANAGER,
			RoleAccess.INSTRUCTOR_MANAGER,
			RoleAccess.LESSON_CREATOR,
			RoleAccess.VEHICLE_MANAGER,
			RoleAccess.PAYMENT_MANAGER
	);

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		if (!RoleAccess.requireRole(request, response, RoleAccess.ADMIN)) return;

		String action = request.getParameter("action");
		if (action == null || "list".equals(action)) {
			// show only manageable roles
			List<User> all = userDAO.getAll();
			List<User> filtered = new java.util.ArrayList<>();
			for (User u : all) {
				if (MANAGEABLE_ROLES.contains(u.getRole())) {
					filtered.add(u);
				}
			}
			request.setAttribute("users", filtered);
			request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
		} else if ("add".equals(action)) {
			request.setAttribute("roles", CREATABLE_ROLES);
			request.getRequestDispatcher("/admin/addUser.jsp").forward(request, response);
		} else if ("edit".equals(action)) {
			int id = Integer.parseInt(request.getParameter("id"));
			User u = userDAO.read(id);
			request.setAttribute("user", u);
			request.setAttribute("roles", MANAGEABLE_ROLES);
			request.getRequestDispatcher("/admin/editUser.jsp").forward(request, response);
		} else if ("delete".equals(action)) {
			int id = Integer.parseInt(request.getParameter("id"));
			// prevent deleting yourself
			User current = RoleAccess.currentUser(request);
			if (current != null && current.getId() == id) {
				request.setAttribute("error", "You cannot delete your own account.");
				doGet(request, response);
				return;
			}
			userDAO.delete(id);
			response.sendRedirect(request.getContextPath() + "/AdminUserServlet?action=list");
		} else {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action");
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
		if (!RoleAccess.requireRole(request, response, RoleAccess.ADMIN)) return;

		String action = request.getParameter("action");
		if ("add".equals(action)) {
			String username = request.getParameter("username");
			String password = request.getParameter("password");
			String role = request.getParameter("role");
			if (!CREATABLE_ROLES.contains(role)) {
				request.setAttribute("error", "Invalid role selected");
				request.setAttribute("roles", CREATABLE_ROLES);
				request.getRequestDispatcher("/admin/addUser.jsp").forward(request, response);
				return;
			}
			User user = new User(0, username, password, role);
			userDAO.create(user);
			response.sendRedirect(request.getContextPath() + "/AdminUserServlet?action=list");
		} else if ("update".equals(action)) {
			int id = Integer.parseInt(request.getParameter("id"));
			User user = userDAO.read(id);
			if (user == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
				return;
			}
			String username = request.getParameter("username");
			String password = request.getParameter("password");
			String role = request.getParameter("role");
			if (!MANAGEABLE_ROLES.contains(role)) {
				request.setAttribute("error", "Invalid role selected");
				request.setAttribute("user", user);
				request.setAttribute("roles", MANAGEABLE_ROLES);
				request.getRequestDispatcher("/admin/editUser.jsp").forward(request, response);
				return;
			}
			user.setUsername(username);
			if (password != null && !password.isEmpty()) {
				user.setPassword(password);
			}
			user.setRole(role);
			userDAO.update(user);
			response.sendRedirect(request.getContextPath() + "/AdminUserServlet?action=list");
		} else {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action");
		}
	}
}

