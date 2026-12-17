
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.placement.model.Student" %>

<%
    Student student = (Student) session.getAttribute("loggedInStudent");

    if (student == null) {
        response.sendRedirect(
            request.getContextPath() + "/student-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            margin: 0;
            background: #f3f6fc;
            color: #333;
        }

        .navbar {
            background: #172554;
            color: white;
            padding: 20px 40px;
        }

        .container {
            max-width: 750px;
            margin: 45px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        h2 {
            color: #1e40af;
            margin-bottom: 25px;
        }

        .profile-row {
            padding: 16px 10px;
            border-bottom: 1px solid #e5e7eb;
        }

        .profile-row strong {
            display: inline-block;
            width: 180px;
            color: #172554;
        }

        .back-btn {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 20px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .back-btn:hover {
            background: #1e3a8a;
        }
    </style>
</head>

<body>

    <div class="navbar">
        <h2>Placement Management System</h2>
    </div>

    <div class="container">

        <h2>My Profile</h2>

        <div class="profile-row">
            <strong>Student ID:</strong>
            <%= student.getStudentId() %>
        </div>

        <div class="profile-row">
            <strong>Full Name:</strong>
            <%= student.getFullName() %>
        </div>

        <div class="profile-row">
            <strong>Email:</strong>
            <%= student.getEmail() %>
        </div>

        <a class="back-btn"
           href="<%= request.getContextPath() %>/student-dashboard.jsp">
            Back to Dashboard
        </a>

    </div>

</body>
</html>
