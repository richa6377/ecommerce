package ecommerce;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import ecommerce.dash_cart.dataprovider;
import ecommerce.pojo.cart_items;
import ecommerce.pojo.customers;
import ecommerce.pojo.order_items;
import ecommerce.users.user;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.Date;

@Controller
public class myaccountcont {

	@RequestMapping("/details")
	public String details()
	{
		
	    
		
		
		
		return "myaccount";
		
	}
	
	
	@RequestMapping("/orders")
	public String ordetail(HttpServletRequest request,Model modal) throws SQLException
	{
		dataprovider dc=new dataprovider();
		ResultSet rs=dc.returnorder_items(request); 
		ArrayList<order_items> orderitem=new ArrayList<order_items>();
		while(rs.next())
		{
			order_items oi=new order_items();
			oi.setOrderid(rs.getString("orderid"));
			oi.setPrice(rs.getInt("product_price"));
			oi.setProductname(rs.getString("product_name"));
			oi.setQuantity(rs.getInt("quantity"));
			oi.setImage(rs.getString("product_image"));
			oi.setDate(rs.getDate("orderdate"));
			oi.setDod(rs.getDate("dod"));
			orderitem.add(oi);
		}
		//for current date
			Date date = new Date();
	      SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");
	       String str = formatter.format(date);
	      
	    modal.addAttribute("curdate",str);
	    
		modal.addAttribute("orderitems",orderitem);
	    return "order_details";
	}
	
	
	@RequestMapping("/orders_product_detail")
	public String opd(@RequestParam("id")String orderid,HttpServletRequest request,Model modal) throws SQLException
	{
		System.out.println("id is "+orderid);
		//dataprovider dc=new dataprovider();
		controllers c=new controllers();
		PreparedStatement ps=Preprdstatement.returnpsfetch("select orderid,product_name,quantity,p.productid,product_price,product_image from products p join order_items c where c.productid=p.productid and customerid="+request.getSession().getAttribute("customerid")+" and orderid='"+orderid+"';");
		ResultSet rs=ps.executeQuery();
		ArrayList<order_items> orderitem=new ArrayList<order_items>();
		while(rs.next())
		{
			order_items oi=new order_items();
			oi.setOrderid(rs.getString("orderid"));
			oi.setPrice(rs.getInt("product_price"));
			oi.setProductname(rs.getString("product_name"));
			oi.setQuantity(rs.getInt("quantity"));
			oi.setImage(rs.getString("product_image"));
			orderitem.add(oi);
		}
		modal.addAttribute("cart",orderitem);
		modal.addAttribute("orderid",orderitem.get(0).getOrderid());
		ps=Preprdstatement.returnpsfetch("select  (select sum(quantity*p.product_price)from order_items c join products p where c.productid=p.productid and orderid='"+orderid+"')from products p join order_items c where c.productid=p.productid and orderid='"+orderid+"';");
		rs=ps.executeQuery();
		if(rs.next())
			modal.addAttribute("totalamount",rs.getInt(1));
		return "productdetail_order";
	}
	
	@RequestMapping("/editprofile")
	public String edtprof(HttpServletRequest request,Model model)throws SQLException
	{
		 int customerid=(Integer)request.getSession().getAttribute("customerid");
		 
			customers custom=new customers();
			
			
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
				
				
				
				ArrayList<String> address=new ArrayList<String>();
				ps=Preprdstatement.returnpsfetch("select address from address where customerid="+customerid+";");
				rs=ps.executeQuery();
				while(rs.next())
				{
					address.add(rs.getString(1));
				}
				
				model.addAttribute("address",address);
				
			
		
			
			
		return "editprofile";
	}
	
	@RequestMapping(value="/editprofileupdate",method=RequestMethod.POST)
	@ResponseBody
	public String profupdate(@RequestParam("name") String fn,
			@RequestParam("phone") String pn,
			@RequestParam("email") String em,
			@RequestParam("address") String add,
			@RequestParam("selectedval") String selectedval,
			HttpServletRequest request) throws SQLException
	{
		/*
		 * String fn=request.getParameter("name"); String
		 * pn=request.getParameter("phone"); String em=request.getParameter("email");
		 * String add=request.getParameter("address");
		 */
		fn.trim(); pn.trim();em.trim();add.trim();
		int customerid=(Integer)request.getSession().getAttribute("customerid");
		System.out.println("name and contact are "+fn+pn);
		
		if(fn.isBlank()||pn.isBlank()||em.isBlank())
		{
			request.getSession().setAttribute("upstatus", "fail");
			
		}
		else
		{
			int i=0;
			PreparedStatement ps=null;
			PreparedStatement ps1=null;
			ps=Preprdstatement.returnpsinsert_update("update customers set name=?,contact=?,email=? where customerid=?");
			ps.setString(1, fn);
			ps.setString(2, pn);
			ps.setString(3,em);
			ps.setInt(4,customerid);
			if(!add.isBlank())
			{
				ps1=Preprdstatement.returnpsinsert_update("update address set address=? where customerid=? and address=?");
				ps1.setString(1,add);
				ps1.setInt(2,customerid);
				ps1.setString(3,selectedval);
			}
			i=ps.executeUpdate();
			int j=ps1.executeUpdate();
			if(i>0 && j>0)
				request.getSession().setAttribute("upstatus", "pass");
			else
				request.getSession().setAttribute("upstatus", "fail");
		}
		 
		
		return "true";
	}
	@RequestMapping(value="/add_address",method = RequestMethod.POST)
	@ResponseBody
	public String addaddress(@RequestParam("address") String address,HttpServletRequest request) throws SQLException
	{
		int customerid=(Integer)request.getSession().getAttribute("customerid");
		PreparedStatement ps=Preprdstatement.returnpsinsert_update("insert into address values(?,?);");
		ps.setInt(1, customerid);
		ps.setString(2, address);
		int i=ps.executeUpdate();
		if(i>0)
			return "true";
		
		return "false";
	}
	
	@RequestMapping("/logout")
	public String log()
	{
		return "logout";
	}
	
	
	
	
}
