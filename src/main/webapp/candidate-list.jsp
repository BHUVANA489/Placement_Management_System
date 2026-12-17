
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.placement.model.Candidate" %>

<%
    List<Candidate> candidates =
        (List<Candidate>) request.getAttribute("candidateList");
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
    background: #f4f6fb;
    color: #263248;
}

.header {
    background: #172554;
    color: white;
    padding: 22px 5%;
}

.header h2 {
    font-size: 25px;
}

.header p {
    margin-top: 7px;
    color: #cbd5e1;
}

.container {
    width: 92%;
    margin: 35px auto;
}

.top-section {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    gap: 15px;
}

.top-section h2 {
    font-size: 24px;
}

.add-btn {
    background: #2563eb;
    color: white;
    text-decoration: none;
    padding: 12px 20px;
    border-radius: 7px;
    font-weight: bold;
}

.add-btn:hover {
    background: #1d4ed8;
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
    min-width: 1100px;
}

th {
    background: #eff4ff;
    color: #172554;
    padding: 15px;
    text-align: left;
}

td {
    padding: 14px;
    border-bottom: 1px solid #e5e7eb;
}

tr:hover {
    background: #f8fafc;
}

.edit-btn, .delete-btn {
    padding: 7px 12px;
    border: none;
    border-radius: 5px;
    color: white;
    cursor: pointer;
    text-decoration: none;
    font-size: 13px;
}

.edit-btn {
    background: #0d9488;
}

.delete-btn {
    background: #dc2626;
}

.status {
    background: #dcfce7;
    color: #166534;
    padding: 5px 9px;
    border-radius: 15px;
    font-size: 12px;
}

.empty {
    text-align: center;
    padding: 30px;
    color: #64748b;
}

.action-group {
    display: flex;
    gap: 8px;
    align-items: center;
}

.delete-form {
    display: inline;
}

.footer {
    text-align: center;
    color: #64748b;
    padding: 25px;
}
</style>
</head>

<body>

<div class="header">
    <h2>Placement Candidate Management System</h2>
    <p>Admin Dashboard | Manage Student Placement Records</p>
</div>

<div class="container">

    <div class="top-section">
        <h2>Candidate Management</h2>

        <a href="<%= request.getContextPath() %>/CandidateServlet?action=new"
           class="add-btn">
            + Add Candidate
        </a>
    </div>

    <div class="table-container">

        <table>

            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Mobile</th>
                <th>Qualification</th>
                <th>College</th>
                <th>Year</th>
                <th>Skills</th>
                <th>Experience</th>
                <th>Status</th>
                <th>Company</th>
                <th>Package</th>
                <th>Actions</th>
            </tr>

            <%
                if (candidates != null && !candidates.isEmpty()) {

                    for (Candidate c : candidates) {
            %>

            <tr>
                <td><%= c.getCandidateId() %></td>
                <td><%= c.getFullName() %></td>
                <td><%= c.getEmail() %></td>
                <td><%= c.getMobile() == null ? "-" : c.getMobile() %></td>
                <td><%= c.getQualification() == null ? "-" : c.getQualification() %></td>
                <td><%= c.getCollegeName() == null ? "-" : c.getCollegeName() %></td>
                <td><%= c.getGraduationYear() %></td>
                <td><%= c.getSkills() == null ? "-" : c.getSkills() %></td>
                <td><%= c.getExperience() == null ? "-" : c.getExperience() %></td>

                <td>
                    <span class="status">
                        <%= c.getPlacementStatus() == null
                            ? "Pending" : c.getPlacementStatus() %>
                    </span>
                </td>

                <td><%= c.getCompanyName() == null ? "-" : c.getCompanyName() %></td>

                <td>
                    <%= c.getPackageLpa() == null
                        ? "-" : c.getPackageLpa() + " LPA" %>
                </td>

                <td>
                    <div class="action-group">

                        <a class="edit-btn"
                           href="<%= request.getContextPath() %>/CandidateServlet?action=edit&id=<%= c.getCandidateId() %>">
                            Edit
                        </a>

                        <form class="delete-form"
                              action="<%= request.getContextPath() %>/CandidateServlet"
                              method="post"
                              onsubmit="return confirm('Are you sure you want to delete this candidate?');">

                            <input type="hidden" name="action" value="delete">

                            <input type="hidden"
                                   name="candidateId"
                                   value="<%= c.getCandidateId() %>">

                            <button type="submit" class="delete-btn">
                                Delete
                            </button>

                        </form>

                    </div>
                </td>

            </tr>

            <%
                    }

                } else {
            %>

            <tr>
                <td colspan="13" class="empty">
                    No candidates found. Click Add Candidate to register.
                </td>
            </tr>

            <%
                }
            %>

        </table>

    </div>

</div>

<div class="footer">
    Placement Candidate Management System | Admin Panel
</div>

</body>
</html>
