package ecommerce;

import java.net.http.HttpRequest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import javax.security.auth.message.callback.PrivateKeyCallback.Request;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import ecommerce.connection.connectionprovider;
import ecommerce.dash_cart.dataprovider;
import ecommerce.pojo.Product;
import ecommerce.pojo.cart_items;
import ecommerce.users.user;

@Controller
public class controllers {
	
	@RequestMapping("/")
	public String ho()
	{
		return "login";
	}
	
	@RequestMapping("/home")
	public String home(Model model) throws SQLException
	{
		model.addAttribute("name","Prateek Jairamani");
		return "index";
	}
	
	@RequestMapping("/about")
	public ModelAndView about()
	{
		ModelAndView mav=new ModelAndView();
		mav.addObject("rollno",1001);
		mav.setViewName("about");
		ArrayList<Integer> li=new ArrayList<Integer>();
		li.add(10);li.add(20);li.add(30);li.add(40);li.add(50);li.add(60);li.add(70);
		mav.addObject("list",li);
		
		return mav;
	}
	@RequestMapping(path = "/drawpat",method = RequestMethod.POST)
	public String drawpat(@ModelAttribute user users,Model model)
	{
		System.out.println("inside drawpat function");
		System.out.println(users.getRows());
		return "about";
			
	}
	@RequestMapping("/login")
	public String login()
	{
		return "login";
	}
	
	@RequestMapping("/dashboard")
	public String dash(Model model,HttpServletRequest request)
	{
		int limit=Product.getkitterecord();
		System.out.println("inside dashboard ");
		int count=0;
		PreparedStatement ps=null;
		try {
			Connection con=connectionprovider.provideconnection();
			
			PreparedStatement ps10=Preprdstatement.returnpsfetch("select count(*) from products");
			ResultSet rs10=ps10.executeQuery();
			if(rs10.next())
				count=rs10.getInt(1);
			
			
			//System.out.println("value of page inside dashboard page is "+request.getSession().getAttribute("pageno"));
			/* for product display at dashboard */
			if(request.getSession().getAttribute("pageno")==null)
				ps=con.prepareStatement("select * from products limit 0,"+limit+";");
			else
			{
				System.out.println("inside else block of dashboard");
				int pageno=(Integer)request.getSession().getAttribute("pageno");
				int start=pageno*limit;
				ps=con.prepareStatement("select * from products limit "+start+","+limit+";");
			}
			
			//request.getSession().removeAttribute("pageno");
			
			
			/* for count number at cart bag at dashboard page */
			dataprovider dat=new dataprovider();
			//int id=(Integer)session.getAttribute("customerid");
			model.addAttribute("cartnumber", dat.returnnocart(request));
			
			
			/* for cart side page information */
			/* PreparedStatement ps2=con.prepareStatement("select * from cart"); */
			model.addAttribute("sidecart", returnsidecarttt(request));
			
			
			
			
			/* for total amount information */
			PreparedStatement ps3=con.prepareStatement("select  p.product_price,(select sum(quantity*p.product_price)from cart_items c join products p where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+")from products p join cart_items c where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+";");
		
			
			
			ResultSet rs3=ps3.executeQuery();
		
			
			if(rs3.next())
				model.addAttribute("totalamount", rs3.getInt(2));
			
			ArrayList<Product> li=new ArrayList<Product>();
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				Product p=new Product();
				p.setProductId(rs.getString(1));
				p.setProductName(rs.getString(2));
				p.setProductDisc(rs.getString(3));
				p.setProductPrice(rs.getInt(4));
				p.setProductStock(rs.getInt(5));
				p.setProductImage(rs.getString(6));
				li.add(p);
			}
			
			System.out.println("size of li is "+li.size());
			
			model.addAttribute("list", li);
			
			//model.addAttribute("pics", li);
			
