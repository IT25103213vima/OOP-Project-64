<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - DSMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/animations.css">
</head>
<body>
    <div class="app-shell">
        <%@ include file="/includes/sidebar.jsp" %>
        <main class="main-area">
            <div class="content-header">
                <div class="page-title">
                    <div style="font-size:1.6rem">📊</div>
                    <div>
                        <h1 style="margin:0">Admin Dashboard</h1>
                        <div class="breadcrumb">Home / Admin</div>
                    </div>
                </div>
            </div>

            <div class="panel">
                <div class="panel-title">Welcome, Administrator! 👔</div>
                <p class="text-muted">Use this dashboard to open the separated role dashboards.</p>
                <div style="height:10px"></div>
                <!-- Admin quick links removed from dashboard header; use sidebar to access management sections -->
                <p class="text-muted" style="margin-top:0.5rem">Use the sidebar (Manage Accounts / relevant dashboards) to access management screens.</p>
            </div>

            <div class="row mt-3">
                <div class="col">
                    <div class="card stat-card">
                        <h3>Quick Stats</h3>
                        <p class="text-muted">Each role dashboard has its own create, read, update and delete screens.</p>
                    </div>
                </div>
                <div class="col">
                    <div class="card stat-card">
                        <h3>Total Students</h3>
                        <p class="text-primary">${totalStudents}</p>
                    </div>
                </div>
                <div class="col">
                    <div class="card stat-card">
                        <h3>Total Instructors</h3>
                        <p class="text-primary">${totalInstructors}</p>
                    </div>
                </div>
                <div class="col">
                    <div class="card stat-card">
                        <h3>Total Lessons</h3>
                        <p class="text-primary">${totalLessons}</p>
                    </div>
                </div>
                <div class="col">
                    <div class="card stat-card">
                        <h3>Total Vehicles</h3>
                        <p class="text-primary">${totalVehicles}</p>
                    </div>
                </div>
                <div class="col">
                    <div class="card stat-card">
                        <h3>Total Payments</h3>
                        <p class="text-primary">${totalPayments}</p>
                    </div>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
