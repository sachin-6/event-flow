<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="com.event.bean.Event, com.event.dao.EventDao, java.time.LocalDate, java.time.temporal.ChronoUnit" %>
<% 
    // Security Check
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Fetch Event Details
    Event event = null;
    try {
        int eventId = Integer.parseInt(request.getParameter("id"));
        EventDao eventDao = new EventDao();
        event = eventDao.getEventById(eventId);
    } catch (NumberFormatException e) {
        // Handle cases where ID is not a number or is missing
    }
    
    // If event is not found, redirect to dashboard to prevent errors
    if (event == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
    
    // Set event as a page attribute so we can use it with JSTL
    pageContext.setAttribute("event", event);
%>
<jsp:include page="../includes/header.jsp">
    <jsp:param name="title" value="${event.name}" />
</jsp:include>
<body>
    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
      <div class="container-fluid">
        <a class="navbar-brand" href="dashboard.jsp">
            <i class="bi bi-calendar-event-fill me-2" style="color: var(--accent-primary);"></i>
            EventFlow
        </a>
         <span class="navbar-text mx-auto d-none d-lg-block" style="font-weight: 500;">
            AWH Engineering College
        </span>
        <div class="d-flex">
          <span class="navbar-text me-3">
            Welcome, <strong>${sessionScope.user.name}</strong>
          </span>
          <a href="${pageContext.request.contextPath}/auth?action=logout" class="btn btn-outline-danger btn-sm">
            <i class="bi bi-box-arrow-right me-1"></i> Logout
          </a>
        </div>
      </div>
    </nav>
    
    <div class="container mt-5 mb-5">
        <div class="card p-4 p-md-5">
            <div class="row g-4">
                <div class="col-12">
                     <a href="dashboard.jsp" class="btn btn-outline-secondary btn-sm mb-4">
                        <i class="bi bi-arrow-left"></i> Back to All Events
                     </a>
                </div>
                <div class="col-md-8">
                    <h1 class="display-5 fw-bold" style="color: var(--font-color);"><c:out value="${event.name}" /></h1>
                    <p class="lead text-muted" style="white-space: pre-wrap;"><c:out value="${event.description}" /></p>
                </div>
                <div class="col-md-4">
                     <div class="card bg-light shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">Event Details</h5>
                            <hr>
                            <p class="mb-2">
                                <i class="bi bi-calendar-check me-2"></i> 
                                <strong>Date:</strong> <c:out value="${event.eventDate}" />
                            </p>
                            <p class="mb-0">
                                <i class="bi bi-geo-alt-fill me-2"></i> 
                                <strong>Location:</strong> <c:out value="${event.location}" />
                            </p>
                        </div>
                     </div>
                </div>
            </div>
        </div>
    </div>
    
<jsp:include page="../includes/footer.jsp" />
</body>
</html>
