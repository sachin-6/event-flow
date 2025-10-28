<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Register" />
</jsp:include>
<body class="body-login">
    <div class="login-card card">
        <div class="card-body p-4">

            <!-- ** College name is also here for consistency ** -->
             <div class="text-center mb-4">
                <p class="text-muted mb-2">AWH Engineering College</p>
                <i class="bi bi-person-plus-fill" style="font-size: 3rem; color: var(--accent-primary);"></i>
                <h4 class="card-title mt-2">Create an Account</h4>
                <p class="text-muted mt-1">Join us to see amazing events.</p>
            </div>
            
             <!-- Error message display -->
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger" role="alert">
                    Registration failed. The email might already be in use.
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/auth?action=register" method="post">
                <div class="mb-3">
                    <label for="name" class="form-label">Full Name</label>
                    <input type="text" class="form-control" id="name" name="name" required>
                </div>
                <div class="mb-3">
                    <label for="email" class="form-label">Email address</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>
                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary">Register</button>
                </div>
            </form>
            <div class="mt-4 text-center">
                <p>Already have an account? <a href="login.jsp">Login here</a></p>
            </div>
        </div>
    </div>
<jsp:include page="includes/footer.jsp" />

