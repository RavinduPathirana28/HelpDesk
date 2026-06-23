package services;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import com.mysql.jdbc.PreparedStatement;

import model.SInquiry;
import utils.DBConnection;

public class SInquiryService {
	public void SInquiry(SInquiry newinquiry) {
		String query = "Insert into sinquiry(email,subject,message) values (?,?,?)";
		
		try {
        	Connection conn = DBConnection.getConnection();
        	PreparedStatement stmt = (PreparedStatement) conn.prepareStatement(query);

            stmt.setString(1, newinquiry.getEmail());
            stmt.setString(2, newinquiry.getSubject());
            stmt.setString(3, newinquiry.getMessage());
            stmt.executeUpdate();
        
		} catch (Exception e) {
			System.out.println(e);
		}
	}
	
	public ArrayList<SInquiry>getAllSInquiry(){ 
		try {
			ArrayList<SInquiry>listSI = new ArrayList<SInquiry>();
			
			String query = "SELECT*FROM sinquiry";

			Statement statement = DBConnection.getConnection().createStatement();
			ResultSet rs = statement.executeQuery(query);
			
			while (rs.next()) {
				SInquiry SI = new SInquiry();
				
				
				SI.setIID(rs.getInt("IID"));
				SI.setEmail(rs.getString("email"));
				SI.setSubject(rs.getString("subject"));
				SI.setMessage(rs.getString("message"));
				
				listSI.add(SI);
			}
			
			return listSI;
			
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
}
