<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit User</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
</head>
<body>
<div class="app-shell">
    <%@ include file="/includes/sidebar.jsp" %>
    <main class="main-area">
        <div class="container">
            <h1>Edit User</h1>
            <c:if test="${not empty error}">
                <div class="error">${error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/AdminUserServlet" method="post">
                <input type="hidden" name="action" value="update"/>
                <input type="hidden" name="id" value="${user.id}"/>
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" value="${user.username}" required/>
                </div>
                <div class="form-group">
                    <label>New Password (leave blank to keep current)</label>
                    <input type="password" name="password" />
                </div>
                <div class="form-group">
                    <label>Role</label>
                    <select name="role" required>
                        <c:forEach var="r" items="${roles}">
                            <option value="${r}" <c:if test="${r == user.role}">selected</c:if>>${r}</option>
                        </c:forEach>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary">Save</button>
            </form>
        </div>
    </main>
</div>
</body>
</html>

