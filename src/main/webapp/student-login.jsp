```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("loggedInStudent") != null) {
        response.sendRedirect(
            request.getContextPath() + "/student-dashboard.jsp"
        );
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f1f5f9;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}

.login-container {
    background: white;
    width: 90%;
    max-width: 420px;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

h2 {
    text-align: center;
    color: #172554;
}

.subtitle {
    text-align: center;
    color: #64748b;
    margin-bottom: 25px;
}

.form-group {
    margin-bottom: 18px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
}

input {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
}

button {
    width: 100%;
    padding: 13px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #1d4ed8;
}

.error {
    color: #b91c1c;
    background: #fee2e2;
    padding: 10px;
    border-radius: 5px;
    margin-bottom: 15px;
}

.success {
    color: #166534;
    background: #dcfce7;
    padding: 10px;
    border-radius: 5px;
    margin-bottom: 15px;
    text-align: center;
}

.register-link {
    text-align: center;
    margin-top: 20px;
}

a {
    color: #2563eb;
    text-decoration: none;
    font-weight: bold;
}

.admin-link {
    text-align: center;
    margin-top: 25px;
    padding-top: 18px;
    border-top: 1px solid #e2e8f0;
}

.admin-link a {
    display: inline-block;
    background: #172554;
    color: white;
    padding: 11px 22px;
    border-radius: 6px;
}

.admin-link a:hover {
    background: #1e40af;
}
</style>
</head>

<body>

<div class="login-container">

    <h2>Student Login</h2>

    <p class="subtitle">
        Login to explore placement opportunities
    </p>

    <% if ("true".equals(request.getParameter("registered"))) { %>
        <div class="success">
            Registration successful! Please login.
        </div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/StudentServlet"
          method="post">

        <input type="hidden" name="action" value="login">

        <div class="form-group">
            <label>Email Address</label>
            <input type="email"
                   name="email"
                   placeholder="Enter your email"
                   required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password"
                   name="password"
                   placeholder="Enter your password"
                   required>
        </div>

        <button type="submit">Login</button>

    </form>

    <div class="register-link">
        Don't have an account?
        <a href="<%= request.getContextPath() %>/student-register.jsp">
            Register here
        </a>
    </div>

    <div class="admin-link">
        <p>Are you an administrator?</p>

        <a href="<%= request.getContextPath() %>/admin-login.jsp">
            Admin Login
        </a>
    </div>

</div>

</body>
</html>
```