
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    List<Map<String, Object>> applicants =
        (List<Map<String, Object>>) request.getAttribute("applicants");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Applications</title>

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f1f5f9;
    color: #1e293b;
}

.header {
    background: #172554;
    color: white;
    padding: 22px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.header a {
    color: white;
    text-decoration: none;
}

.container {
    max-width: 1250px;
    margin: 40px auto;
    padding: 20px;
}

h2 { color: #172554; }

.table-container {
    background: white;
    padding: 20px;
    border-radius: 12px;
    overflow-x: auto;
    box-shadow: 0 3px 15px rgba(0,0,0,0.07);
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 1100px;
}

th {
    background: #eff6ff;
    color: #172554;
    padding: 15px;
    text-align: left;
}

td {
    padding: 15px;
    border-bottom: 1px solid #e2e8f0;
    font-size: 14px;
}

tr:hover {
    background: #f8fafc;
}

.status {
    display: inline-block;
    padding: 6px 12px;
    background: #fef3c7;
    color: #92400e;
    border-radius: 20px;
    font-size: 12px;
    font-weight: bold;
}

.empty {
    text-align: center;
    padding: 35px;
    color: #64748b;
}
</style>
</head>

<body>

<div class="header">
    <h2>Placement Management System</h2>

    <a href="<%= request.getContextPath() %>/admin-dashboard.jsp">
        Back to Dashboard
    </a>
</div>

<div class="container">

    <h2>Manage Student Applications</h2>

    <p>View all students who applied for your posted jobs.</p>

    <div class="table-container">

    <% if (applicants != null && !applicants.isEmpty()) { %>

        <table>

            <tr>
                <th>Application ID</th>
                <th>Student Name</th>
                <th>Email</th>
                <th>Mobile</th>
                <th>Job Title</th>
                <th>Company</th>
                <th>Qualification</th>
                <th>Skills</th>
                <th>Applied Date</th>
                <th>Status</th>
            </tr>

            <% for (Map<String, Object> a : applicants) { %>

            <tr>
                <td><%= a.get("applicationId") %></td>

                <td><%= a.get("name") %></td>

                <td><%= a.get("email") %></td>

                <td><%= a.get("mobile") %></td>

                <td><%= a.get("jobTitle") %></td>

                <td><%= a.get("company") %></td>

                <td><%= a.get("qualification") %></td>

                <td><%= a.get("skills") %></td>

                <td><%= a.get("appliedAt") %></td>

                <td>
                    <span class="status">
                        <%= a.get("status") %>
                    </span>
                </td>
            </tr>

            <% } %>

        </table>

    <% } else { %>

        <div class="empty">
            <h3>No applications received yet.</h3>
            <p>Student applications will appear here.</p>
        </div>

    <% } %>

    </div>

</div>

</body>
</html>
