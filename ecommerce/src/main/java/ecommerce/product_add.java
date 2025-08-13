package ecommerce;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import ecommerce.connection.connectionprovider;

@Controller
public class product_add {

	
	
	
	
	@RequestMapping("/productviewadd")
	public @ResponseBody String productviewadd(@RequestParam("id")String id,@RequestParam("quantity")String quant,HttpServletRequest request)
	{
		System.out.println("inside product view add function "+" id "+id+" quantity "+quant);
		try {
			Connection con=connectionprovider.provideconnection();
			PreparedStatement ps=con.prepareStatement("select productid,quantity from cart_items where productid="+id+" and cartid="+request.getSession().getAttribute("cartid")+";");
			ResultSet rs=ps.executeQuery();
			if(rs.next())
			{
				//System.out.println("quantity after update" +quantity);
				String sql="update cart_items set quantity="+quant+" where cartid="+request.getSession().getAttribute("cartid")+" and productid="+id+";";
				ps=con.prepareStatement(sql);
				ps.executeUpdate();
				
			}
			else
			{
				/* now we insert item into cart */
				Statement stmt=con.createStatement();
				String sql="insert into cart_items values("+request.getSession().getAttribute("cartid")+","+id+","+quant+");";
				stmt.executeUpdate(sql);
			}
			
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		return "true";
	}
	
	
	@RequestMapping("/productcheck")
	public @ResponseBody String check(@RequestParam("id") String id,HttpServletRequest request)
	{
		System.out.println("inside product check");
		try {
			PreparedStatement ps=Preprdstatement.returnpsfetch("select productid,quantity from cart_items where productid="+id+" and cartid="+request.getSession().getAttribute("cartid")+";");
			ResultSet rs=ps.executeQuery();
			if(rs.next())
				return "true";
			else 
				return "false";

		} catch (Exception e) {
			// TODO: handle exception
		}
		
		return "false";
	}
	
	
	
	@RequestMapping("/productviewupdate")
	public @ResponseBody void checkupdate(@RequestParam("quantity") String quantity,@RequestParam("id") String id,HttpServletRequest request)
	{
		
		try {
			PreparedStatement ps=Preprdstatement.returnpsinsert_update("update cart_items set quantity="+quantity+" where productid="+id+" and cartid="+request.getSession().getAttribute("cartid")+";");
			ps.executeUpdate();

		} catch (Exception e) {
			System.out.println("product view update error "+e.getMessage());
		}
		
		
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
