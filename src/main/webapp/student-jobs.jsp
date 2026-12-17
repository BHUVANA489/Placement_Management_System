
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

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
    if (session.getAttribute("loggedInStudent") == null) {

        response.sendRedirect(
            request.getContextPath() + "/student-login.jsp");

        return;
    }

    List<Job> jobs = (List<Job>) request.getAttribute("jobs");

    String message = (String) request.getAttribute("message");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Available Jobs | Student Portal</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f1f5f9;
    color: #1e293b;
}

/* HEADER */

.header {
    background: #172554;
    color: white;
    padding: 22px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.header h2 {
    font-size: 23px;
}

.header a {
    color: white;
    text-decoration: none;
    background: #2563eb;
    padding: 11px 18px;
    border-radius: 6px;
}

/* CONTAINER */

.container {
    max-width: 1200px;
    margin: 40px auto;
    padding: 20px;
}

.heading {
    margin-bottom: 30px;
}

.heading h1 {
    color: #172554;
    margin-bottom: 10px;
}

.heading p {
    color: #64748b;
}

/* MESSAGE */

.message {
    background: #dbeafe;
    color: #1e40af;
    padding: 15px;
    border-radius: 7px;
    margin-bottom: 25px;
}

/* JOB GRID */

.job-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 25px;
}

.job-card {
    background: white;
    padding: 27px;
    border-radius: 12px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.06);
    transition: 0.3s;
}

.job-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 7px 20px rgba(0,0,0,0.12);
}

.job-card h3 {
    color: #172554;
    margin: 15px 0 8px;
    font-size: 22px;
}

.company {
    color: #2563eb;
    font-weight: bold;
    margin-bottom: 18px;
}

/* STATUS */

.status {
    display: inline-block;
    padding: 7px 13px;
    background: #dcfce7;
    color: #166534;
    border-radius: 20px;
    font-size: 12px;
    font-weight: bold;
}

/* DETAILS */

.details {
    color: #64748b;
    line-height: 1.9;
    font-size: 14px;
    margin: 15px 0;
    overflow-wrap: anywhere;
}

.details strong {
    color: #1e293b;
}

.description {
    color: #64748b;
    line-height: 1.7;
    margin-bottom: 20px;
    overflow-wrap: anywhere;
}

/* APPLY BUTTON */

.apply-btn {
    width: 100%;
    background: #059669;
    color: white;
    border: none;
    padding: 13px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
    font-size: 15px;
}

.apply-btn:hover {
    background: #047857;
}

/* EMPTY */

.empty {
    background: white;
    padding: 45px;
    border-radius: 12px;
    text-align: center;
    color: #64748b;
    grid-column: 1 / -1;
}

/* FOOTER */

footer {
    background: #172554;
    color: white;
    text-align: center;
    padding: 22px;
    margin-top: 50px;
}

@media(max-width: 750px) {

    .job-grid {
        grid-template-columns: 1fr;
    }

    .container {
        padding: 15px;
    }

    .header h2 {
        font-size: 19px;
    }
}

</style>

</head>

<body>

<!-- HEADER -->

<div class="header">

    <h2>Placement Management System</h2>

    <a href="<%= request.getContextPath() %>/student-dashboard.jsp">
        Back to Dashboard
    </a>

</div>

<!-- MAIN CONTENT -->

<div class="container">

    <div class="heading">

        <h1>Available Job Opportunities</h1>

        <p>
            Explore jobs posted by your placement administrator
            and start your career.
        </p>

    </div>

    <% if (message != null) { %>

        <div class="message">
            <%= escapeHtml(message) %>
        </div>

    <% } %>

    <div class="job-grid">

        <%
            boolean found = false;

            if (jobs != null) {

                for (Job job : jobs) {

                    if (!"OPEN".equalsIgnoreCase(job.getStatus())) {
                        continue;
                    }

                    found = true;
        %>

        <div class="job-card">

            <span class="status">OPEN</span>

            <h3>
                <%= escapeHtml(job.getJobTitle()) %>
            </h3>

            <p class="company">
                <%= escapeHtml(job.getCompanyName()) %>
            </p>

            <div class="details">

                <strong>Location:</strong>
                <%= escapeHtml(job.getLocation()) %>
                <br>

                <strong>Job Type:</strong>
                <%= escapeHtml(job.getJobType()) %>
                <br>

                <strong>Salary:</strong>
                <%= job.getSalaryLpa() == null
                    ? "Not specified"
                    : escapeHtml(job.getSalaryLpa().toString()) + " LPA" %>
                <br>

                <strong>Eligibility:</strong>
                <%= escapeHtml(job.getEligibility()) %>
                <br>

                <strong>Required Skills:</strong>
                <%= escapeHtml(job.getRequiredSkills()) %>
                <br>

                <strong>Application Deadline:</strong>
                <%= job.getApplicationDeadline() == null
                    ? "Not specified"
                    : job.getApplicationDeadline() %>

            </div>

            <p class="description">

                <strong>Description:</strong>
                <br>

                <%= escapeHtml(job.getDescription()) %>

            </p>

            <form action="<%= request.getContextPath() %>/StudentJobServlet"
                  method="post">

                <input type="hidden"
                       name="jobId"
                       value="<%= job.getJobId() %>">

                <button type="submit" class="apply-btn">
                    Apply Now
                </button>

            </form>

        </div>

        <%
                }
            }
        %>

        <% if (!found) { %>

            <div class="empty">

                <h3>No Available Jobs</h3>

                <p>
                    Currently there are no open job opportunities.
                    Please check again later.
                </p>

            </div>

        <% } %>

    </div>

</div>

<footer>

    <p>Placement Management System | Student Portal</p>

</footer>

</body>
</html>
