package services;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.*;
import com.mysql.jdbc.PreparedStatement;

import model.User;

import utils.DBConnection;




public class NewUserService {
	public void regNewUser(User newuser ) {
		String query ="Insert into user(ufname,ulname,email,password,Phone,address) values (?,?,?,?,?,?)";
		
		try {
        	Connection conn = DBConnection.getConnection();
        	PreparedStatement stmt = (PreparedStatement) conn.prepareStatement(query);

            stmt.setString(1, newuser.getFirstname());
            stmt.setString(2, newuser.getLastname());
            stmt.setString(3, newuser.getEmail());
            stmt.setString(4, newuser.getPassword());
            stmt.setString(5,newuser.getPhone());
            stmt.setString(6, newuser.getAddress());
            stmt.executeUpdate();
        
		} catch (Exception e) {
			System.out.println(e);
		}
		
	}
	public User validation(User user) {
	    User validUser = null;

	    String query = "SELECT * FROM user WHERE email = ? AND password = ?";
	    try (PreparedStatement statement = (PreparedStatement) DBConnection.getConnection().prepareStatement(query)) {
	        statement.setString(1, user.getEmail());
	        statement.setString(2, user.getPassword());

	        ResultSet rs = statement.executeQuery();

	        if (rs.next()) {
	            validUser = new User();
	            validUser.setEmail(rs.getString("email"));
	            validUser.setPassword(rs.getString("password"));
	            validUser.setFirstname(rs.getString("ufname")); 
	            validUser.setLastname(rs.getString("ulname")); 
	            validUser.setRole(rs.getString("role"));        // important for redirect
	        }
	    } catch (Exception e) {
	        e.printStackTrace(); // Log exception
	    }

	    return validUser;
	}
public User info(User newuser) {
    	
    	try {
    		String query = "SELECT * FROM user WHERE email='" + newuser.getEmail() + "'";
    		Statement statement=DBConnection.getConnection().createStatement();
    		ResultSet rs= statement.executeQuery(query);
    		if(rs.next()) {
    			newuser.setFirstname(rs.getString("ufname"));
    			newuser.setLastname(rs.getString("ulname"));
    			newuser.setEmail(rs.getString("email"));
    			newuser.setPhone(rs.getString("Phone"));
    			newuser.setAddress(rs.getString("address"));
    			return newuser;
    		}
		} catch (Exception e) {
			e.printStackTrace();
		}
    	return null;
    	
    }
	public void updateCustomer(User user) {
		try {
			String query="update user set ufname='"+user.getFirstname()+"',ulname='"+user.getLastname()+"',email='"+user.getEmail()+"',phone='"+user.getPhone()
			+"',address='"+user.getAddress()+"' where email='"+user.getEmail()+"'";
			Statement statement =DBConnection.getConnection().createStatement();
			statement.executeUpdate(query);
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
	}



	//user table
	public List<User> getAllUsers() {
	    List<User> users = new ArrayList<>();
	    try {
	        String query = "SELECT * FROM user";
	        Statement statement = DBConnection.getConnection().createStatement();
	        ResultSet rs = statement.executeQuery(query);

	        while (rs.next()) {
	            User user = new User();
	            user.setUid(rs.getInt("UID"));
	            user.setFirstname(rs.getString("ufname"));
	            user.setLastname(rs.getString("ulname"));
	            user.setEmail(rs.getString("email"));
	            user.setPhone(rs.getString("phone"));
	            user.setAddress(rs.getString("address"));
	            

	            users.add(user);
	        }
	    } catch (Exception e) {
	        e.printStackTrace(); 
	    }
	    return users;
	}

}
