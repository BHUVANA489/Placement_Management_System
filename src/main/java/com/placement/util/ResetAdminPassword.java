package com.placement.util;




import java.sql.Connection;
import java.sql.PreparedStatement;

public class ResetAdminPassword {

    public static void main(String[] args) {

        String email = "admin@portal.com";
        String newPassword = "Admin@3001";

        String sql =
            "UPDATE admins SET password_hash = ? WHERE email = ?";

        try (Connection con = DBConnection.getConnection()) {

            String hashedPassword =
                PasswordUtil.hashPassword(newPassword);

            try (PreparedStatement ps =
                    con.prepareStatement(sql)) {

                ps.setString(1, hashedPassword);
                ps.setString(2, email);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    System.out.println(
                        "Admin password reset successfully!"
                    );
                } else {
                    System.out.println(
                        "Admin email not found!"
                    );
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
