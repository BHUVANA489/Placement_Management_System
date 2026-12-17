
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
    <title>Student Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f3f6fc;
            color: #333;
        }

        /* Navigation */
        .navbar {
            background: #172554;
            color: white;
            padding: 18px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar h2 {
            font-size: 23px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            background: #dc2626;
            padding: 10px 20px;
            border-radius: 6px;
        }

        .navbar a:hover {
            background: #b91c1c;
        }

        /* Main Container */
        .container {
            max-width: 1200px;
            margin: 35px auto;
            padding: 0 25px;
        }

        /* Welcome Section */
        .welcome {
            background: linear-gradient(120deg, #1e40af, #2563eb);
            color: white;
            padding: 35px;
            border-radius: 12px;
            margin-bottom: 30px;
        }

        .welcome h1 {
            margin-bottom: 12px;
            font-size: 28px;
        }

        .welcome p {
            font-size: 16px;
            line-height: 1.8;
        }

        /* Dashboard Cards */
        .section-title {
            margin-bottom: 20px;
            color: #172554;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 22px;
        }

        .card {
            background: white;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        }

        .card h3 {
            color: #1e40af;
            margin-bottom: 12px;
        }

        .card p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 18px;
        }

        .card a {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
        }

        .card a:hover {
            background: #1e3a8a;
        }

        /* Footer */
        footer {
            text-align: center;
            padding: 22px;
            margin-top: 45px;
            background: #172554;
            color: white;
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 16px 20px;
            }

            .navbar h2 {
                font-size: 18px;
            }

            .container {
                padding: 0 15px;
            }

            .welcome {
                padding: 25px;
            }
        }
    </style>
</head>

<body>

    <!-- Navigation -->
    <div class="navbar">

        <h2>Placement Management System</h2>

        <a href="<%= request.getContextPath() %>/StudentServlet?action=logout">
            Logout
        </a>

    </div>

    <!-- Main Container -->
    <div class="container">

        <!-- Welcome Section -->
        <div class="welcome">

            <h1>Welcome, <%= student.getFullName() %>!</h1>

            <p>Welcome to your Student Portal.</p>

            <p>Email: <%= student.getEmail() %></p>

            <p>
                Explore job opportunities and manage your placement journey.
            </p>

        </div>

        <h2 class="section-title">Student Dashboard</h2>

        <!-- Dashboard Cards -->
        <div class="cards">

            <!-- Available Jobs -->
            <div class="card">

                <h3>Available Jobs</h3>

                <p>
                    Explore job opportunities posted by companies.
                </p>

                <a href="<%= request.getContextPath() %>/JobServlet?action=list">
                    View Jobs
                </a>

            </div>

            <!-- My Applications -->
            <div class="card">

                <h3>My Applications</h3>

                <p>
                    Track the jobs you have applied for and check
                    your application status.
                </p>

                <a href="<%= request.getContextPath() %>/StudentApplicationServlet">
                    View Applications
                </a>

            </div>

            <!-- My Profile -->
            <div class="card">

                <h3>My Profile</h3>

                <p>
                    View your personal and educational details.
                </p>

                <a href="<%= request.getContextPath() %>/student-profile.jsp">
                    View Profile
                </a>

            </div>

        </div>

    </div>

    <!-- Footer -->
    <footer>

        <p>Placement Management System | Student Portal</p>

    </footer>

</body>
</html>
