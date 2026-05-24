<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management Dashboard - DSMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/animations.css">
</head>
<body>
<div class="app-shell">
    <%@ include file="/includes/sidebar.jsp" %>
    <main class="main-area">
        <div class="content-header">
            <div class="page-title">
                <div style="font-size:1.6rem">👨‍🎓</div>
                <div>
                    <h1 style="margin:0">Student Management</h1>
                    <div class="breadcrumb">Home / Student Management</div>
                </div>
            </div>
        </div>

        <div class="row mt-3">
            <div class="col">
                <div class="card stat-card">
                    <h3>Total Students</h3>
                    <p class="text-primary">${totalStudents}</p>
                </div>
            </div>
            <div class="col">
                <div class="card stat-card">
                    <h3>Actions</h3>
                    <p class="text-muted">Create, read, update and delete student records.</p>
                </div>
            </div>
        </div>

        <div class="panel mt-3">
            <div class="panel-title">Recent Students</div>
            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="student" items="${students}">
                        <tr>
                            <td>${student.id}</td>
                            <td>${student.firstName} ${student.lastName}</td>
                            <td>${student.email}</td>
                            <td>${student.phone}</td>
                            <td>
                                <a class="btn btn-small btn-primary" href="${pageContext.request.contextPath}/StudentServlet?action=edit&id=${student.id}">Edit</a>
                                <a class="btn btn-small btn-danger" href="${pageContext.request.contextPath}/StudentServlet?action=delete&id=${student.id}" onclick="return confirm('Delete this student?')">Delete</a>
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


