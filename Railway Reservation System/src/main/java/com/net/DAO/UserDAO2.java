package com.net.DAO;

import com.net.bean.UserBean2;

import com.net.connect.Connect2;
import java.sql.*;

public class UserDAO2 {
 
  private static Connection con;
private static PreparedStatement ps;
private static ResultSet rs;
private static int status;

public static int Register(UserBean2 ub) {
    Connection con = null;
    PreparedStatement ps = null;
    int status = 0;
    
    try {
      con = Connect2.getConnection();
      if (con == null) {
        System.err.println("Database connection is null!");
        return 0;
      }
      
      String sql = "insert into users (username, password, fullName, email, dob, city, mobile, aadharNumber) values (?,?,?,?,?,?,?,?)";
      
      ps = con.prepareStatement(sql);
      ps.setString(1, ub.getUsername());
      ps.setString(2, ub.getPassword());
      ps.setString(3, ub.getFullName());
      ps.setString(4, ub.getEmail());
      ps.setString(5, ub.getDob());
      ps.setString(6, ub.getCity());
      ps.setString(7, ub.getMobile());
      ps.setString(8, ub.getAadharNumber());
      
      status = ps.executeUpdate();
      
    } catch(Exception e) {
      e.printStackTrace();
    } finally {
      try {
        if (ps != null) ps.close();
        if (con != null) con.close();
      } catch (SQLException e) {
        e.printStackTrace();
      }
    }
    
    return status;
  }
  
  public static int Login(UserBean2 ub) {
		 try {
			  con = Connect2.getConnection();
			  
//			  String sql = "select * from user_tb where username='"+ub.getUsername()+"' and password='"+ub.getPassword()+"'";
//			  
//st = con.createStatement();
//		
//rs = st.executeQuery(sql);
//
//if(rs.next()) {
//	status = 1;
//}
//else
//	status = 0;
			  
			  
String sql = "select * from users where username=? and password=?";  
			  ps = con.prepareStatement(sql);
			  ps.setString(1, ub.getUsername());
			  ps.setString(2, ub.getPassword());
			  
		     rs = ps.executeQuery();
		     
		     if(rs.next())
		    	 status =1;
		     else
		    	 status = 0;
			 }
			 catch(Exception e) {
				 e.printStackTrace();
			 }
			  return status;
		  }
}