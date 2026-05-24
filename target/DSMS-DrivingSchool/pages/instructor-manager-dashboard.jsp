<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Instructor Management Dashboard - DSMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/animations.css">
</head>
<body>
<div class="app-shell">
    <%@ include file="/includes/sidebar.jsp" %>
    <main class="main-area">
        <div class="content-header">
            <div class="page-title">
                <div style="font-size:1.6rem">👨‍🏫</div>
                <div>
                    <h1 style="margin:0">Instructor Management</h1>
                    <div class="breadcrumb">Home / Instructor Management</div>
                </div>
            </div>
        </div>

        <div class="row mt-3">
            <div class="col">
                <div class="card stat-card">
                    <h3>Total Instructors</h3>
                    <p class="text-primary">${totalInstructors}</p>
                </div>
            </div>
            <div class="col">
                <div class="card stat-card">
                    <h3>Actions</h3>
                    <p class="text-muted">Create, read, update and delete instructor records.</p>
                </div>
            </div>
        </div>

        <div class="panel mt-3">
            <div class="panel-title">Recent Instructors</div>
            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>License</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="instructor" items="${instructors}">
                        <tr>
                            <td>${instructor.id}</td>
                            <td>${instructor.firstName} ${instructor.lastName}</td>
                            <td>${instructor.email}</td>
                            <td>${instructor.licenseNumber}</td>
                            <td>
                                <a class="btn btn-small btn-primary" href="${pageContext.request.contextPath}/InstructorServlet?action=edit&id=${instructor.id}">Edit</a>
                                <a class="btn btn-small btn-danger" href="${pageContext.request.contextPath}/InstructorServlet?action=delete&id=${instructor.id}" onclick="return confirm('Delete this instructor?')">Delete</a>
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


