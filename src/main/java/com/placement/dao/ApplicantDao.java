package com.placement.dao;



import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.placement.util.DBConnection;

public class ApplicantDao {

    public List<Map<String, Object>> getAllApplicants() {

        List<Map<String, Object>> applicants =
                new ArrayList<>();

        String sql =
            "SELECT a.application_id, a.student_id, a.job_id, " +
            "a.applied_company, a.applied_at, a.application_status, " +
            "s.full_name, s.email, s.mobile, s.qualification, " +
            "s.college_name, s.graduation_year, s.skills, " +
            "j.job_title, j.location " +
            "FROM applications a " +
            "JOIN students s ON a.student_id = s.student_id " +
            "JOIN jobs j ON a.job_id = j.job_id " +
            "ORDER BY a.applied_at DESC";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new RuntimeException(
                    "Database connection failed.");
            }

            try (PreparedStatement ps =
                    con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> applicant =
                            new HashMap<>();

                    applicant.put("applicationId",
                            rs.getInt("application_id"));

                    applicant.put("studentId",
                            rs.getInt("student_id"));

                    applicant.put("jobId",
                            rs.getInt("job_id"));

                    applicant.put("company",
                            rs.getString("applied_company"));

                    applicant.put("appliedAt",
                            rs.getTimestamp("applied_at"));

                    applicant.put("status",
                            rs.getString("application_status"));

                    applicant.put("name",
                            rs.getString("full_name"));

                    applicant.put("email",
                            rs.getString("email"));

                    applicant.put("mobile",
                            rs.getString("mobile"));

                    applicant.put("qualification",
                            rs.getString("qualification"));

                    applicant.put("college",
                            rs.getString("college_name"));

                    applicant.put("graduationYear",
                            rs.getInt("graduation_year"));

                    applicant.put("skills",
                            rs.getString("skills"));

                    applicant.put("jobTitle",
                            rs.getString("job_title"));

                    applicant.put("location",
                            rs.getString("location"));

                    applicants.add(applicant);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return applicants;
    }
}
