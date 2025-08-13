package ecommerce;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.json.JSONObject;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;

import ecommerce.dash_cart.dataprovider;
import ecommerce.pojo.cart_items;
import ecommerce.pojo.customers;

@Controller
public class checkout {
	int customerid=0;
	HttpServletRequest req;
	@RequestMapping("/checkout")
	public String check(HttpServletRequest request,Model model)
	{
		 customerid=(Integer)request.getSession().getAttribute("customerid");
		 req=request;
		
		ArrayList<cart_items> cartitems=new ArrayList<cart_items>();
		customers custom=new customers();
		
		try {
			PreparedStatement ps=Preprdstatement.returnpsfetch("select * from customers where customerid="+customerid+";");
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				custom.setCustomerid(rs.getInt(1));
				custom.setEmail(rs.getString(2));
				custom.setPassword(rs.getString(3));
				custom.setName(rs.getString(4));
				custom.setContact(rs.getString(5));
			}
			model.addAttribute("customer",custom);
			
			
			dataprovider di=new dataprovider();
			rs=di.returncart(request);
			
			while(rs.next())
			{
				cart_items ci=new cart_items();
				
				ci.setProductname(rs.getString("product_name"));
				ci.setQuantity(rs.getInt("quantity"));
				ci.setPrice(rs.getInt("product_price"));
				ci.setProductid(rs.getInt("productid"));
				cartitems.add(ci);
			}
			model.addAttribute("cart",cartitems);
			
			ArrayList<String> address=new ArrayList<String>();
			ps=Preprdstatement.returnpsfetch("select address from address where customerid="+customerid+";");
			rs=ps.executeQuery();
			while(rs.next())
			{
				address.add(rs.getString(1));
			}
			
			model.addAttribute("address",address);
			
			
			controllers co=new controllers();
			
			model.addAttribute("totalamount",co.totalamount(request));
		} catch (Exception e) {
			// TODO: handle exception
		}
		return "checkout";
	}
	
	@RequestMapping("/payment")
	@ResponseBody 
	public String payment(@RequestParam("amount") String amount,HttpServletRequest request)
	{
		controllers ci=new controllers();
		System.out.println("inside payment method");
		
		int amountt= ci.returntotalamount(request)+200;
		Order order=null;
		  try {
		   RazorpayClient rj=new RazorpayClient("rzp_test_v3CM9bRkb98HeI","N43SPaP7trNgcWYyt8bB66f9");
		
		   JSONObject orderRequest = new JSONObject();
		     orderRequest.put("amount",amountt*100); // amount in the smallest currency unit
		     orderRequest.put("currency", "INR");
		     orderRequest.put("receipt", "order_rcptid_11");

		     order = rj.Orders.create(orderRequest);
		     JSONObject jsonObject = new JSONObject(String.valueOf(order));
		     String id = jsonObject.getString("id");
		      
		     request.getSession().setAttribute("orderid",id);
		     
		     //System.out.println("value of order id is "+request.getSession().getAttribute("orderid"));
		    
		    
		     
		  }catch(Exception e)
		  {
			  System.out.println(" Order generation error "+e.getMessage());
		  }
		return order.toString();
	}
	
	
}