			model.addAttribute("resultcartmoney", ps3.executeQuery());
			
			
			if(count%Product.getkitterecord()==0) {
			
				model.addAttribute("totalrecord",(count/Product.getkitterecord()));
			} else {
				
				model.addAttribute("totalrecord",((count/Product.getkitterecord())+1));
			}
			
			
		}
		catch(Exception e)
		{
			System.out.println("dashboard error connectivity "+e.getMessage());
		}
		return "dashboard";
	}
	
	@RequestMapping("/cart")
	public String cart(Model model,HttpServletRequest request) throws SQLException
	{
	dataprovider dat=new dataprovider();
		try {
			Connection con=connectionprovider.provideconnection();
			PreparedStatement ps3=con.prepareStatement("select  p.product_price,(select sum(quantity*p.product_price)from cart_items c join products p where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+")from products p join cart_items c where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+";");
		
			ResultSet rs3=ps3.executeQuery();
		    
			
			if(rs3.next())
				model.addAttribute("totalamount", rs3.getInt(2));
			model.addAttribute("resultcartmoney", ps3.executeQuery());
		}
		catch(Exception e)
		{
			
		}
		
		model.addAttribute("cartnumber", dat.returnnocart(request));
		model.addAttribute("resultcart", returnsidecarttt(request));
		
		
		return "cart";
	}
	
	@RequestMapping(value="/additem",method = RequestMethod.GET)
	public @ResponseBody String additem(@RequestParam("id") int id,HttpServletRequest request)
	{
		System.out.println("inside additem function");
		System.out.println("data of id is "+id);
		int quant=0; 
		try {
			Connection con=connectionprovider.provideconnection();
			/* for product display at dashboard */
			PreparedStatement ps=con.prepareStatement("select productid,quantity from cart_items where productid="+id+" and cartid="+request.getSession().getAttribute("cartid")+";");
			ResultSet rs=ps.executeQuery();
			if(rs.next())
			{
				int quantity=rs.getInt(2);
				//System.out.println("quantity before update" +quantity);
				quantity+=1;
				//System.out.println("quantity after update" +quantity);
				String sql="update cart_items set quantity="+quantity+" where cartid="+request.getSession().getAttribute("cartid")+" and productid="+id+";";
				ps=con.prepareStatement(sql);
				ps.executeUpdate();
				
			}
			else
			{
				/* now we insert item into cart */
				Statement stmt=con.createStatement();
				String sql="insert into cart_items(cartid,productid) values("+request.getSession().getAttribute("cartid")+","+id+");";
				stmt.executeUpdate(sql);
			}
			
			ps=con.prepareStatement("select quantity from cart_items where cartid="+request.getSession().getAttribute("cartid")+" and productid="+id+";");
			rs=ps.executeQuery();
			if(rs.next())
			{quant=rs.getInt(1);
			ps=con.prepareStatement("select  p.product_price,(select sum(quantity*p.product_price)from cart_items c join products p where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+")from products p join cart_items c where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+";");
			rs=ps.executeQuery();
			if(rs.next()) {
			}
			
			}
						
	}catch(Exception e)
		{
		System.out.println("add item error "+e.getMessage());
		}
		/* String result[]= {Integer.toString(quant),Integer.toString(total)}; */
		return Integer.toString(quant) ;
		
		
	}
	
	@SuppressWarnings("resource")
	@RequestMapping("/cartadddelete")
	public @ResponseBody String cartadddelete(@RequestParam("id") String id,HttpServletRequest request)
	{
		String productquant = null;
		/* String productprice = null; */
		try {
			Connection con=connectionprovider.provideconnection();
			/* for product display at dashboard */
			//System.out.println("inside cartad delete function "+id);
			PreparedStatement ps=con.prepareStatement("select productid,quantity from cart_items where productid="+id.charAt(0)+" and cartid="+request.getSession().getAttribute("cartid")+";");
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
			if(id.charAt(id.length()-1)=='A')
			{
				int quantity=rs.getInt(2);
				//System.out.println("inside + fucntion");
				quantity+=1;
				//System.out.println("quantity after update" +quantity);
				String sql="update cart_items set quantity="+quantity+" where cartid="+request.getSession().getAttribute("cartid")+" and productid='"+id.charAt(0)+"';";
				ps=con.prepareStatement(sql);
				ps.executeUpdate();
			}
			else if(id.charAt(id.length()-1)=='M')
			{
				int quantity=rs.getInt(2);
				//System.out.println("Inside - function");
				quantity-=1;
				//System.out.println("quantity after update" +quantity);
				String sql="update cart_items set quantity="+quantity+" where cartid="+request.getSession().getAttribute("cartid")+" and productid='"+id.charAt(0)+"';";
				ps=con.prepareStatement(sql);
				ps.executeUpdate();
				
			}
			
			
			ps=con.prepareStatement("select quantity from cart_items where productid="+id.charAt(0)+" and cartid="+request.getSession().getAttribute("cartid")+";");
			rs=ps.executeQuery();
			if(rs.next())
				productquant=Integer.toString(rs.getInt(1));
			}
			
			/* productprice=Integer.toString(totalamount(request)); */
		} catch (Exception e) {
			System.out.println("cart add delete error "+e.getMessage());
		}
		/* System.out.println("Product price is "+productprice); */
		
		return productquant;
	}
	
	
	
	
	@RequestMapping(value="/productdis",method=RequestMethod.GET)
	public String proddis(@RequestParam("id")int id,Model model,HttpServletRequest request)
	{
		String pics=""; String category="";
		try {
			Connection con=connectionprovider.provideconnection();
			PreparedStatement ps=con.prepareStatement("select * from products where productid="+id+";");
			ArrayList<Product> li=new ArrayList<Product>();
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				Product p=new Product();
				p.setProductId(rs.getString(1));
				p.setProductName(rs.getString(2));
				p.setProductDisc(rs.getString(3));
				p.setProductPrice(rs.getInt(4));
				p.setProductStock(rs.getInt(5));
				p.setProductImage(rs.getString(6));
				category=rs.getString("category");
				li.add(p);
			}
			pics=li.get(0).getProductImage();
			
			
			
			dataprovider dc=new dataprovider();
			
			
			
			
			
			
			model.addAttribute("list", li);
			model.addAttribute("pic",pics);
			model.addAttribute("sidelist",returnsidecarttt(request));
			model.addAttribute("countcart",dc.returnnocart(request));
			model.addAttribute("belowcrowsel",dc.returnproductbycategory(category));
		}
		catch(Exception e)
		{
			System.out.println("product dis error "+e.getMessage());
		}
		return "productview";
	}
	
	int totalamount(HttpServletRequest request) throws SQLException
	{
		ResultSet rs=null;
		try {
			Connection con=connectionprovider.provideconnection();
			PreparedStatement ps=con.prepareStatement("select  (select sum(quantity*p.product_price)from cart_items c join products p where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+")from products p join cart_items c where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+";");
			rs=ps.executeQuery();
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
		if(rs.next())
			return rs.getInt(1);
		return 0;
	}
	
	
	
	@RequestMapping("/productremove")
	public String cartadddeletede(@RequestParam("id") String id,HttpServletRequest request)
	{	
		try {
			Connection con=connectionprovider.provideconnection();
			PreparedStatement ps=null;
				String sql="delete from cart_items where productid="+id.charAt(0)+" and cartid="+request.getSession().getAttribute("cartid")+";";
				ps=con.prepareStatement(sql);
				ps.executeUpdate();
			
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
		return "redirect:cart";
	}
	
	
	public int returntotalamount(HttpServletRequest request)
	{
		int total=0;
		try {
			Connection con=connectionprovider.provideconnection();
			PreparedStatement ps=con.prepareStatement("select  p.product_price,(select sum(quantity*p.product_price)from cart_items c join products p where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+")from products p join cart_items c where c.productid=p.productid and cartid="+request.getSession().getAttribute("cartid")+";");
			ResultSet rs=ps.executeQuery();
			if(rs.next())
				total=rs.getInt(1);
		}catch(Exception e)
		{
			System.out.println("return total amount error "+e.getMessage());
		}
		return total;
	}
	
	
	
	@RequestMapping("/loading")
	public String load(HttpServletRequest request) throws SQLException
	{
		HttpSession sess=request.getSession();
		 PreparedStatement ps=Preprdstatement.returnpsinsert_update("insert into orders values("+sess.getAttribute("customerid")+",'"+sess.getAttribute("orderid")+"',curdate());");
	     ps.executeUpdate();
	     
	     dataprovider dc=new dataprovider();
	     ResultSet rs=dc.returncart(request);
	     while(rs.next())
	     {
	    	 ps=Preprdstatement.returnpsinsert_update("insert into order_items values('"+sess.getAttribute("orderid")+"',"+rs.getInt("productid")+","+rs.getInt("quantity")+","+sess.getAttribute("customerid")+");");
	    	 ps.executeUpdate(); 
	     }
	     
	     ps=Preprdstatement.returnpsinsert_update("delete from cart_items where cartid="+sess.getAttribute("cartid")+";");
	     ps.executeUpdate();
	     
	     sess.removeAttribute("orderid");
	     return "loading";
	}
	
	@RequestMapping("/cartupdateamount")
	@ResponseBody
	public String updateamount(HttpServletRequest request) throws SQLException
	{
		
		return Integer.toString(totalamount(request));
	}
	
	
	public ArrayList<cart_items> returnsidecart(HttpServletRequest request) throws SQLException
	{
		ArrayList<cart_items> sidecart=new ArrayList<cart_items>();
		dataprovider dc=new dataprovider();
		ResultSet rs=dc.returncart(request);
		while(rs.next())
		{
			cart_items ci=new cart_items();
			
			ci.setProductname(rs.getString("product_name"));
			ci.setQuantity(rs.getInt("quantity"));
			ci.setPrice(rs.getInt("product_price"));
			ci.setProductid(rs.getInt("productid"));
			ci.setProductimage(rs.getString("product_image"));
			sidecart.add(ci);
		}
		return sidecart;
		
	}
	
	
	@RequestMapping("/pagination")
		public String pag(@RequestParam("pageno")String pagen,HttpServletRequest request)
	{
		int page=Integer.parseInt(pagen);
		System.out.println("page inside paginatin is "+page);
		request.getSession().removeAttribute("pageno");
		request.getSession().setAttribute("pageno", page);
		
		return "redirect:dashboard";
	}
	
	
	public ArrayList<cart_items> returnsidecarttt(HttpServletRequest request) throws SQLException
	{
		ArrayList<cart_items> sidecart=new ArrayList<cart_items>();
		dataprovider dc=new dataprovider();
		ResultSet rs=dc.returncart(request);
		while(rs.next())
		{
			cart_items ci=new cart_items();
			
			ci.setProductname(rs.getString("product_name"));
			ci.setQuantity(rs.getInt("quantity"));
			ci.setPrice(rs.getInt("product_price"));
			ci.setProductid(rs.getInt("productid"));
			ci.setProductimage(rs.getString("product_image"));
			sidecart.add(ci);
		}
		return sidecart;
	}
}