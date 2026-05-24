<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<aside class="sidebar">
    <div class="brand">
        <img src="${pageContext.request.contextPath}/CSS/logo.png" alt="logo" onerror="this.style.display='none'">
        <h3>Driving School<br><small style="font-weight:400;opacity:0.9">Management</small></h3>
    </div>

    <div class="profile">
        <img src="${pageContext.request.contextPath}/data/avatar.png" alt="avatar" onerror="this.style.display='none'">
        <div>
            <div class="name">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">${sessionScope.user.username}</c:when>
                    <c:otherwise>User</c:otherwise>
                </c:choose>
            </div>
            <div style="font-size:0.85rem;opacity:0.85">
                <c:choose>
                    <c:when test="${sessionScope.user.role == 'admin'}">Administrator</c:when>
                    <c:when test="${sessionScope.user.role == 'student'}">Student</c:when>
                    <c:when test="${sessionScope.user.role == 'instructor'}">Instructor</c:when>
                    <c:when test="${sessionScope.user.role == 'student_manager'}">Student Manager</c:when>
                    <c:when test="${sessionScope.user.role == 'instructor_manager'}">Instructor Manager</c:when>
                    <c:when test="${sessionScope.user.role == 'lesson_creator'}">Lesson Creator</c:when>
                    <c:when test="${sessionScope.user.role == 'vehicle_manager'}">Vehicle Manager</c:when>
                    <c:when test="${sessionScope.user.role == 'payment_manager'}">Payment Manager</c:when>
                    <c:otherwise>User</c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <nav class="sidebar-nav">
        <c:choose>
            <c:when test="${sessionScope.user.role == 'admin'}">
                <a href="${pageContext.request.contextPath}/AdminDashboardServlet"><span class="label">Dashboard</span></a>
                <div class="sep"></div>
                <!-- Admin only: Manage Accounts link. Other management dashboards are accessible via Manage Accounts if needed. -->
                <a href="${pageContext.request.contextPath}/AdminUserServlet?action=list"><span class="label">Manage Accounts</span></a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'student'}">
                <a href="${pageContext.request.contextPath}/StudentDashboardServlet"><span class="label">Dashboard</span></a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'instructor'}">
                <a href="${pageContext.request.contextPath}/InstructorDashboardServlet"><span class="label">Dashboard</span></a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'student_manager'}">
                <a href="${pageContext.request.contextPath}/StudentManagerDashboardServlet"><span class="label">Dashboard</span></a>
                <div class="sep"></div>
                <a href="${pageContext.request.contextPath}/StudentServlet?action=list"><span class="label">Students</span></a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'instructor_manager'}">
                <a href="${pageContext.request.contextPath}/InstructorManagerDashboardServlet"><span class="label">Dashboard</span></a>
                <div class="sep"></div>
                <a href="${pageContext.request.contextPath}/InstructorServlet?action=list"><span class="label">Instructors</span></a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'lesson_creator'}">
                <a href="${pageContext.request.contextPath}/LessonCreatorDashboardServlet"><span class="label">Dashboard</span></a>
                <div class="sep"></div>
                <a href="${pageContext.request.contextPath}/LessonServlet?action=list"><span class="label">Lessons</span></a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'vehicle_manager'}">
                <a href="${pageContext.request.contextPath}/VehicleManagerDashboardServlet"><span class="label">Dashboard</span></a>
                <div class="sep"></div>
                <a href="${pageContext.request.contextPath}/VehicleServlet?action=list"><span class="label">Vehicles</span></a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'payment_manager'}">
                <a href="${pageContext.request.contextPath}/PaymentManagerDashboardServlet"><span class="label">Dashboard</span></a>
                <div class="sep"></div>
                <a href="${pageContext.request.contextPath}/PaymentServlet?action=list"><span class="label">Payments</span></a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/login.jsp"><span class="label">Login</span></a>
            </c:otherwise>
        </c:choose>
    </nav>

    <div style="margin-top:auto">
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn" style="display:block;text-align:center">Logout</a>
    </div>

    <script>
        // highlight current sidebar link
        (function(){
            try{
                const links = document.querySelectorAll('.sidebar-nav a');
                const path = window.location.pathname.replace(/\/+/g, '/');
                links.forEach(a => {
                    // compare only path and servlet name
                    const href = a.getAttribute('href');
                    if(!href) return;
                    const url = new URL(href, window.location.origin);
                    if(path.indexOf(url.pathname) !== -1){
                        a.classList.add('active');
                    }
                });
            }catch(e){console.error(e)}
        })();
    </script>
</aside>

