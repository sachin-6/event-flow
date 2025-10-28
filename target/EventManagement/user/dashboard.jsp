<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.time.LocalDate, java.time.temporal.ChronoUnit" %>
<% 
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<jsp:include page="../includes/header.jsp">
    <jsp:param name="title" value="Dashboard" />
</jsp:include>
<body>
    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
      <div class="container-fluid">
        <a class="navbar-brand" href="#">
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
        <div class="row">
            <div class="col-md-8">
                 <h2 style="color: #fff; font-weight: 600;">Available Events</h2>
            </div>
            <div class="col-md-4">
                 <div class="input-group mb-3">
                    <span class="input-group-text"><i class="bi bi-search"></i></span>
                    <input type="text" id="eventSearch" class="form-control" placeholder="Search for events by name...">
                </div>
            </div>
        </div>
       
        <div class="row mt-3" id="event-list">
             <jsp:useBean id="eventDao" class="com.event.dao.EventDao"/>
             <c:forEach var="event" items="${eventDao.getAllEvents()}">
                 <div class="col-md-6 col-lg-4 mb-4 event-card" data-event-name="${event.name}">
                     <!-- ** NEW: The card is now wrapped in a link to the details page ** -->
                     <a href="event-details.jsp?id=${event.id}" class="card-link">
                         <div class="card h-100">
                             <div class="card-body">
                                <div class="d-flex justify-content-between align-items-start">
                                    <h5 class="card-title mb-1"><c:out value="${event.name}" /></h5>
                                    <%
                                        // This scriptlet calculates the days until the event
                                        try {
                                            // We get the event object for the current iteration of the loop
                                            com.event.bean.Event currentEvent = (com.event.bean.Event)pageContext.getAttribute("event");
                                            java.sql.Date eventSqlDate = currentEvent.getEventDate();
                                            if (eventSqlDate != null) {
                                                LocalDate eventDate = eventSqlDate.toLocalDate();
                                                LocalDate today = LocalDate.now();
                                                long daysUntil = ChronoUnit.DAYS.between(today, eventDate);
                                                
                                                String badgeClass = "bg-success";
                                                String badgeText = daysUntil + " days to go";
                                                if (daysUntil < 0) {
                                                    badgeClass = "bg-secondary";
                                                    badgeText = "Finished";
                                                } else if (daysUntil == 0) {
                                                    badgeClass = "bg-danger";
                                                    badgeText = "Today!";
                                                } else if (daysUntil == 1) {
                                                    badgeText = "Tomorrow";
                                                }
                                    %>
                                        <span class="badge rounded-pill <%= badgeClass %>"><%= badgeText %></span>
                                    <%
                                            }
                                        } catch (Exception e) {
                                            // Fail silently if date is invalid
                                        }
                                    %>
                                </div>
                                 <p class="card-text text-muted small mb-2">
                                    <i class="bi bi-calendar-check"></i> <c:out value="${event.eventDate}" />
                                 </p>
                                 <p class="card-text text-muted small">
                                    <i class="bi bi-geo-alt-fill"></i> <c:out value="${event.location}" />
                                 </p>
                                 <p class="card-text mt-3 text-truncate"><c:out value="${event.description}" /></p>
                             </div>
                         </div>
                     </a>
                 </div>
             </c:forEach>
             <c:if test="${empty eventDao.getAllEvents()}">
				<div class="col-12">
					<div class="card p-5 text-center">
						<h4 class="text-muted">No events have been scheduled yet.</h4>
						<p class="text-muted">Please check back later!</p>
					</div>
				</div>
			</c:if>
        </div>
    </div>
    
    <script>
        // JavaScript for live search
        document.getElementById('eventSearch').addEventListener('keyup', function() {
            let filter = this.value.toLowerCase();
            let cards = document.querySelectorAll('#event-list .event-card');
            
            cards.forEach(function(card) {
                let eventName = card.getAttribute('data-event-name').toLowerCase();
                if (eventName.includes(filter)) {
                    card.style.display = '';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    </script>
    
<jsp:include page="../includes/footer.jsp" />
</body>
</html>

