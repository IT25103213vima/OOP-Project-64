<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vehicle Management Dashboard - DSMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/animations.css">
</head>
<body>
<div class="app-shell">
    <%@ include file="/includes/sidebar.jsp" %>
    <main class="main-area">
        <div class="content-header">
            <div class="page-title">
                <div style="font-size:1.6rem">🚗</div>
                <div>
                    <h1 style="margin:0">Vehicle Management</h1>
                    <div class="breadcrumb">Home / Vehicle Management</div>
                </div>
            </div>
        </div>

        <div class="row mt-3">
            <div class="col">
                <div class="card stat-card">
                    <h3>Total Vehicles</h3>
                    <p class="text-primary">${totalVehicles}</p>
                </div>
            </div>
            <div class="col">
                <div class="card stat-card">
                    <h3>Actions</h3>
                    <p class="text-muted">Create, read, update and delete vehicle records.</p>
                </div>
            </div>
        </div>

        <div class="panel mt-3">
            <div class="panel-title">Recent Vehicles</div>
            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Model</th>
                        <th>Year</th>
                        <th>Plate</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="vehicle" items="${vehicles}">
                        <tr>
                            <td>${vehicle.id}</td>
                            <td>${vehicle.vehicleName}</td>
                            <td>${vehicle.model}</td>
                            <td>${vehicle.year}</td>
                            <td>${vehicle.licensePlate}</td>
                            <td>${vehicle.status}</td>
                            <td>
                                <a class="btn btn-small btn-primary" href="${pageContext.request.contextPath}/VehicleServlet?action=edit&id=${vehicle.id}">Edit</a>
                                <a class="btn btn-small btn-danger" href="${pageContext.request.contextPath}/VehicleServlet?action=delete&id=${vehicle.id}" onclick="return confirm('Delete this vehicle?')">Delete</a>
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


