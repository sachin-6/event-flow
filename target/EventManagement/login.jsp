<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Login" />
</jsp:include>
<body class="body-login">
    <div class="login-card card">
        <div class="card-body p-4">

            <div class="text-center mb-4">
                <p class="text-muted mb-2">AWH Engineering College</p>
                <i class="bi bi-box-arrow-in-right" style="font-size: 3rem; color: var(--accent-primary);"></i>
                <h4 class="card-title mt-2">Welcome Back!</h4>
                <p class="text-muted mt-1">Please log in to continue.</p>
            </div>

            <!-- Error message display -->
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger" role="alert">
                    Invalid email or password. Please try again.
                </div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/auth?action=login" method="post">
                <div class="mb-3">
                    <label for="email" class="form-label">Email address</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>
                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary">Login</button>
                </div>
            </form>
            <div class="mt-4 text-center">
                <p>Don't have an account? <a href="register.jsp">Register here</a></p>
            </div>
        </div>
    </div>
<!-- ** NEW: The footer include has been removed from this page. ** -->
</body>
</html>

