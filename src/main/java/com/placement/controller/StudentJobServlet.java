
package com.placement.controller;

import java.io.IOException;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.placement.dao.JobDao;
import com.placement.dao.ApplicationDao;
import com.placement.model.Job;
import com.placement.model.Student;

@WebServlet("/StudentJobServlet")
public class StudentJobServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobDao jobDao;
    private ApplicationDao applicationDao;

    @Override
    public void init() {
        jobDao = new JobDao();
        applicationDao = new ApplicationDao();
    }

    // Display available jobs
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

        showJobs(request, response);
    }

    // Apply for a job
    @Override
    protected void doPost(HttpServletRequest request,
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

            int jobId = Integer.parseInt(
                request.getParameter("jobId"));

            Job job = jobDao.getJobById(jobId);

            if (job == null) {
                request.setAttribute(
                    "message", "Job not found.");
                showJobs(request, response);
                return;
            }

            if (!"OPEN".equalsIgnoreCase(job.getStatus())) {
                request.setAttribute(
                    "message", "This job is no longer open.");
                showJobs(request, response);
                return;
            }

            Date deadline = job.getApplicationDeadline();

            Date today = new Date(System.currentTimeMillis());

            if (deadline != null && deadline.before(today)) {
                request.setAttribute(
                    "message",
                    "The application deadline has passed.");
                showJobs(request, response);
                return;
            }

            String result = applicationDao.applyForJob(
                student.getStudentId(),
                job.getJobId(),
                job.getCompanyName()
            );

            request.setAttribute("message", result);

        } catch (NumberFormatException e) {

            request.setAttribute(
                "message", "Invalid job selection.");
        }

        showJobs(request, response);
    }

    // Display only open and non-expired jobs
    private void showJobs(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Job> allJobs = jobDao.getAllJobs();

        List<Job> availableJobs = new ArrayList<>();

        Date today = new Date(System.currentTimeMillis());

        if (allJobs != null) {

            for (Job job : allJobs) {

                if (job == null) {
                    continue;
                }

                boolean isOpen =
                    "OPEN".equalsIgnoreCase(job.getStatus());

                Date deadline = job.getApplicationDeadline();

                boolean deadlineValid =
                    deadline == null || !deadline.before(today);

                if (isOpen && deadlineValid) {
                    availableJobs.add(job);
                }
            }
        }

        request.setAttribute("jobs", availableJobs);

        request.getRequestDispatcher(
            "/student-jobs.jsp"
        ).forward(request, response);
    }
}
