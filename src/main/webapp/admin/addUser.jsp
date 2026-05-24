<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Manager Account</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
</head>
<body>
<div class="app-shell">
    <%@ include file="/includes/sidebar.jsp" %>
    <main class="main-area">
        <div class="container">
            <h1>Create Manager Account</h1>
            <c:if test="${not empty requestScope.error}">
                <div class="error">${requestScope.error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/AdminUserServlet" method="post" autocomplete="off">
                <input type="hidden" name="action" value="add"/>
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required autocomplete="off" autocapitalize="off" spellcheck="false"/>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required autocomplete="new-password"/>
                </div>
                <div class="form-group">
                    <label for="role">Role</label>
                    <select id="role" name="role" required autocomplete="off">
                        <c:forEach var="r" items="${requestScope.roles}">
                            <option value="${r}">${r}</option>
                        </c:forEach>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary">Create</button>
            </form>
        </div>
    </main>
</div>
</body>
</html>

