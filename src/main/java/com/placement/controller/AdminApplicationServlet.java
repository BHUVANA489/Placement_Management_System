package com.placement.controller;


import java.io.IOException;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.placement.dao.ApplicantDao;
import com.placement.model.Admin;

@WebServlet("/AdminApplicationServlet")
public class AdminApplicationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ApplicantDao applicantDao;

    @Override
    public void init() {
        applicantDao = new ApplicantDao();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Admin admin = (session == null) ? null :
            (Admin) session.getAttribute("loggedInAdmin");

        if (admin == null) {
            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp");
            return;
        }

        List<Map<String, Object>> applicants =
                applicantDao.getAllApplicants();

        request.setAttribute("applicants", applicants);

        request.getRequestDispatcher(
            "/admin-applications.jsp"
        ).forward(request, response);
    }
}
