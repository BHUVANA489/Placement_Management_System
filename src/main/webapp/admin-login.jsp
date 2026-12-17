
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("loggedInAdmin") != null) {
        response.sendRedirect(
            request.getContextPath() + "/admin-dashboard.jsp"
        );
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background: white;
            width: 400px;
            max-width: 90%;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #172554;
        }

        p {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin: 15px 0 7px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
        }

        button {
            width: 100%;
            margin-top: 25px;
            padding: 13px;
            border: none;
            border-radius: 6px;
            background: #2563eb;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        .error {
            color: #dc2626;
            text-align: center;
            margin-top: 15px;
        }

        .student-link {
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Admin Login</h2>
    <p>Welcome back! Please login.</p>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/AdminServlet"
          method="post">

        <input type="hidden" name="action" value="login">

        <label>Admin Email</label>
        <input type="email"
               name="email"
               placeholder="Enter admin email"
               required>

        <label>Password</label>
        <input type="password"
               name="password"
               placeholder="Enter admin password"
               required>

        <button type="submit">Admin Login</button>

    </form>

    <div class="student-link">
        <a href="<%= request.getContextPath() %>/student-login.jsp">
            Student Login
        </a>
    </div>

</div>

</body>
</html>
