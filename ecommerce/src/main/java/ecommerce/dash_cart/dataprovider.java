package ecommerce.dash_cart;
import java.net.http.HttpRequest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import com.mysql.cj.Session;

import ecommerce.Preprdstatement;
import ecommerce.logincontroler;
import ecommerce.connection.connectionprovider;
import ecommerce.pojo.Product;

public class dataprovider {
	//Connection con=connectionprovider.provideconnection();
	PreparedStatement ps1=null;
	public int returnnocart(HttpServletRequest request)
	{int result=0;
		try {
			Connection con=connectionprovider.provideconnection();
			System.out.println("return cart "+request.getSession().getAttribute("cartid"));
		    ps1=con.prepareStatement("select count(*) from  cart_items  where cartid="+request.getSession().getAttribute("cartid")+";");
			ResultSet rs=ps1.executeQuery();
			if(rs.next())
				result=rs.getInt(1);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			
		}
		return result;
	}
	
	public ResultSet returncart(HttpServletRequest request)
	{
		HttpSession session=request.getSession();
		ResultSet rs=null;
		try {
			
			Connection con=connectionprovider.provideconnection();
			System.out.println("return cart "+session.getAttribute("cartid"));
		    ps1=con.prepareStatement("select product_name,quantity,p.productid,product_price,product_image from products p join cart_items c where c.productid=p.productid and cartid="+session.getAttribute("cartid")+";");
		    
			 rs=ps1.executeQuery();
				/*
				 * if(rs.next()) return rs;
				 */
		}catch(Exception e)
		{
			System.out.println("returncart error "+e.getMessage());
		}
		return rs;
		
	}
	public ResultSet returnorder_items(HttpServletRequest request) throws SQLException
	{
		ResultSet rs=null;
		
			ps1=Preprdstatement.returnpsfetch("SELECT distinct c.orderid,product_name,quantity,p.productid,product_price,"
					+ "product_image,orderdate,DATE_ADD(orderdate, INTERVAL 4 DAY) as dod"
					+ "  FROM products p "
					+ " INNER JOIN order_items c ON c.productid=p.productid"
					+ " JOIN orders o ON o.customerid=c.customerid"
					+ " WHERE c.customerid="+request.getSession().getAttribute("customerid")+" order by orderdate desc;");
			rs=ps1.executeQuery();
			
		
		return rs;
	}
	
	public ArrayList<Product> returnproductbycategory(String category) throws Exception
	{
		ArrayList<Product> list=new ArrayList<Product>();
		ps1=Preprdstatement.returnpsfetch("select * from products where category regexp '"+category+"';");
		ResultSet rs=ps1.executeQuery();
		while(rs.next())
		{
			Product p=new Product();
			p.setProductImage(rs.getString("product_image"));
			p.setProductName(rs.getString(2));
			p.setCategory(rs.getString("category"));
			p.setProductId(rs.getString("productid"));
			list.add(p);
			
		}
		
		
		return list;
	}
	
	
	
}
