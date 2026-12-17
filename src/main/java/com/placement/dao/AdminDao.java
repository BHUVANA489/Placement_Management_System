
package com.placement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.placement.model.Admin;
import com.placement.util.DBConnection;
import com.placement.util.PasswordUtil;

public class AdminDao {

    // Check whether an admin already exists
    private boolean hasAdmin(Connection con) throws Exception {

        String sql = "SELECT COUNT(*) FROM admins";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            return rs.next() && rs.getInt(1) > 0;
        }
    }

    // Public method to check admin existence
    public boolean hasAdmin() throws Exception {

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new Exception("Database connection failed");
            }

            return hasAdmin(con);
        }
    }

    // Register the first admin only
    public boolean registerFirstAdmin(Admin admin, String password)
            throws Exception {

        String lockName = "placement_admin_registration";
        boolean lockAcquired = false;

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new Exception("Database connection failed");
            }

            try (PreparedStatement ps =
                    con.prepareStatement("SELECT GET_LOCK(?, 10)")) {

                ps.setString(1, lockName);

                try (ResultSet rs = ps.executeQuery()) {
                    lockAcquired = rs.next() && rs.getInt(1) == 1;
                }
            }

            if (!lockAcquired) {
                return false;
            }

            try {

                if (hasAdmin(con)) {
                    return false;
                }

                String hashedPassword =
                        PasswordUtil.hashPassword(password);

                String sql = "INSERT INTO admins "
                        + "(full_name, email, password_hash) "
                        + "VALUES (?, ?, ?)";

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setString(1, admin.getFullName());
                    ps.setString(2, admin.getEmail().trim().toLowerCase());
                    ps.setString(3, hashedPassword);

                    return ps.executeUpdate() == 1;
                }

            } finally {

                try (PreparedStatement ps =
                        con.prepareStatement("SELECT RELEASE_LOCK(?)")) {

                    ps.setString(1, lockName);

                    try (ResultSet rs = ps.executeQuery()) {
                        // Release the registration lock
                    }
                }
            }
        }
    }

    // Admin login using email and password
    public Admin login(String email, String password)
            throws Exception {

        String sql = "SELECT * FROM admins WHERE email = ?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new Exception("Database connection failed");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email.trim().toLowerCase());

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        String storedHash =
                                rs.getString("password_hash");

                        if (PasswordUtil.verifyPassword(
                                password, storedHash)) {

                            Admin admin = new Admin();

                            admin.setAdminId(rs.getInt("admin_id"));
                            admin.setFullName(rs.getString("full_name"));
                            admin.setEmail(rs.getString("email"));

                            return admin;
                        }
                    }
                }
            }
        }

        return null;
    }
}
