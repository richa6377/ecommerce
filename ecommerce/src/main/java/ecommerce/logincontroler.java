package ecommerce;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;



import ecommerce.connection.connectionprovider;
import ecommerce.sendmail.sendmail;
import ecommerce.users.UserOps;
import ecommerce.users.user;

@Controller
public class logincontroler {
	@RequestMapping(path = "/regnew",method = RequestMethod.POST)
	public String regnew(@ModelAttribute user users,Model modal,HttpServletRequest request)
	{
		 try {
			int i=UserOps.insertUser(users);
			if(i>0)
				modal.addAttribute("registerstatus","pass");
			else
				modal.addAttribute("registerstatus","fail");
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return "login";
	}
	@RequestMapping(path = "/loginch",method = RequestMethod.POST)
	public String loginch(@ModelAttribute user users,Model modal,HttpSession session) throws IOException
	{
		//sendmail.createpdf(null);
		 try {
			Connection con=connectionprovider.provideconnection();
			
			PreparedStatement ps=con.prepareStatement("select email,password from customers where email='"+users.getEmail()+"' and password='"+users.getPassword()+"';");
			ResultSet rs=ps.executeQuery();
			
			if(rs.next())
			{
				ps=con.prepareStatement("select customerid from customers where email='"+users.getEmail()+"';");
				rs=ps.executeQuery();
				if(rs.next())
					session.setAttribute("customerid", rs.getInt("customerid"));
				ps=con.prepareStatement("select cartid from cart where customerid="+session.getAttribute("customerid")+";");
				rs=ps.executeQuery();
				if(rs.next())
					session.setAttribute("cartid", rs.getInt("cartid"));
				
				session.setAttribute("email",users.getEmail());
				return "redirect:dashboard";
			}
			else
				modal.addAttribute("loginstatus","fail");
			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			System.out.println("loginch error "+e.getMessage());
		}
		return "login";
	}
	
}
