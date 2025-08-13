package ecommerce;

import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.PreparedStatement;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;

import ecommerce.pojo.Product;

@Controller
@MultipartConfig
public class adminpanel {

	@RequestMapping("/productadd")
	public String prodadd() {
		return "adminpanel";
	}

	@RequestMapping(path = "/productaddinsert", method = RequestMethod.POST)

	public String prodadddd(@RequestParam("prodname") String prodname,
			@RequestParam("proddis")String proddis,
			@RequestParam("prodprice")int prodprice,
			@RequestParam("image") CommonsMultipartFile file,HttpSession session,HttpServletRequest request) throws IOException, ServletException, Exception {
		
		  String
		  query="insert into products(product_name,product_dis,product_price,stock,product_image)"
		  +
		  " values('"+prodname+"','"+proddis+"',"+prodprice+","+50+",'"+file.getOriginalFilename()+
		  "')"; PreparedStatement ps=Preprdstatement.returnpsinsert_update(query); int
		  i=ps.executeUpdate();
		  if(i>0)
		  {
			  byte[] data = file.getBytes();
			  
		        String filePath=session.getServletContext().getRealPath("/") + "WEB-INF" + File.separator +
							  "resources" + File.separator + "images" + File.separator +
							  file.getOriginalFilename();
							 
		  
		        System.out.println("file path is "+filePath);
		        // Try block to check for exceptions
		        try {
		  
		            // Creating an object of FileOutputStream class
		            FileOutputStream fileout
		                = new FileOutputStream(filePath);
		            fileout.write(data);
		  
		            // Closing connections of file
		            // using close() method
		            fileout.close();
		            request.getSession().setAttribute("prodstatus", "pass");
		        }
		  
		        // Catch block to handle the exceptions
		        catch (Exception e) {
		  
		            // Displaying the exception/s along with
		            // line number using printStackTrace() method
		            e.printStackTrace();
		        }
				        
				        
		  }

		  return "redirect:productadd";
	}

}
