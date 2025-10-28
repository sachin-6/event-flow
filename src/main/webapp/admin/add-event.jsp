<%@ page import="com.event.bean.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<jsp:include page="../includes/header.jsp">
    <jsp:param name="title" value="Add New Event"/>
</jsp:include>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-body">
                    <h3 class="card-title">Create a New Event</h3>
                    <form action="${pageContext.request.contextPath}/events" method="post">
                        <input type="hidden" name="action" value="add">
                        <div class="mb-3"><label for="eventName" class="form-label">Event Name</label><input type="text" class="form-control" id="eventName" name="eventName" required></div>
                        <div class="mb-3"><label for="eventDate" class="form-label">Event Date</label><input type="date" class="form-control" id="eventDate" name="eventDate" required></div>
                        <div class="mb-3"><label for="location" class="form-label">Location</label><input type="text" class="form-control" id="location" name="location" required></div>
                        <div class="mb-3"><label for="description" class="form-label">Description</label><textarea class="form-control" id="description" name="description" rows="4"></textarea></div>
                        <button type="submit" class="btn btn-success">Save Event</button>
                        <a href="dashboard.jsp" class="btn btn-secondary">Cancel</a>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>

