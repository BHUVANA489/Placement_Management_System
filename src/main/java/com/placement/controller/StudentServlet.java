
package com.placement.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.placement.dao.StudentDao;
import com.placement.model.Student;

@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private StudentDao studentDao;

    @Override
    public void init() {
        studentDao = new StudentDao();
    }

    // Handle GET requests
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("logout".equals(action)) {

            HttpSession session = request.getSession(false);

            if (session != null) {
                session.invalidate();
            }

            response.sendRedirect(
                request.getContextPath() + "/student-login.jsp"
            );

        } else {

            response.sendRedirect(
                request.getContextPath() + "/student-login.jsp"
            );
        }
    }

    // Handle POST requests
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("register".equals(action)) {

            registerStudent(request, response);

        } else if ("login".equals(action)) {

            loginStudent(request, response);

        } else {

            response.sendRedirect(
                request.getContextPath() + "/student-login.jsp"
            );
        }
    }

    // Student Registration
    private void registerStudent(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Student student = new Student();

        student.setFullName(request.getParameter("fullName"));
        student.setEmail(request.getParameter("email"));
        student.setPasswordHash(request.getParameter("password"));
        student.setMobile(request.getParameter("mobile"));
        student.setQualification(request.getParameter("qualification"));
        student.setCollegeName(request.getParameter("collegeName"));
        student.setSkills(request.getParameter("skills"));

        try {

            student.setGraduationYear(
                Integer.parseInt(request.getParameter("graduationYear"))
            );

        } catch (NumberFormatException e) {

            request.setAttribute(
                "error", "Please enter a valid graduation year."
            );

            request.getRequestDispatcher(
                "/student-register.jsp"
            ).forward(request, response);

            return;
        }

        // Validate student details
        if (student.getFullName() == null
                || student.getEmail() == null
                || student.getPasswordHash() == null
                || student.getFullName().trim().isEmpty()
                || student.getEmail().trim().isEmpty()
                || student.getPasswordHash().length() < 8) {

            request.setAttribute(
                "error",
                "Please enter valid details. Password must be at least 8 characters."
            );

            request.getRequestDispatcher(
                "/student-register.jsp"
            ).forward(request, response);

            return;
        }

        student.setFullName(student.getFullName().trim());
        student.setEmail(student.getEmail().trim().toLowerCase());

        // Save student details in database
        boolean registered = studentDao.registerStudent(student);

        if (registered) {

            // Registration successful.
            // Do NOT create a login session here.
            // Redirect student to login page.
            response.sendRedirect(
                request.getContextPath()
                + "/student-login.jsp?registered=true"
            );

        } else {

            request.setAttribute(
                "error",
                "Registration failed. This email may already be registered."
            );

            request.getRequestDispatcher(
                "/student-register.jsp"
            ).forward(request, response);
        }
    }

    // Student Login
    private void loginStudent(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null
                || email.trim().isEmpty() || password.isEmpty()) {

            request.setAttribute(
                "error", "Please enter email and password."
            );

            request.getRequestDispatcher(
                "/student-login.jsp"
            ).forward(request, response);

            return;
        }

        Student student = studentDao.loginStudent(
            email.trim().toLowerCase(), password
        );

        if (student != null) {

            HttpSession oldSession = request.getSession(false);

            if (oldSession != null) {
                oldSession.invalidate();
            }

            HttpSession session = request.getSession(true);

            session.setAttribute("loggedInStudent", student);
            session.setMaxInactiveInterval(20 * 60);

            // Open dashboard only after successful login
            response.sendRedirect(
                request.getContextPath()
                + "/student-dashboard.jsp"
            );

        } else {

            request.setAttribute(
                "error", "Invalid email or password."
            );

            request.getRequestDispatcher(
                "/student-login.jsp"
            ).forward(request, response);
        }
    }
}
