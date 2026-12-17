package com.placement.dao;




import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.placement.model.Job;
import com.placement.util.DBConnection;

public class JobDao {

    // ADD NEW JOB
    public boolean addJob(Job job) {

        String sql = "INSERT INTO jobs "
                + "(job_title, company_name, location, job_type, "
                + "description, eligibility, required_skills, "
                + "salary_lpa, application_deadline, status, posted_by) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (con == null) {
                throw new Exception("Database connection failed");
            }

            ps.setString(1, job.getJobTitle());
            ps.setString(2, job.getCompanyName());
            ps.setString(3, job.getLocation());
            ps.setString(4, job.getJobType());
            ps.setString(5, job.getDescription());
            ps.setString(6, job.getEligibility());
            ps.setString(7, job.getRequiredSkills());
            ps.setBigDecimal(8, job.getSalaryLpa());

            if (job.getApplicationDeadline() != null) {
                ps.setDate(9, job.getApplicationDeadline());
            } else {
                ps.setNull(9, java.sql.Types.DATE);
            }

            ps.setString(10, job.getStatus());
            ps.setInt(11, job.getPostedBy());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // DISPLAY ALL JOBS
    public List<Job> getAllJobs() {

        List<Job> jobs = new ArrayList<>();

        String sql = "SELECT * FROM jobs ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                jobs.add(mapJob(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return jobs;
    }

    // GET JOB BY ID
    public Job getJobById(int jobId) {

        String sql = "SELECT * FROM jobs WHERE job_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, jobId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapJob(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // UPDATE JOB
    public boolean updateJob(Job job) {

        String sql = "UPDATE jobs SET job_title=?, company_name=?, "
                + "location=?, job_type=?, description=?, eligibility=?, "
                + "required_skills=?, salary_lpa=?, application_deadline=?, "
                + "status=? WHERE job_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, job.getJobTitle());
            ps.setString(2, job.getCompanyName());
            ps.setString(3, job.getLocation());
            ps.setString(4, job.getJobType());
            ps.setString(5, job.getDescription());
            ps.setString(6, job.getEligibility());
            ps.setString(7, job.getRequiredSkills());
            ps.setBigDecimal(8, job.getSalaryLpa());

            if (job.getApplicationDeadline() != null) {
                ps.setDate(9, job.getApplicationDeadline());
            } else {
                ps.setNull(9, java.sql.Types.DATE);
            }

            ps.setString(10, job.getStatus());
            ps.setInt(11, job.getJobId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // DELETE JOB
    public boolean deleteJob(int jobId) {

        String sql = "DELETE FROM jobs WHERE job_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, jobId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // CONVERT DATABASE ROW INTO JOB OBJECT
    private Job mapJob(ResultSet rs) throws Exception {

        Job job = new Job();

        job.setJobId(rs.getInt("job_id"));
        job.setJobTitle(rs.getString("job_title"));
        job.setCompanyName(rs.getString("company_name"));
        job.setLocation(rs.getString("location"));
        job.setJobType(rs.getString("job_type"));
        job.setDescription(rs.getString("description"));
        job.setEligibility(rs.getString("eligibility"));
        job.setRequiredSkills(rs.getString("required_skills"));
        job.setSalaryLpa(rs.getBigDecimal("salary_lpa"));
        job.setApplicationDeadline(rs.getDate("application_deadline"));
        job.setStatus(rs.getString("status"));
        job.setPostedBy(rs.getInt("posted_by"));
        job.setCreatedAt(rs.getTimestamp("created_at"));

        return job;
    }
}
