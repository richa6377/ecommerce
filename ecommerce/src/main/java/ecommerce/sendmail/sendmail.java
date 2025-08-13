package ecommerce.sendmail;
import java.io.File;
import java.util.Properties;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.servlet.http.HttpServletRequest;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.FileSystems;

import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.xhtmlrenderer.layout.SharedContext;
import org.xhtmlrenderer.pdf.ITextRenderer;






public class sendmail {
	
	public static  void sendEmail(String message, String subject, String to, String from)
	{
		//Variable for gmail
				String host="smtp.gmail.com";
				
				//get the system properties
				Properties properties = System.getProperties();
				System.out.println("PROPERTIES "+properties);
				
				//setting important information to properties object
				
				//host set
				properties.put("mail.smtp.host", host);
				properties.put("mail.smtp.port","465");
				properties.put("mail.smtp.ssl.enable","true");
				properties.put("mail.smtp.auth","true");
				
				//Step 1: to get the session object..
				Session session=Session.getInstance(properties, new Authenticator() {
					@Override
					protected PasswordAuthentication getPasswordAuthentication() {				
						return new PasswordAuthentication("prateekjai18@gmail.com", "eocplpsoxjcwkwwb");
					}
					
					
					
				});
				
				session.setDebug(true);
				
				//Step 2 : compose the message [text,multi media]
				MimeMessage m = new MimeMessage(session);
				
				try {
				
				//from email
				m.setFrom(from);
				
				//adding recipient to message
				m.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
				
				//adding subject to message
				m.setSubject(subject);
			
				
				//adding text to message
				m.setContent(message,"text/html");
				
				//send 
				
				//Step 3 : send the message using Transport class
				Transport.send(m);
				
				System.out.println("Sent success...................");
				
				
				}catch (Exception e) {
					e.printStackTrace();
				}
	}
	public static void createpdf(HttpServletRequest request) throws IOException
	{
		
		File test=new File("checkkk.txt");
		if (test.createNewFile()) {
		    System.out.println("File created: " + test.getAbsolutePath());
		    System.out.println("File created: " + test.getCanonicalPath());
		  }
		
		
		File htmlFile = new File("./test.html");
        Document doc = Jsoup.parse(htmlFile,"UTF-8");
        doc.outputSettings().syntax(Document.OutputSettings.Syntax.xml);
        try {
        	OutputStream os = new FileOutputStream("C:/Users/Shubham/Documents/output.pdf");
        	ITextRenderer renderer = new ITextRenderer();
        	SharedContext cntxt = renderer.getSharedContext();
        	cntxt.setPrint(true);
        	cntxt.setInteractive(false);
        	String baseUrl = FileSystems.getDefault().getPath("C:/Users/Shubham/Documents")
        			         .toUri().toURL().toString();
        	renderer.setDocumentFromString(doc.html(), baseUrl);
        	renderer.layout();
        	renderer.createPDF(os);
        	System.out.println("done");
	}
        catch(Exception e)
        {
        	System.out.println(e.getMessage());
        }
	}
			
}
