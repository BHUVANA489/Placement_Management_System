
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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

    Job job = (Job) request.getAttribute("job");

    if (job == null) {
        job = new Job();
    }

    boolean isEdit = job.getJobId() > 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= isEdit ? "Edit Job" : "Post New Job" %></title>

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
}

.container {
    max-width: 950px;
    margin: 35px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.07);
}

h2 {
    color: #172554;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

.full-width {
    grid-column: span 2;
}

label {
    font-weight: bold;
    margin-bottom: 8px;
}

input, select, textarea {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 14px;
}

textarea {
    min-height: 100px;
    resize: vertical;
}

.buttons {
    display: flex;
    gap: 12px;
    margin-top: 25px;
}

button, .cancel {
    padding: 12px 22px;
    border: none;
    border-radius: 6px;
    text-decoration: none;
    cursor: pointer;
    font-weight: bold;
    font-size: 14px;
}

button {
    background: #2563eb;
    color: white;
}

.cancel {
    background: #64748b;
    color: white;
}

@media(max-width: 600px) {
    .form-grid {
        grid-template-columns: 1fr;
    }

    .full-width {
        grid-column: span 1;
    }
}
</style>
</head>

<body>

<div class="header">
    <h2>Placement Management System</h2>
    <p>Admin Job Management</p>
</div>

<div class="container">

    <h2>
        <%= isEdit ? "Update Job Details" : "Post a New Job" %>
    </h2>

    <form action="<%= request.getContextPath() %>/JobServlet"
          method="post">

        <input type="hidden" name="action"
               value="<%= isEdit ? "update" : "insert" %>">

        <% if (isEdit) { %>
            <input type="hidden" name="jobId"
                   value="<%= job.getJobId() %>">
        <% } %>

        <div class="form-grid">

            <div class="form-group">
                <label>Job Title *</label>
                <input type="text" name="jobTitle"
                       value="<%= escapeHtml(job.getJobTitle()) %>"
                       maxlength="150" required>
            </div>

            <div class="form-group">
                <label>Company Name *</label>
                <input type="text" name="companyName"
                       value="<%= escapeHtml(job.getCompanyName()) %>"
                       maxlength="150" required>
            </div>

            <div class="form-group">
                <label>Job Location</label>
                <input type="text" name="location"
                       value="<%= escapeHtml(job.getLocation()) %>"
                       placeholder="Example: Hyderabad">
            </div>

            <div class="form-group">
                <label>Job Type</label>
                <select name="jobType">
                    <option value="">Select Job Type</option>
                    <option value="Full Time"
                        <%= "Full Time".equals(job.getJobType()) ? "selected" : "" %>>
                        Full Time
                    </option>
                    <option value="Internship"
                        <%= "Internship".equals(job.getJobType()) ? "selected" : "" %>>
                        Internship
                    </option>
                    <option value="Part Time"
                        <%= "Part Time".equals(job.getJobType()) ? "selected" : "" %>>
                        Part Time
                    </option>
                </select>
            </div>

            <div class="form-group">
                <label>Salary (LPA)</label>
                <input type="number" name="salaryLpa"
                       min="0" step="0.01"
                       value="<%= job.getSalaryLpa() == null ? "" : job.getSalaryLpa() %>">
            </div>

            <div class="form-group">
                <label>Application Deadline</label>
                <input type="date" name="applicationDeadline"
                       value="<%= job.getApplicationDeadline() == null ? "" : job.getApplicationDeadline() %>">
            </div>

            <div class="form-group">
                <label>Job Status</label>
                <select name="status">
                    <option value="OPEN"
                        <%= job.getStatus() == null || "OPEN".equals(job.getStatus()) ? "selected" : "" %>>
                        Open
                    </option>
                    <option value="CLOSED"
                        <%= "CLOSED".equals(job.getStatus()) ? "selected" : "" %>>
                        Closed
                    </option>
                </select>
            </div>

            <div class="form-group full-width">
                <label>Job Description</label>
                <textarea name="description"
                          placeholder="Describe the job responsibilities..."><%= escapeHtml(job.getDescription()) %></textarea>
            </div>

            <div class="form-group full-width">
                <label>Eligibility Criteria</label>
                <textarea name="eligibility"
                          placeholder="Example: B.Tech CSE, 2026 graduates, minimum 60%..."><%= escapeHtml(job.getEligibility()) %></textarea>
            </div>

            <div class="form-group full-width">
                <label>Required Skills</label>
                <textarea name="requiredSkills"
                          placeholder="Java, SQL, HTML, CSS, JavaScript..."><%= escapeHtml(job.getRequiredSkills()) %></textarea>
            </div>

        </div>

        <div class="buttons">
            <button type="submit">
                <%= isEdit ? "Update Job" : "Post Job" %>
            </button>

            <a class="cancel"
               href="<%= request.getContextPath() %>/JobServlet?action=list">
                Cancel
            </a>
        </div>

    </form>

</div>

</body>
</html>
