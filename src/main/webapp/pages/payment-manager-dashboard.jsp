<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Management Dashboard - DSMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/animations.css">
</head>
<body>
<div class="app-shell">
    <%@ include file="/includes/sidebar.jsp" %>
    <main class="main-area">
        <div class="content-header">
            <div class="page-title">
                <div style="font-size:1.6rem">💳</div>
                <div>
                    <h1 style="margin:0">Payment Management</h1>
                    <div class="breadcrumb">Home / Payment Management</div>
                </div>
            </div>
        </div>

        <div class="row mt-3">
            <div class="col">
                <div class="card stat-card">
                    <h3>Total Payments</h3>
                    <p class="text-primary">${totalPayments}</p>
                </div>
            </div>
            <div class="col">
                <div class="card stat-card">
                    <h3>Actions</h3>
                    <p class="text-muted">Create, read, update and delete payment records.</p>
                </div>
            </div>
        </div>

        <div class="panel mt-3">
            <div class="panel-title">Recent Payments</div>
            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student ID</th>
                        <th>Amount</th>
                        <th>Date</th>
                        <th>Method</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="payment" items="${payments}">
                        <tr>
                            <td>${payment.id}</td>
                            <td>${payment.studentId}</td>
                            <td>LKR ${payment.amount}</td>
                            <td>${payment.paymentDate}</td>
                            <td>${payment.paymentMethod}</td>
                            <td>
                                <a class="btn btn-small btn-primary" href="${pageContext.request.contextPath}/PaymentServlet?action=edit&id=${payment.id}">Edit</a>
                                <a class="btn btn-small btn-danger" href="${pageContext.request.contextPath}/PaymentServlet?action=delete&id=${payment.id}" onclick="return confirm('Delete this payment?')">Delete</a>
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


