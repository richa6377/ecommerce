package ecommerce;

import java.sql.Connection;

import ecommerce.connection.connectionprovider;

public class Preprdstatement {
	
	static java.sql.PreparedStatement ps=null;
	public static java.sql.PreparedStatement returnpsfetch(String query)
	{
		
		try {
			Connection con=connectionprovider.provideconnection();
			ps=con.prepareStatement(query);
			
		} catch (Exception e) {
			// TODO: handle exception
		}
		return ps;
	}
	
	public static java.sql.PreparedStatement returnpsinsert_update(String query)
	{
		try {
			Connection con=connectionprovider.provideconnection();
			ps=con.prepareStatement(query);
			
		} catch (Exception e) {
			
		}
		return ps;
	}
	

}
