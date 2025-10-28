<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% 
    if (session.getAttribute("user") == null || !"admin".equals(((com.event.bean.User)session.getAttribute("user")).getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<jsp:include page="../includes/header.jsp">
    <jsp:param name="title" value="Admin Dashboard" />
</jsp:include>
<body>
    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
      <div class="container-fluid">
        <a class="navbar-brand" href="#">
            <i class="bi bi-calendar-event-fill me-2" style="color: var(--accent-primary);"></i>
            EventFlow
        </a>
        <!-- ** College name is now in the center of the navbar ** -->
        <span class="navbar-text mx-auto d-none d-lg-block" style="font-weight: 500;">
            AWH Engineering College
        </span>
        <div class="d-flex">
          <span class="navbar-text me-3">
            Welcome, <strong>${sessionScope.user.name}</strong> (Admin)
          </span>
          <a href="${pageContext.request.contextPath}/auth?action=logout" class="btn btn-outline-danger btn-sm">
             <i class="bi bi-box-arrow-right me-1"></i> Logout
          </a>
        </div>
      </div>
    </nav>
    
    <div class="container mt-5 mb-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 style="color: #fff; font-weight: 600;">Manage Events</h2>
            <a href="add-event.jsp" class="btn btn-primary shadow-sm">
                <i class="bi bi-plus-circle-fill me-2"></i> Add New Event
            </a>
        </div>
        
        <div class="card p-3">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Event Name</th>
                        <th>Date</th>
                        <th>Location</th>
                        <th>Description</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <jsp:useBean id="eventDao" class="com.event.dao.EventDao"/>
                    <c:forEach var="event" items="${eventDao.getAllEvents()}">
                        <tr>
                            <td><strong><c:out value="${event.name}" /></strong></td>
                            <td><i class="bi bi-calendar-check me-2"></i> <c:out value="${event.eventDate}" /></td>
                            <td><i class="bi bi-geo-alt-fill me-2"></i> <c:out value="${event.location}" /></td>
                            <td><c:out value="${event.description}" /></td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/event?action=delete&id=${event.id}" 
                                   class="btn btn-outline-danger btn-sm" 
                                   onclick="return confirm('Are you sure you want to delete this event?')">
                                   <i class="bi bi-trash3-fill"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty eventDao.getAllEvents()}">
						<tr>
							<td colspan="5" class="text-center text-muted p-4">No events found. Add one to get started!</td>
						</tr>
					</c:if>
                </tbody>
            </table>
        </div>
    </div>
    
<jsp:include page="../includes/footer.jsp" />

