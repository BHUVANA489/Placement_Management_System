
package com.placement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.placement.model.Application;
import com.placement.util.DBConnection;

public class ApplicationDao {

    // Apply for a job
    public String applyForJob(int studentId, int jobId,
                              String companyName) {

        String duplicateSql =
            "SELECT COUNT(*) FROM applications " +
            "WHERE student_id = ? AND job_id = ?";

        String eligibilitySql =
            "SELECT COUNT(*) FROM applications " +
            "WHERE student_id = ? " +
            "AND LOWER(TRIM(applied_company)) = LOWER(TRIM(?)) " +
            "AND applied_at >= DATE_SUB(NOW(), INTERVAL 6 MONTH)";

        String insertSql =
            "INSERT INTO applications " +
            "(student_id, job_id, applied_company) " +
            "VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                return "Database connection failed.";
            }

            // Check duplicate application
            try (PreparedStatement ps =
                    con.prepareStatement(duplicateSql)) {

                ps.setInt(1, studentId);
                ps.setInt(2, jobId);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        return "You have already applied for this job.";
                    }
                }
            }

            // Check six-month company restriction
            try (PreparedStatement ps =
                    con.prepareStatement(eligibilitySql)) {

                ps.setInt(1, studentId);
                ps.setString(2, companyName);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        return "You cannot apply to this company again " +
                               "within six months of your previous application.";
                    }
                }
            }

            // Insert application
            try (PreparedStatement ps =
                    con.prepareStatement(insertSql)) {

                ps.setInt(1, studentId);
                ps.setInt(2, jobId);
                ps.setString(3, companyName);

                int result = ps.executeUpdate();

                if (result > 0) {
                    return "SUCCESS";
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return "Unable to submit application. Please try again.";
        }

        return "Application could not be submitted.";
    }

    // Get applications belonging to one student
    public List<Application> getApplicationsByStudentId(int studentId)
            throws SQLException {

        List<Application> applications = new ArrayList<>();

        String sql =
            "SELECT a.application_id, a.student_id, a.job_id, " +
            "j.job_title, a.applied_company, a.applied_at, " +
            "a.application_status " +
            "FROM applications a " +
            "INNER JOIN jobs j ON a.job_id = j.job_id " +
            "WHERE a.student_id = ? " +
            "ORDER BY a.applied_at DESC";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, studentId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        Application application = new Application();

                        application.setApplicationId(
                            rs.getInt("application_id"));

                        application.setStudentId(
                            rs.getInt("student_id"));

                        application.setJobId(
                            rs.getInt("job_id"));

                        application.setJobTitle(
                            rs.getString("job_title"));

                        application.setAppliedCompany(
                            rs.getString("applied_company"));

                        application.setAppliedAt(
                            rs.getTimestamp("applied_at"));

                        application.setApplicationStatus(
                            rs.getString("application_status"));

                        applications.add(application);
                    }
                }
            }
        }

        return applications;
    }
}
