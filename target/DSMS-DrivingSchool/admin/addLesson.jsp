<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Lesson - DSMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/animations.css">
</head>
<body>
    <div class="app-shell">
        <%@ include file="/includes/sidebar.jsp" %>
        <main class="main-area">
            <div class="container-sm">
                <div class="form-container">
            <h1>📚 Add New Lesson</h1>
            <p class="text-muted mb-4">Schedule a new lesson session</p>

            <form id="addLessonForm" action="${pageContext.request.contextPath}/LessonServlet?action=add" method="post" novalidate>
                <div class="form-group">
                    <label for="studentId">Student *</label>
                    <select id="studentId" name="studentId" required autocomplete="off">
                        <option value="">-- Select Student --</option>
                        <c:forEach var="student" items="${students}">
                            <option value="${student.id}" <c:if test="${param.studentId == student.id}">selected</c:if>>
                                ${student.firstName} ${student.lastName}
                            </option>
                        </c:forEach>
                    </select>
                    <div class="field-error" id="err-studentId"><c:if test="${not empty fieldErrors.studentId}">${fieldErrors.studentId}</c:if></div>
                </div>

                <div class="form-group">
                    <label for="instructorId">Instructor *</label>
                    <select id="instructorId" name="instructorId" required autocomplete="off">
                        <option value="">-- Select Instructor --</option>
                        <c:forEach var="instructor" items="${instructors}">
                            <option value="${instructor.id}" <c:if test="${param.instructorId == instructor.id}">selected</c:if>>
                                ${instructor.firstName} ${instructor.lastName}
                            </option>
                        </c:forEach>
                    </select>
                    <div class="field-error" id="err-instructorId"><c:if test="${not empty fieldErrors.instructorId}">${fieldErrors.instructorId}</c:if></div>
                </div>

                <div class="form-group">
                    <label for="vehicleId">Vehicle *</label>
                    <select id="vehicleId" name="vehicleId" required autocomplete="off">
                        <option value="">-- Select Vehicle --</option>
                        <c:forEach var="vehicle" items="${vehicles}">
                            <option value="${vehicle.id}" <c:if test="${param.vehicleId == vehicle.id}">selected</c:if>>
                                ${vehicle.vehicleName} ${vehicle.model} (${vehicle.licensePlate})
                            </option>
                        </c:forEach>
                    </select>
                    <div class="field-error" id="err-vehicleId"><c:if test="${not empty fieldErrors.vehicleId}">${fieldErrors.vehicleId}</c:if></div>
                </div>

                <div class="row">
                    <div class="col-6">
                        <div class="form-group">
                            <label for="lessonDate">Lesson Date *</label>
                            <input type="date" id="lessonDate" name="lessonDate" required>
                            <div class="field-error" id="err-lessonDate"><c:if test="${not empty fieldErrors.lessonDate}">${fieldErrors.lessonDate}</c:if></div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="form-group">
                            <label for="lessonTime">Lesson Time *</label>
                            <input type="time" id="lessonTime" name="lessonTime" required>
                            <div class="field-error" id="err-lessonTime"><c:if test="${not empty fieldErrors.lessonTime}">${fieldErrors.lessonTime}</c:if></div>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label for="status">Status *</label>
                    <select id="status" name="status" required>
                        <option value="">-- Select Status --</option>
                        <option value="Pending" <c:if test="${param.status == 'Pending'}">selected</c:if>>Pending</option>
                        <option value="Completed" <c:if test="${param.status == 'Completed'}">selected</c:if>>Completed</option>
                        <option value="Cancelled" <c:if test="${param.status == 'Cancelled'}">selected</c:if>>Cancelled</option>
                    </select>
                    <div class="field-error" id="err-status"><c:if test="${not empty fieldErrors.status}">${fieldErrors.status}</c:if></div>
                </div>

                <div class="form-group">
                    <label for="notes">Notes</label>
                    <textarea id="notes" name="notes" placeholder="Any additional notes..." maxlength="1000"></textarea>
                    <div class="field-error" id="err-notes"><c:if test="${not empty fieldErrors.notes}">${fieldErrors.notes}</c:if></div>
                </div>

                <div class="d-flex gap-2" style="margin-top: 2rem;">
                    <button type="submit" class="btn btn-success" style="flex: 1;">✓ Add Lesson</button>
                    <a href="${pageContext.request.contextPath}/LessonServlet?action=list" class="btn btn-secondary" style="flex: 1; text-align: center;">Cancel</a>
                </div>
            </form>
            <script>
                // Client-side validation for add lesson form
                (function(){
                    var form = document.getElementById('addLessonForm');
                    var today = new Date();
                    // set min date to today
                    var yyyy = today.getFullYear();
                    var mm = ('0' + (today.getMonth()+1)).slice(-2);
                    var dd = ('0' + today.getDate()).slice(-2);
                    var minDate = yyyy + '-' + mm + '-' + dd;
                    var lessonDate = document.getElementById('lessonDate');
                    lessonDate.setAttribute('min', minDate);

                    function clearErrors(){
                        var els = document.querySelectorAll('.field-error');
                        els.forEach(function(e){ e.textContent = ''; });
                    }

                    form.addEventListener('submit', function(e){
                        clearErrors();
                        var hasError = false;
                        function setErr(id, msg){ document.getElementById('err-'+id).textContent = msg; hasError = true; }

                        // student, instructor, vehicle must be selected
                        if (!form.studentId.value) setErr('studentId', 'Please select a student');
                        if (!form.instructorId.value) setErr('instructorId', 'Please select an instructor');
                        if (!form.vehicleId.value) setErr('vehicleId', 'Please select a vehicle');

                        // date validation - not in past
                        if (!form.lessonDate.value) {
                            setErr('lessonDate', 'Please choose a lesson date');
                        } else if (form.lessonDate.value < minDate) {
                            setErr('lessonDate', 'Lesson date cannot be in the past');
                        }

                        // time validation - ensure format HH:MM and not empty
                        if (!form.lessonTime.value) {
                            setErr('lessonTime', 'Please choose a lesson time');
                        }

                        // status validation
                        var allowed = ['Pending','Completed','Cancelled'];
                        if (!form.status.value || allowed.indexOf(form.status.value) === -1) {
                            setErr('status', 'Please select a valid status');
                        }

                        // notes length check
                        if (form.notes.value && form.notes.value.length > 1000) {
                            setErr('notes', 'Notes must be 1000 characters or fewer');
                        }

                        if (hasError) {
                            e.preventDefault();
                            window.scrollTo({top: form.offsetTop - 20, behavior: 'smooth'});
                        }
                    });
                })();
            </script>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
