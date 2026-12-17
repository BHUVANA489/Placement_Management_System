
package com.placement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.placement.model.Candidate;
import com.placement.util.DBConnection;

public class CandidateDao {

    // 1. ADD CANDIDATE
    public boolean addCandidate(Candidate c) {

        String sql = "INSERT INTO candidates "
                + "(full_name, email, mobile, gender, qualification, "
                + "college_name, graduation_year, skills, experience, "
                + "placement_status, company_name, package_lpa) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getFullName());
            ps.setString(2, c.getEmail());
            ps.setString(3, c.getMobile());
            ps.setString(4, c.getGender());
            ps.setString(5, c.getQualification());
            ps.setString(6, c.getCollegeName());
            ps.setInt(7, c.getGraduationYear());
            ps.setString(8, c.getSkills());
            ps.setBigDecimal(9, c.getExperience());
            ps.setString(10, c.getPlacementStatus());
            ps.setString(11, c.getCompanyName());
            ps.setBigDecimal(12, c.getPackageLpa());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("ADD CANDIDATE ERROR:");
            e.printStackTrace();
        }

        return false;
    }


    // 2. GET ALL CANDIDATES
    public List<Candidate> getAllCandidates() {

        List<Candidate> list = new ArrayList<>();

        String sql = "SELECT * FROM candidates ORDER BY candidate_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            System.out.println("DAO: Database connected");

            while (rs.next()) {

                Candidate c = new Candidate();

                c.setCandidateId(rs.getInt("candidate_id"));
                c.setFullName(rs.getString("full_name"));
                c.setEmail(rs.getString("email"));
                c.setMobile(rs.getString("mobile"));
                c.setGender(rs.getString("gender"));
                c.setQualification(rs.getString("qualification"));
                c.setCollegeName(rs.getString("college_name"));
                c.setGraduationYear(rs.getInt("graduation_year"));
                c.setSkills(rs.getString("skills"));
                c.setExperience(rs.getBigDecimal("experience"));
                c.setPlacementStatus(rs.getString("placement_status"));
                c.setCompanyName(rs.getString("company_name"));
                c.setPackageLpa(rs.getBigDecimal("package_lpa"));

                list.add(c);

                System.out.println(
                    "Candidate found: " + c.getFullName()
                );
            }

            System.out.println("Total candidates: " + list.size());

        } catch (Exception e) {
            System.out.println("GET ALL CANDIDATES ERROR:");
            e.printStackTrace();
        }

        return list;
    }


    // 3. GET CANDIDATE BY ID
    public Candidate getCandidateById(int id) {

        Candidate c = null;

        String sql = "SELECT * FROM candidates WHERE candidate_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    c = new Candidate();

                    c.setCandidateId(rs.getInt("candidate_id"));
                    c.setFullName(rs.getString("full_name"));
                    c.setEmail(rs.getString("email"));
                    c.setMobile(rs.getString("mobile"));
                    c.setGender(rs.getString("gender"));
                    c.setQualification(rs.getString("qualification"));
                    c.setCollegeName(rs.getString("college_name"));
                    c.setGraduationYear(rs.getInt("graduation_year"));
                    c.setSkills(rs.getString("skills"));
                    c.setExperience(rs.getBigDecimal("experience"));
                    c.setPlacementStatus(rs.getString("placement_status"));
                    c.setCompanyName(rs.getString("company_name"));
                    c.setPackageLpa(rs.getBigDecimal("package_lpa"));
                }
            }

        } catch (Exception e) {
            System.out.println("GET CANDIDATE BY ID ERROR:");
            e.printStackTrace();
        }

        return c;
    }


    // 4. UPDATE CANDIDATE
    public boolean updateCandidate(Candidate c) {

        String sql = "UPDATE candidates SET "
                + "full_name=?, email=?, mobile=?, gender=?, "
                + "qualification=?, college_name=?, graduation_year=?, "
                + "skills=?, experience=?, placement_status=?, "
                + "company_name=?, package_lpa=? "
                + "WHERE candidate_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getFullName());
            ps.setString(2, c.getEmail());
            ps.setString(3, c.getMobile());
            ps.setString(4, c.getGender());
            ps.setString(5, c.getQualification());
            ps.setString(6, c.getCollegeName());
            ps.setInt(7, c.getGraduationYear());
            ps.setString(8, c.getSkills());
            ps.setBigDecimal(9, c.getExperience());
            ps.setString(10, c.getPlacementStatus());
            ps.setString(11, c.getCompanyName());
            ps.setBigDecimal(12, c.getPackageLpa());
            ps.setInt(13, c.getCandidateId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("UPDATE CANDIDATE ERROR:");
            e.printStackTrace();
        }

        return false;
    }


    // 5. DELETE CANDIDATE
    public boolean deleteCandidate(int id) {

        String sql = "DELETE FROM candidates WHERE candidate_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("DELETE CANDIDATE ERROR:");
            e.printStackTrace();
        }

        return false;
    }
}
