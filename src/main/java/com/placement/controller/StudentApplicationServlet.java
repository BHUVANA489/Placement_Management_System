package com.placement.controller;


import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.placement.dao.ApplicationDao;
import com.placement.model.Application;
import com.placement.model.Student;

@WebServlet("/StudentApplicationServlet")
public class StudentApplicationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ApplicationDao applicationDao;

    @Override
    public void init() {
        applicationDao = new ApplicationDao();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Student student = (session == null) ? null :
            (Student) session.getAttribute("loggedInStudent");

        if (student == null) {
            response.sendRedirect(
                request.getContextPath() + "/student-login.jsp");
            return;
        }

        try {

            List<Application> applications =
                applicationDao.getApplicationsByStudentId(
                    student.getStudentId());

            request.setAttribute("applications", applications);

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute(
                "errorMessage",
                "Unable to load your applications. Please try again.");
        }

        request.getRequestDispatcher(
            "/my-applications.jsp"
        ).forward(request, response);
    }
}
