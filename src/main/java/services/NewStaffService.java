package services;

import java.sql.Connection;

import com.mysql.jdbc.PreparedStatement;

import model.Staff;
import utils.DBConnection;

public class NewStaffService {
	public void regNewUser(Staff newstaff ) {
		String query ="Insert into staff(sfname,slname,email,password) values (?,?,?,?)";
		
		try {
        	Connection conn = DBConnection.getConnection();
        	PreparedStatement stmt = (PreparedStatement) conn.prepareStatement(query);

            stmt.setString(1, newstaff.getSfname());
            stmt.setString(2, newstaff.getSlname());
            stmt.setString(3, newstaff.getEmail());
            stmt.setString(4, newstaff.getPassword());
            stmt.executeUpdate();
        
		} catch (Exception e) {
			System.out.println(e);
		}
		
	}
}
