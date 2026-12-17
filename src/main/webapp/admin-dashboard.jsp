```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.placement.model.Admin" %>

<%
    Admin admin = (Admin) session.getAttribute("loggedInAdmin");

    if (admin == null) {

        if (session.getAttribute("loggedInStudent") != null) {
            response.sendRedirect(
                request.getContextPath() + "/student-dashboard.jsp"
            );
        } else {
            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );
        }

        return;
    }
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f3f6fc;
            color: #1e293b;
        }

        /* Header */
        .header {
            background: #172554;
            color: white;
            padding: 20px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h2 {
            font-size: 23px;
        }

        .logout {
            background: #dc2626;
            color: white;
            padding: 11px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
        }

        .logout:hover {
            background: #b91c1c;
        }

        /* Main Container */
        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 25px;
        }

        /* Welcome Section */
        .welcome {
            background: linear-gradient(120deg, #1e40af, #2563eb);
            color: white;
            padding: 35px;
            border-radius: 12px;
            margin-bottom: 35px;
        }

        .welcome h1 {
            font-size: 28px;
            margin-bottom: 12px;
        }

        .welcome p {
            line-height: 1.7;
            font-size: 16px;
        }

        .admin-email {
            margin-top: 8px;
            opacity: 0.9;
        }

        .section-title {
            margin-bottom: 22px;
            color: #172554;
        }

        /* Dashboard Cards */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.07);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 7px 20px rgba(0,0,0,0.12);
        }

        .card h3 {
            color: #1e40af;
            margin-bottom: 15px;
            font-size: 20px;
        }

        .card p {
            color: #64748b;
            line-height: 1.7;
            margin-bottom: 20px;
        }

        .button {
            display: inline-block;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
        }

        .candidate-btn {
            background: #2563eb;
        }

        .job-btn {
            background: #059669;
        }

        .application-btn {
            background: #7c3aed;
        }

        .button:hover {
            opacity: 0.85;
        }

        /* Footer */
        .footer {
            text-align: center;
            color: #64748b;
            margin-top: 50px;
            padding: 20px;
            font-size: 14px;
        }

        @media(max-width: 600px) {
            .header {
                padding: 18px;
            }

            .header h2 {
                font-size: 17px;
            }

            .welcome {
                padding: 25px;
            }

            .welcome h1 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

    <!-- HEADER -->
    <div class="header">

        <h2>Placement Management System</h2>

        <a class="logout"
           href="<%= request.getContextPath() %>/AdminServlet?action=logout">
            Logout
        </a>

    </div>

    <!-- DASHBOARD -->
    <div class="container">

        <!-- Welcome Section -->
        <div class="welcome">

            <h1>Welcome, <%= admin.getFullName() %>!</h1>

            <p>
                Manage placement activities, job opportunities
                and student information from one place.
            </p>

            <p class="admin-email">
                Admin Email: <%= admin.getEmail() %>
            </p>

        </div>

        <h2 class="section-title">Admin Dashboard</h2>

        <div class="dashboard-grid">

            <!-- CANDIDATE MANAGEMENT -->
            <div class="card">

                <h3>Candidate Management</h3>

                <p>
                    View, add, update and delete candidate details.
                    Manage student placement records.
                </p>

                <a class="button candidate-btn"
                   href="<%= request.getContextPath() %>/CandidateServlet?action=list">
                    Manage Candidates
                </a>

            </div>

            <!-- JOB MANAGEMENT -->
            <div class="card">

                <h3>Job Management</h3>

                <p>
                    Post new job opportunities, update job details,
                    manage vacancies and view posted jobs.
                </p>

                <a class="button job-btn"
                   href="<%= request.getContextPath() %>/JobServlet?action=list">
                    Manage Jobs
                </a>

            </div>

            <!-- STUDENT APPLICATIONS -->
            <div class="card">

                <h3>Student Applications</h3>

                <p>
                    View students who applied for your posted jobs.
                    Check their qualifications, skills and application details.
                </p>

                <a class="button application-btn"
                   href="<%= request.getContextPath() %>/AdminApplicationServlet">
                    View Applicants
                </a>

            </div>

        </div>

        <!-- FOOTER -->
        <div class="footer">
            Placement Management System | Admin Panel
        </div>

    </div>

</body>
</html>
```