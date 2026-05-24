<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Manage Users - Admin - DSMS</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
</head>
<body>
<div class="app-shell">
	<%@ include file="/includes/sidebar.jsp" %>
	<main class="main-area">
		<div class="container">
			<div class="d-flex justify-content-between align-items-center mb-4">
				<h1>👥 User Accounts</h1>
				<a href="${pageContext.request.contextPath}/AdminUserServlet?action=add" class="btn btn-success">+ Create Manager</a>
			</div>

			<div class="table-container">
				<table>
					<thead>
					<tr>
						<th>ID</th>
						<th>Username</th>
						<th>Role</th>
						<th>Actions</th>
					</tr>
					</thead>
					<tbody>
					<c:forEach var="u" items="${users}">
						<tr>
							<td><strong>${u.id}</strong></td>
							<td>${u.username}</td>
							<td>${u.role}</td>
							<td>
								<a href="${pageContext.request.contextPath}/AdminUserServlet?action=edit&id=${u.id}" class="action-btn edit-btn">Edit</a>
								<a href="${pageContext.request.contextPath}/AdminUserServlet?action=delete&id=${u.id}" class="action-btn delete-btn">Delete</a>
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

