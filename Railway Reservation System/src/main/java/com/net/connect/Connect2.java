package com.net.connect;

import com.net.provider.Provider2;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Connection;

public class Connect2 implements Provider2 {
	
	static Connection con = null;
	public static Connection getConnection() {
		
		try {
			Class.forName(dclass);
			con = DriverManager.getConnection(url,username,password);
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return con;
	}
	public static void main(String[] args) {
		Connection testCon = getConnection();
		if (testCon != null) {
			System.out.println("✅ Database connection successful!");
			try {
				testCon.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		} else {
			System.out.println("❌ Failed to connect to the database.");
		}
	}


}