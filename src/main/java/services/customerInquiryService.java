package services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.customerInquiry;
import utils.DBConnection;

public class customerInquiryService {

    public void newInquiry(customerInquiry newinqry) {
        String query = "INSERT INTO customerinquiry (inquiry, email, phone) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, newinqry.getInquiry());
            stmt.setString(2, newinqry.getEmail());
            stmt.setString(3, newinqry.getPhone());
            stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

   
	public List<customerInquiry> getInquiriesByEmail(String email) {
        List<customerInquiry> inquiries = new ArrayList<>();
        
        String query = "SELECT inquiry, reply, email, phone FROM customerinquiry WHERE email = 'ravindupathirana@gmail.com'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

        	ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                customerInquiry inquiry = new customerInquiry();
                inquiry.setInquiry(rs.getString("inquiry"));
                inquiry.setReply(rs.getString("reply"));
                inquiry.setEmail(rs.getString("email"));
                inquiry.setPhone(rs.getString("phone"));
                inquiries.add(inquiry);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return inquiries;
    }

}

	

	

