
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.placement.model.Job" %>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    if (session.getAttribute("loggedInAdmin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
        return;
    }

    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Jobs</title>

<style>
* {
    box-sizing: border-box;
}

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
    flex-wrap: wrap;
    gap: 12px;
}

.container {
    max-width: 1200px;
    margin: 35px auto;
    padding: 20px;
}

.top-section {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    flex-wrap: wrap;
    gap: 15px;
}

.add-btn {
    background: #2563eb;
    color: white;
    padding: 12px 20px;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
}

.table-container {
    background: white;
    padding: 20px;
    border-radius: 12px;
    overflow-x: auto;
    box-shadow: 0 3px 15px rgba(0,0,0,0.06);
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}

th, td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #e2e8f0;
}

th {
    background: #eff6ff;
    color: #172554;
}

.status {
    padding: 6px 10px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: bold;
}

.open {
    background: #dcfce7;
    color: #166534;
}

.closed {
    background: #fee2e2;
    color: #991b1b;
}

.edit-btn, .delete-btn {
    padding: 8px 12px;
    border: none;
    border-radius: 5px;
    color: white;
    text-decoration: none;
    cursor: pointer;
    font-size: 13px;
}

.edit-btn {
    background: #2563eb;
}

.delete-btn {
    background: #dc2626;
}

.inline-form {
    display: inline;
}

.empty {
    text-align: center;
    padding: 40px;
    color: #64748b;
}

.back-link {
    color: white;
    text-decoration: none;
}

@media(max-width: 600px) {
    .container {
        padding: 12px;
    }
}
</style>
</head>

<body>

<div class="header">
    <h2>Placement Management System</h2>

    <a class="back-link"
       href="<%= request.getContextPath() %>/admin-dashboard.jsp">
        Back to Dashboard
    </a>
</div>

<div class="container">

    <div class="top-section">
        <div>
            <h2>Manage Job Opportunities</h2>
            <p>View and manage all posted jobs.</p>
        </div>

        <a class="add-btn"
           href="<%= request.getContextPath() %>/JobServlet?action=new">
            + Post New Job
        </a>
    </div>

    <div class="table-container">

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Job Title</th>
                    <th>Company</th>
                    <th>Location</th>
                    <th>Salary (LPA)</th>
                    <th>Deadline</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

            <% if (jobs != null && !jobs.isEmpty()) {
                for (Job job : jobs) {
            %>

                <tr>
                    <td><%= job.getJobId() %></td>

                    <td><%= escapeHtml(job.getJobTitle()) %></td>

                    <td><%= escapeHtml(job.getCompanyName()) %></td>

                    <td><%= escapeHtml(job.getLocation()) %></td>

                    <td>
                        <%= job.getSalaryLpa() == null
                            ? "Not specified" : job.getSalaryLpa() %>
                    </td>

                    <td>
                        <%= job.getApplicationDeadline() == null
                            ? "Not specified" : job.getApplicationDeadline() %>
                    </td>

                    <td>
                        <span class="status <%= "OPEN".equals(job.getStatus())
                            ? "open" : "closed" %>">
                            <%= escapeHtml(job.getStatus()) %>
                        </span>
                    </td>

                    <td>
                        <a class="edit-btn"
                           href="<%= request.getContextPath() %>/JobServlet?action=edit&id=<%= job.getJobId() %>">
                            Edit
                        </a>

                        <form class="inline-form"
                              action="<%= request.getContextPath() %>/JobServlet"
                              method="post"
                              onsubmit="return confirm('Are you sure you want to delete this job?');">

                            <input type="hidden" name="action"
                                   value="delete">

                            <input type="hidden" name="jobId"
                                   value="<%= job.getJobId() %>">

                            <button class="delete-btn" type="submit">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>

            <%  }
               } else {
            %>

                <tr>
                    <td colspan="8" class="empty">
                        No jobs posted yet. Click "Post New Job" to add your first job.
                    </td>
                </tr>

            <% } %>

            </tbody>
        </table>

    </div>

</div>

</body>
</html>
