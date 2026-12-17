
package com.placement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.security.SecureRandom;
import java.security.spec.KeySpec;
import java.util.Base64;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

import com.placement.model.Student;
import com.placement.util.DBConnection;

public class StudentDao {

    // Password hashing using PBKDF2
    private String hashPassword(String password) throws Exception {

        if (password == null || password.isEmpty()) {
            throw new IllegalArgumentException("Password cannot be empty");
        }

        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);

        KeySpec spec = new PBEKeySpec(
            password.toCharArray(), salt, 120000, 256
        );

        SecretKeyFactory factory =
            SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

        byte[] hash = factory.generateSecret(spec).getEncoded();

        return Base64.getEncoder().encodeToString(salt)
            + ":"
            + Base64.getEncoder().encodeToString(hash);
    }

    // Verify Password
    private boolean verifyPassword(
            String password, String storedHash) throws Exception {

        if (password == null || storedHash == null) {
            return false;
        }

        String[] parts = storedHash.split(":");

        if (parts.length != 2) {
            return false;
        }

        byte[] salt;
        byte[] originalHash;

        try {
            salt = Base64.getDecoder().decode(parts[0]);
            originalHash = Base64.getDecoder().decode(parts[1]);
        } catch (IllegalArgumentException e) {
            return false;
        }

        if (salt.length != 16 || originalHash.length != 32) {
            return false;
        }

        KeySpec spec = new PBEKeySpec(
            password.toCharArray(), salt, 120000, 256
        );

        SecretKeyFactory factory =
            SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

        byte[] newHash = factory.generateSecret(spec).getEncoded();

        return java.security.MessageDigest.isEqual(
            originalHash, newHash
        );
    }

    // Student Registration
    public boolean registerStudent(Student student) {

        String sql = "INSERT INTO students "
            + "(full_name, email, password_hash, mobile, "
            + "qualification, college_name, graduation_year, skills) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed");
            }

            String hashedPassword =
                hashPassword(student.getPasswordHash());

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, student.getFullName());
                ps.setString(2, student.getEmail());
                ps.setString(3, hashedPassword);
                ps.setString(4, student.getMobile());
                ps.setString(5, student.getQualification());
                ps.setString(6, student.getCollegeName());
                ps.setInt(7, student.getGraduationYear());
                ps.setString(8, student.getSkills());

                return ps.executeUpdate() > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Student Login
    public Student loginStudent(String email, String password) {

        String sql = "SELECT * FROM students WHERE email = ?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        String storedHash =
                            rs.getString("password_hash");

                        if (verifyPassword(password, storedHash)) {

                            Student student = new Student();

                            student.setStudentId(
                                rs.getInt("student_id"));

                            student.setFullName(
                                rs.getString("full_name"));

                            student.setEmail(
                                rs.getString("email"));

                            student.setMobile(
                                rs.getString("mobile"));

                            student.setQualification(
                                rs.getString("qualification"));

                            student.setCollegeName(
                                rs.getString("college_name"));

                            student.setGraduationYear(
                                rs.getInt("graduation_year"));

                            student.setSkills(
                                rs.getString("skills"));

                            return student;
                        }
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // Get Student By ID
    public Student getStudentById(int studentId) {

        String sql =
            "SELECT * FROM students WHERE student_id = ?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, studentId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        Student student = new Student();

                        student.setStudentId(
                            rs.getInt("student_id"));

                        student.setFullName(
                            rs.getString("full_name"));

                        student.setEmail(
                            rs.getString("email"));

                        student.setMobile(
                            rs.getString("mobile"));

                        student.setQualification(
                            rs.getString("qualification"));

                        student.setCollegeName(
                            rs.getString("college_name"));

                        student.setGraduationYear(
                            rs.getInt("graduation_year"));

                        student.setSkills(
                            rs.getString("skills"));

                        return student;
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}
