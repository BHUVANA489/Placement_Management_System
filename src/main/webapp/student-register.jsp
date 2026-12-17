
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration</title>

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

.container {
    width: 90%;
    max-width: 650px;
    margin: 40px auto;
    background: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

h2 {
    text-align: center;
    color: #172554;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #64748b;
    margin-bottom: 25px;
}

.form-group {
    margin-bottom: 17px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 7px;
}

input, select, textarea {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 14px;
}

input:focus, select:focus, textarea:focus {
    outline: none;
    border-color: #2563eb;
}

textarea {
    resize: vertical;
    min-height: 75px;
}

button {
    width: 100%;
    padding: 13px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #1d4ed8;
}

.error {
    color: #dc2626;
    background: #fee2e2;
    padding: 10px;
    border-radius: 5px;
    margin-bottom: 15px;
}

.login-link {
    text-align: center;
    margin-top: 20px;
}

.login-link a {
    color: #2563eb;
    text-decoration: none;
    font-weight: bold;
}

@media(max-width: 500px) {
    .container {
        padding: 22px;
    }
}
</style>
</head>

<body>

<div class="container">

    <h2>Student Registration</h2>

    <p class="subtitle">
        Create your account to explore placement opportunities
    </p>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/StudentServlet"
          method="post">

        <input type="hidden" name="action" value="register">

        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="fullName"
                   placeholder="Enter your full name" required>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email"
                   placeholder="Enter your email" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Minimum 8 characters"
                   minlength="8" required>
        </div>

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="tel" name="mobile"
                   placeholder="Enter mobile number"
                   pattern="[0-9]{10}" maxlength="10">
        </div>

        <div class="form-group">
            <label>Qualification</label>
            <select name="qualification" required>
                <option value="">Select Qualification</option>
                <option value="B.Tech">B.Tech</option>
                <option value="B.E">B.E</option>
                <option value="B.Sc">B.Sc</option>
                <option value="BCA">BCA</option>
                <option value="MCA">MCA</option>
                <option value="M.Tech">M.Tech</option>
                <option value="MBA">MBA</option>
                <option value="Other">Other</option>
            </select>
        </div>

        <div class="form-group">
            <label>College Name</label>
            <input type="text" name="collegeName"
                   placeholder="Enter your college name">
        </div>

        <div class="form-group">
            <label>Graduation Year</label>
            <input type="number" name="graduationYear"
                   min="2000" max="2100"
                   placeholder="Example: 2026" required>
        </div>

        <div class="form-group">
            <label>Technical Skills</label>
            <textarea name="skills"
                placeholder="Example: Java, SQL, HTML, CSS, JavaScript"></textarea>
        </div>

        <button type="submit">Create Account</button>

    </form>

    <div class="login-link">
        Already have an account?
        <a href="<%= request.getContextPath() %>/student-login.jsp">
            Login here
        </a>
    </div>

</div>

</body>
</html>
