
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.placement.model.Application" %>

<%
    if (session.getAttribute("loggedInStudent") == null) {
        response.sendRedirect(
            request.getContextPath() + "/student-login.jsp");
        return;
    }

    List<Application> applications =
        (List<Application>) request.getAttribute("applications");

    String errorMessage =
        (String) request.getAttribute("errorMessage");

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd-MM-yyyy HH:mm");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Applications</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px;
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            color: #263445;
        }

        .container {
            max-width: 1100px;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        h2 {
            color: #173b68;
            margin-top: 0;
        }

        .subtitle {
            color: #68778a;
            margin-bottom: 25px;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
        }

        th, td {
            padding: 14px;
            text-align: left;
            border-bottom: 1px solid #e5eaf0;
        }

        th {
            background: #173b68;
            color: white;
        }

        tr:hover {
            background: #f7faff;
        }

        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            background: #e4f5e9;
            color: #18743a;
            font-size: 13px;
            font-weight: bold;
        }

        .message {
            padding: 14px;
            background: #fff0f0;
            color: #b42318;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .empty {
            padding: 30px;
            text-align: center;
            color: #68778a;
            background: #f8fafc;
            border-radius: 8px;
        }

        .back-btn {
            display: inline-block;
            margin-top: 25px;
            padding: 11px 18px;
            background: #173b68;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .back-btn:hover {
            background: #24558e;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>My Applications</h2>

    <p class="subtitle">
        Track the jobs you have applied for.
    </p>

    <% if (errorMessage != null) { %>

        <div class="message">
            <%= errorMessage %>
        </div>

    <% } else if (applications == null || applications.isEmpty()) { %>

        <div class="empty">
            <h3>No Applications Found</h3>
            <p>You have not applied for any jobs yet.</p>
        </div>

    <% } else { %>

        <div class="table-wrapper">

            <table>
                <thead>
                    <tr>
                        <th>Application ID</th>
                        <th>Job ID</th>
                        <th>Job Title</th>
                        <th>Company</th>
                        <th>Applied Date</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>

                <% for (Application app : applications) { %>

                    <tr>
                        <td><%= app.getApplicationId() %></td>

                        <td><%= app.getJobId() %></td>

                        <td><%= app.getJobTitle() == null
                            ? "N/A" : app.getJobTitle() %></td>

                        <td><%= app.getAppliedCompany() == null
                            ? "N/A" : app.getAppliedCompany() %></td>

                        <td>
                            <%= app.getAppliedAt() == null
                                ? "N/A"
                                : dateFormat.format(app.getAppliedAt()) %>
                        </td>

                        <td>
                            <span class="status">
                                <%= app.getApplicationStatus() == null
                                    ? "Pending"
                                    : app.getApplicationStatus() %>
                            </span>
                        </td>
                    </tr>

                <% } %>

                </tbody>
            </table>

        </div>

    <% } %>

    <a class="back-btn"
       href="<%= request.getContextPath() %>/student-dashboard.jsp">
       Back to Dashboard
    </a>

</div>

</body>
</html>
