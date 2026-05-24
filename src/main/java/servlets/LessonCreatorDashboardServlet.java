package servlets;

import dao.LessonDAO;
import dao.LessonDAOImpl;
import models.Lesson;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class LessonCreatorDashboardServlet extends HttpServlet {
    private final LessonDAO lessonDAO = new LessonDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!RoleAccess.requireRole(request, response, RoleAccess.LESSON_CREATOR)) {
            return;
        }

        List<Lesson> lessons = lessonDAO.getAll();
        request.setAttribute("lessons", lessons);
        request.setAttribute("totalLessons", lessons != null ? lessons.size() : 0);
        request.getRequestDispatcher("/pages/lesson-creator-dashboard.jsp").forward(request, response);
    }
}


