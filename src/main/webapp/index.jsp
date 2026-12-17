
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("loggedInStudent") != null) {
        response.sendRedirect(
            request.getContextPath() + "/student-dashboard.jsp"
        );
        return;
    }

    if (session.getAttribute("loggedInAdmin") != null) {
        response.sendRedirect(
            request.getContextPath() + "/admin-dashboard.jsp"
        );
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Placement Management System</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f1f5f9;
    color: #1e293b;
}

.navbar {
    background: #172554;
    color: white;
    padding: 22px 7%;
}

.navbar h2 {
    font-size: 25px;
}

.hero {
    text-align: center;
    padding: 65px 20px 35px;
}

.hero h1 {
    color: #172554;
    font-size: 36px;
    margin-bottom: 15px;
}

.hero p {
    color: #64748b;
    line-height: 1.7;
    font-size: 17px;
}

.container {
    max-width: 600px;
    margin: 25px auto 60px;
    padding: 20px;
    display: grid;
    grid-template-columns: 1fr;
    gap: 30px;
}

.card {
    background: white;
    padding: 40px 30px;
    text-align: center;
    border-radius: 14px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.08);
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-5px);
}

.icon {
    font-size: 55px;
    margin-bottom: 20px;
}

.card h2 {
    color: #172554;
    margin-bottom: 15px;
}

.card p {
    color: #64748b;
    line-height: 1.7;
    min-height: 85px;
    margin-bottom: 22px;
}

.btn {
    display: inline-block;
    padding: 13px 22px;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
    margin: 5px;
}

.student-btn {
    background: #059669;
}

.register-btn {
    background: #172554;
}

.btn:hover {
    opacity: 0.85;
}

.footer {
    text-align: center;
    padding: 22px;
    background: white;
    color: #64748b;
}

@media(max-width: 650px) {

    .container {
        grid-template-columns: 1fr;
    }

    .hero h1 {
        font-size: 27px;
    }

}

</style>

</head>

<body>

<div class="navbar">
    <h2>Placement Management System</h2>
</div>

<div class="hero">

    <h1>Welcome to Placement Management System</h1>

    <p>
        Your gateway to career opportunities and successful placements.
        <br>
        Please register or login to continue.
    </p>

</div>

<div class="container">

    <!-- STUDENT SECTION -->

    <div class="card">

        <div class="icon">🎓</div>

        <h2>Student Portal</h2>

        <p>
            Create your account, explore job opportunities,
            apply for jobs and track your application status.
        </p>

        <a class="btn student-btn"
           href="<%= request.getContextPath() %>/student-login.jsp">
            Student Login
        </a>

        <a class="btn register-btn"
           href="<%= request.getContextPath() %>/student-register.jsp">
            Student Registration
        </a>

    </div>

</div>

<div class="footer">

    © 2026 Placement Management System | All Rights Reserved

</div>

</body>
</html>
