package ecommerce.users;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.http.HttpServletRequest;

import ecommerce.Preprdstatement;
import ecommerce.logincontroler;
import ecommerce.connection.connectionprovider;

public class UserOps {
	public static int insertUser(user users) throws SQLException
	{
		try {
			Connection con=connectionprovider.provideconnection();
			 Statement myStmt = con.createStatement();
			   
	         String sql = "insert into customers(email,password,name,contact) values ('"+users.getEmail()+"','"+users.getPassword()+"','"+users.getName()+"','"+users.getContact()+"');";
	         int i=myStmt.executeUpdate(sql);
	         if(i>0) {
	         PreparedStatement ps=Preprdstatement.returnpsfetch("select customerid from customers where email='"+users.getEmail()+"';");
	         ResultSet rs=ps.executeQuery();
	         if(rs.next())
	         {
	        	 ps=Preprdstatement.returnpsinsert_update("insert into cart(customerid) values("+rs.getInt(1)+");");
	        	 ps.executeUpdate();
	        	 
	        	 ps=Preprdstatement.returnpsinsert_update("insert into address values("+rs.getInt(1)+",'"+users.getAddress()+"');");
	        	 ps.executeUpdate();
	        	 
	        	 return 1;
	        	 
	         }
	         }
	         else
	        	 return 0;
	         
		} catch (ClassNotFoundException e) {
			System.out.println("user ops error");
			e.printStackTrace();
		}
		return 1;
		
	}

}
