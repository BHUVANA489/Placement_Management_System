
package com.placement.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.placement.dao.CandidateDao;
import com.placement.model.Candidate;

@WebServlet("/CandidateServlet")
public class CandidateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CandidateDao dao;

    // Initialize DAO
    @Override
    public void init() throws ServletException {

        dao = new CandidateDao();

        System.out.println("CandidateServlet Initialized Successfully!");
    }

    // Handle GET requests
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        System.out.println("GET REQUEST RECEIVED");
        System.out.println("Action: " + action);

        try {

            // DISPLAY ALL CANDIDATES
            if (action == null || action.equals("list")) {

                System.out.println("Fetching candidates...");

                List<Candidate> candidates = dao.getAllCandidates();

                System.out.println("Total candidates received: "
                        + candidates.size());

                request.setAttribute("candidateList", candidates);

                System.out.println("Forwarding to candidate-list.jsp");

                request.getRequestDispatcher("/candidate-list.jsp")
                        .forward(request, response);

            }

            // OPEN ADD CANDIDATE FORM
            else if (action.equals("new")) {

                request.setAttribute("candidate", new Candidate());

                request.getRequestDispatcher("/candidate-form.jsp")
                        .forward(request, response);

            }

            // OPEN EDIT CANDIDATE FORM
            else if (action.equals("edit")) {

                int id = Integer.parseInt(
                        request.getParameter("id"));

                Candidate candidate = dao.getCandidateById(id);

                if (candidate == null) {

                    response.sendError(
                            HttpServletResponse.SC_NOT_FOUND,
                            "Candidate not found");

                    return;
                }

                request.setAttribute("candidate", candidate);

                request.getRequestDispatcher("/candidate-form.jsp")
                        .forward(request, response);

            }

            else {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action");

            }

        } catch (Exception e) {

            System.out.println("GET REQUEST ERROR:");

            e.printStackTrace();

            throw new ServletException(
                    "Unable to process GET request", e);
        }
    }

    // Handle POST requests
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        System.out.println("POST REQUEST RECEIVED");
        System.out.println("Action: " + action);

        try {

            // ADD CANDIDATE
            if ("insert".equals(action)) {

                Candidate candidate = readCandidate(request);

                boolean result = dao.addCandidate(candidate);

                System.out.println("Candidate Insert Result: " + result);

            }

            // UPDATE CANDIDATE
            else if ("update".equals(action)) {

                Candidate candidate = readCandidate(request);

                candidate.setCandidateId(
                        Integer.parseInt(
                                request.getParameter("candidateId")));

                boolean result = dao.updateCandidate(candidate);

                System.out.println("Candidate Update Result: " + result);

            }

            // DELETE CANDIDATE
            else if ("delete".equals(action)) {

                int id = Integer.parseInt(
                        request.getParameter("candidateId"));

                boolean result = dao.deleteCandidate(id);

                System.out.println("Candidate Delete Result: " + result);

            }

            else {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action");

                return;
            }

            // REDIRECT TO CANDIDATE LIST
            response.sendRedirect(
                    request.getContextPath()
                    + "/CandidateServlet?action=list");

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Please enter valid numeric values.");

        } catch (Exception e) {

            System.out.println("POST REQUEST ERROR:");

            e.printStackTrace();

            throw new ServletException(
                    "Unable to process candidate request", e);
        }
    }

    // READ CANDIDATE DETAILS
    private Candidate readCandidate(HttpServletRequest request) {

        Candidate c = new Candidate();

        c.setFullName(request.getParameter("fullName"));

        c.setEmail(request.getParameter("email"));

        c.setMobile(request.getParameter("mobile"));

        c.setGender(request.getParameter("gender"));

        c.setQualification(request.getParameter("qualification"));

        c.setCollegeName(request.getParameter("collegeName"));

        c.setGraduationYear(
                Integer.parseInt(
                        request.getParameter("graduationYear")));

        c.setSkills(request.getParameter("skills"));

        String experience = request.getParameter("experience");

        c.setExperience(
                experience == null || experience.trim().isEmpty()
                ? null : new BigDecimal(experience.trim()));

        c.setPlacementStatus(
                request.getParameter("placementStatus"));

        c.setCompanyName(request.getParameter("companyName"));

        String packageLpa = request.getParameter("packageLpa");

        c.setPackageLpa(
                packageLpa == null || packageLpa.trim().isEmpty()
                ? null : new BigDecimal(packageLpa.trim()));

        return c;
    }
}
