package services;

import model.Staff;
import utils.DBConnection;

import java.sql.*;
import java.util.*;

public class StaffServices {

    public List<Staff> getAllStaff() throws Exception {
        List<Staff> staffList = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM new_table");

        while (rs.next()) {
            Staff staff = new Staff();
            staff.setEmail(rs.getString("email"));
            staff.setSfname(rs.getString("sfname"));
            staff.setSlname(rs.getString("slname"));
            staff.setRole(rs.getString("role"));
            staff.setStaffID(rs.getInt("staffID"));
            staffList.add(staff);
        }

        conn.close();
        return staffList;
    }
    
    public class StaffService {
        private final String DB_URL = "jdbc:mysql://localhost:3306/helpdesk_db";
        private final String DB_USER = "root";
        private final String DB_PASS = "123456";

        public List<Staff> getAllStaff() {
            List<Staff> staffList = new ArrayList<>();
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

                String sql = "SELECT * FROM admin ";
                PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery();

                while (rs.next()) {
                    Staff staff = new Staff();
                    staff.setStaffID(rs.getInt("staffID"));
                    staff.setSfname(rs.getString("sfname"));
                    staff.setSlname(rs.getString("slname"));
                    staff.setEmail(rs.getString("email"));
                    staff.setPassword(rs.getString("password"));
                    staff.setRole(rs.getString("role"));
                    staffList.add(staff);
                }

                rs.close();
                stmt.close();
                conn.close();

            } catch (Exception e) {
                e.printStackTrace();
            }
            return staffList;
        }
    }


    public boolean updateStaff(Staff staff) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "UPDATE new_table SET sfname=?, slname=?, role=? WHERE email=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, staff.getSfname());
        ps.setString(2, staff.getSlname());
        ps.setString(3, staff.getRole());
        ps.setString(4, staff.getEmail());

        int rows = ps.executeUpdate();
        conn.close();
        return rows > 0;
    }

    public boolean deleteStaff(String email) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "DELETE FROM admin  WHERE email=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, email);
        int rows = ps.executeUpdate();
        conn.close();
        return rows > 0;
    }
}
