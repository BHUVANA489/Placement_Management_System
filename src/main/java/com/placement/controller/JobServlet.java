
package com.placement.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.placement.dao.JobDao;
import com.placement.model.Admin;
import com.placement.model.Student;
import com.placement.model.Job;

@WebServlet("/JobServlet")
public class JobServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobDao jobDao;

    @Override
    public void init() throws ServletException {

        jobDao = new JobDao();

        System.out.println("JobServlet Initialized Successfully!");
    }

    // CHECK ADMIN LOGIN
    private Admin getLoggedInAdmin(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            return null;
        }

        return (Admin) session.getAttribute("loggedInAdmin");
    }

    // CHECK STUDENT LOGIN
    private Student getLoggedInStudent(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            return null;
        }

        return (Student) session.getAttribute("loggedInStudent");
    }

    // HANDLE GET REQUESTS
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Admin admin = getLoggedInAdmin(request);

        Student student = getLoggedInStudent(request);

        String action = request.getParameter("action");

        try {

            // DISPLAY ALL JOBS
            // BOTH ADMIN AND STUDENT CAN VIEW JOBS

            if (action == null || "list".equals(action)) {

                if (admin == null && student == null) {

                    response.sendRedirect(
                        request.getContextPath() + "/student-login.jsp");

                    return;
                }

                List<Job> jobs = jobDao.getAllJobs();

                request.setAttribute("jobs", jobs);

                if (admin != null) {

                    // ADMIN JOB MANAGEMENT PAGE

                    request.getRequestDispatcher("/admin-jobs.jsp")
                        .forward(request, response);

                } else {

                    // STUDENT JOB VIEW PAGE

                    request.getRequestDispatcher("/student-jobs.jsp")
                        .forward(request, response);
                }

                return;
            }

            // ADMIN ONLY OPERATIONS

            if (admin == null) {

                response.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "Only Admin can perform this operation.");

                return;
            }

            // OPEN NEW JOB FORM
            else if ("new".equals(action)) {

                request.setAttribute("job", new Job());

                request.getRequestDispatcher("/job-form.jsp")
                    .forward(request, response);

            }

            // EDIT EXISTING JOB
            else if ("edit".equals(action)) {

                int id = Integer.parseInt(
                    request.getParameter("id"));

                Job job = jobDao.getJobById(id);

                if (job == null) {

                    response.sendError(404, "Job not found");

                    return;
                }

                request.setAttribute("job", job);

                request.getRequestDispatcher("/job-form.jsp")
                    .forward(request, response);

            }

            else {

                response.sendError(400, "Invalid action");
            }

        } catch (NumberFormatException e) {

            response.sendError(400, "Invalid job ID");

        } catch (Exception e) {

            e.printStackTrace();

            throw new ServletException(
                "Unable to process job request", e);
        }
    }

    // HANDLE POST REQUESTS
    // ONLY ADMIN CAN ADD, UPDATE AND DELETE JOBS

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Admin admin = getLoggedInAdmin(request);

        if (admin == null) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Only Admin can perform this operation.");

            return;
        }

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {

            // ADD JOB
            if ("insert".equals(action)) {

                Job job = readJob(request);

                job.setPostedBy(admin.getAdminId());

                job.setStatus("OPEN");

                boolean result = jobDao.addJob(job);

                if (!result) {

                    throw new ServletException(
                        "Unable to save job.");
                }
            }

            // UPDATE JOB
            else if ("update".equals(action)) {

                Job job = readJob(request);

                job.setJobId(Integer.parseInt(
                    request.getParameter("jobId")));

                boolean result = jobDao.updateJob(job);

                if (!result) {

                    throw new ServletException(
                        "Unable to update job.");
                }
            }

            // DELETE JOB
            else if ("delete".equals(action)) {

                int id = Integer.parseInt(
                    request.getParameter("jobId"));

                boolean result = jobDao.deleteJob(id);

                if (!result) {

                    throw new ServletException(
                        "Unable to delete job. It may have applications.");
                }
            }

            else {

                response.sendError(400, "Invalid action");

                return;
            }

            response.sendRedirect(
                request.getContextPath() + "/JobServlet?action=list");

        } catch (NumberFormatException e) {

            response.sendError(
                400, "Please enter valid numeric values.");

        } catch (Exception e) {

            e.printStackTrace();

            throw new ServletException(
                "Job operation failed", e);
        }
    }

    // READ JOB FORM DATA
    private Job readJob(HttpServletRequest request) {

        Job job = new Job();

        job.setJobTitle(request.getParameter("jobTitle"));

        job.setCompanyName(request.getParameter("companyName"));

        job.setLocation(request.getParameter("location"));

        job.setJobType(request.getParameter("jobType"));

        job.setDescription(request.getParameter("description"));

        job.setEligibility(request.getParameter("eligibility"));

        job.setRequiredSkills(request.getParameter("requiredSkills"));

        String salary = request.getParameter("salaryLpa");

        if (salary != null && !salary.trim().isEmpty()) {

            job.setSalaryLpa(new BigDecimal(salary.trim()));
        }

        String deadline = request.getParameter("applicationDeadline");

        if (deadline != null && !deadline.trim().isEmpty()) {

            job.setApplicationDeadline(Date.valueOf(deadline));
        }

        String status = request.getParameter("status");

        if (status != null && !status.trim().isEmpty()) {

            job.setStatus(status);
        }

        return job;
    }
}
