
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Candidate" %>

<%
    Candidate candidate = (Candidate) request.getAttribute("candidate");

    if (candidate == null) {
        candidate = new Candidate();
    }

    boolean isEdit = candidate.getCandidateId() > 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Candidate Form</title>

<style>
* {
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f4f6fb;
    margin: 0;
    padding: 0;
}

.header {
    background: #172554;
    color: white;
    padding: 22px 5%;
}

.container {
    max-width: 850px;
    margin: 35px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.07);
}

h2 {
    color: #172554;
    margin-bottom: 25px;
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

label {
    font-weight: bold;
    margin-bottom: 8px;
    color: #334155;
}

input, select, textarea {
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 14px;
    width: 100%;
}

input:focus, select:focus, textarea:focus {
    outline: none;
    border-color: #2563eb;
}

textarea {
    resize: vertical;
    min-height: 85px;
}

.full-width {
    grid-column: span 2;
}

.buttons {
    margin-top: 25px;
    display: flex;
    gap: 12px;
}

.submit-btn {
    background: #2563eb;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
}

.cancel-btn {
    background: #64748b;
    color: white;
    padding: 12px 24px;
    border-radius: 6px;
    text-decoration: none;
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
    <h2>Placement Candidate Management System</h2>
</div>

<div class="container">

    <h2>
        <%= isEdit ? "Update Candidate Details" : "Register New Candidate" %>
    </h2>

    <form action="<%= request.getContextPath() %>/CandidateServlet"
          method="post">

        <input type="hidden"
               name="action"
               value="<%= isEdit ? "update" : "insert" %>">

        <% if (isEdit) { %>
            <input type="hidden"
                   name="candidateId"
                   value="<%= candidate.getCandidateId() %>">
        <% } %>

        <div class="form-grid">

            <div class="form-group">
                <label>Full Name *</label>
                <input type="text"
                       name="fullName"
                       value="<%= candidate.getFullName() == null ? "" : candidate.getFullName() %>"
                       maxlength="100"
                       required>
            </div>

            <div class="form-group">
                <label>Email *</label>
                <input type="email"
                       name="email"
                       value="<%= candidate.getEmail() == null ? "" : candidate.getEmail() %>"
                       maxlength="100"
                       required>
            </div>

            <div class="form-group">
                <label>Mobile Number</label>
                <input type="text"
                       name="mobile"
                       value="<%= candidate.getMobile() == null ? "" : candidate.getMobile() %>"
                       maxlength="15">
            </div>

            <div class="form-group">
                <label>Gender</label>
                <select name="gender">
                    <option value="">Select Gender</option>
                    <option value="Male" <%= "Male".equals(candidate.getGender()) ? "selected" : "" %>>Male</option>
                    <option value="Female" <%= "Female".equals(candidate.getGender()) ? "selected" : "" %>>Female</option>
                    <option value="Other" <%= "Other".equals(candidate.getGender()) ? "selected" : "" %>>Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Qualification</label>
                <input type="text"
                       name="qualification"
                       value="<%= candidate.getQualification() == null ? "" : candidate.getQualification() %>"
                       maxlength="100"
                       placeholder="Example: B.Tech CSE">
            </div>

            <div class="form-group">
                <label>College Name</label>
                <input type="text"
                       name="collegeName"
                       value="<%= candidate.getCollegeName() == null ? "" : candidate.getCollegeName() %>"
                       maxlength="150">
            </div>

            <div class="form-group">
                <label>Graduation Year *</label>
                <input type="number"
                       name="graduationYear"
                       value="<%= candidate.getGraduationYear() == 0 ? "" : candidate.getGraduationYear() %>"
                       min="2000"
                       max="2100"
                       required>
            </div>

            <div class="form-group">
                <label>Experience (Years)</label>
                <input type="number"
                       name="experience"
                       value="<%= candidate.getExperience() == null ? "" : candidate.getExperience() %>"
                       min="0"
                       max="999.9"
                       step="0.1">
            </div>

            <div class="form-group full-width">
                <label>Technical Skills</label>
                <textarea name="skills"
                          placeholder="Java, Python, HTML, CSS, SQL"><%= candidate.getSkills() == null ? "" : candidate.getSkills() %></textarea>
            </div>

            <div class="form-group">
                <label>Placement Status</label>
                <select name="placementStatus">
                    <option value="">Select Status</option>
                    <option value="Not Placed" <%= "Not Placed".equals(candidate.getPlacementStatus()) ? "selected" : "" %>>Not Placed</option>
                    <option value="Placed" <%= "Placed".equals(candidate.getPlacementStatus()) ? "selected" : "" %>>Placed</option>
                    <option value="In Progress" <%= "In Progress".equals(candidate.getPlacementStatus()) ? "selected" : "" %>>In Progress</option>
                </select>
            </div>

            <div class="form-group">
                <label>Company Name</label>
                <input type="text"
                       name="companyName"
                       value="<%= candidate.getCompanyName() == null ? "" : candidate.getCompanyName() %>"
                       maxlength="100">
            </div>

            <div class="form-group">
                <label>Package (LPA)</label>
                <input type="number"
                       name="packageLpa"
                       value="<%= candidate.getPackageLpa() == null ? "" : candidate.getPackageLpa() %>"
                       min="0"
                       step="0.01">
            </div>

        </div>

        <div class="buttons">

            <button type="submit" class="submit-btn">
                <%= isEdit ? "Update Candidate" : "Save Candidate" %>
            </button>

            <a href="<%= request.getContextPath() %>/CandidateServlet?action=list"
               class="cancel-btn">
                Cancel
            </a>

        </div>

    </form>

</div>

</body>
</html>
