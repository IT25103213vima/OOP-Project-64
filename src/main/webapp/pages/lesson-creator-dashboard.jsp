<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lesson Creator Dashboard - DSMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/animations.css">
</head>
<body>
<div class="app-shell">
    <%@ include file="/includes/sidebar.jsp" %>
    <main class="main-area">
        <div class="content-header">
            <div class="page-title">
                <div style="font-size:1.6rem">📚</div>
                <div>
                    <h1 style="margin:0">Lesson Creator</h1>
                    <div class="breadcrumb">Home / Lesson Creator</div>
                </div>
            </div>
        </div>

        <div class="row mt-3">
            <div class="col">
                <div class="card stat-card">
                    <h3>Total Lessons</h3>
                    <p class="text-primary">${totalLessons}</p>
                </div>
            </div>
            <div class="col">
                <div class="card stat-card">
                    <h3>Actions</h3>
                    <p class="text-muted">Create, read, update and delete lesson records.</p>
                </div>
            </div>
        </div>

        <div class="panel mt-3">
            <div class="panel-title">Recent Lessons</div>
            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student ID</th>
                        <th>Instructor ID</th>
                        <th>Vehicle ID</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="lesson" items="${lessons}">
                        <tr>
                            <td>${lesson.id}</td>
                            <td>${lesson.studentId}</td>
                            <td>${lesson.instructorId}</td>
                            <td>${lesson.vehicleId}</td>
                            <td>${lesson.lessonDate}</td>
                            <td>${lesson.status}</td>
                            <td>
                                <a class="btn btn-small btn-primary" href="${pageContext.request.contextPath}/LessonServlet?action=edit&id=${lesson.id}">Edit</a>
                                <a class="btn btn-small btn-danger" href="${pageContext.request.contextPath}/LessonServlet?action=delete&id=${lesson.id}" onclick="return confirm('Delete this lesson?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>
</body>
</html>


