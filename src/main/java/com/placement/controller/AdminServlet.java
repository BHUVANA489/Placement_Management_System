
package com.placement.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.placement.dao.AdminDao;
import com.placement.model.Admin;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AdminDao adminDao;

    @Override
    public void init() throws ServletException {

        adminDao = new AdminDao();

        System.out.println("AdminServlet Initialized Successfully!");
    }

    // Handle GET requests and admin logout
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("logout".equals(action)) {

            HttpSession session = request.getSession(false);

            if (session != null) {
                session.invalidate();
            }

            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );

        } else {

            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );
        }
    }

    // Handle admin login
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {

            // Admin registration is disabled
            if ("register".equals(action)) {

                response.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "Admin registration is disabled."
                );

                return;
            }

            // Admin login
            if ("login".equals(action)) {

                String email = request.getParameter("email");
                String password = request.getParameter("password");

                // Validate input
                if (email == null || password == null
                        || email.trim().isEmpty()
                        || password.isEmpty()) {

                    request.setAttribute(
                        "error",
                        "Please enter email and password."
                    );

                    request.getRequestDispatcher(
                        "/admin-login.jsp"
                    ).forward(request, response);

                    return;
                }

                // Authenticate admin
                Admin admin = adminDao.login(
                    email.trim().toLowerCase(),
                    password
                );

                if (admin != null) {

                    // Invalidate old session
                    HttpSession oldSession =
                        request.getSession(false);

                    if (oldSession != null) {
                        oldSession.invalidate();
                    }

                    // Create new session
                    HttpSession session =
                        request.getSession(true);

                    session.setAttribute("loggedInAdmin", admin);

                    // Session timeout: 20 minutes
                    session.setMaxInactiveInterval(20 * 60);

                    System.out.println(
                        "Admin login successful: " + admin.getEmail()
                    );

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin-dashboard.jsp"
                    );

                } else {

                    request.setAttribute(
                        "error",
                        "Invalid email or password."
                    );

                    request.getRequestDispatcher(
                        "/admin-login.jsp"
                    ).forward(request, response);
                }

            } else {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid action"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new ServletException(
                "Admin login failed.", e
            );
        }
    }
}