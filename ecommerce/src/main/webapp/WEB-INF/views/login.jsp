<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script
      src="https://kit.fontawesome.com/64d58efce2.js"
      crossorigin="anonymous"
    ></script>
     <title>Sign in & Sign up Form</title>
   <link href='<c:url value="/resources/css/stylee.css"/>' rel="stylesheet" >
   <link rel="stylesheet" href="path/to/font-awesome/css/font-awesome.min.css">
   <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert-dev.js"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.12.1/css/all.min.css">   
   
  </head>
  <body>
    <div class="container">
      <div class="forms-container">
        <div class="signin-signup">
        
          <form action="loginch" class="sign-in-form" method="post" onsubmit="return vali()">
          <h1 class="title" style="color:green;">Ramkudi Jhamkudi Shop</h1><br><br>  
            <h2 class="title">Sign in</h2>
            <div class="input-field">
              <i class="fas fa-user"></i>
              <input type="text" placeholder="Email" name="email" id="em"/>
            </div>
            <span id="emerror"></span>
            <div class="input-field">
              <i class="fas fa-lock"></i>
              <input type="password" placeholder="Password" name="password" id="pa"/>
            </div>
            <span id="paerror"></span>
            <input type="submit" value="Login" class="btn solid" />
            <p class="social-text">Or Sign in with social platforms</p>
            <div class="social-media">
              <a href="#" class="social-icon">
                <i class="fab fa-facebook-f"></i>
              </a>
              <a href="#" class="social-icon">
                <i class="fab fa-twitter"></i>
              </a>
              <a href="https://accounts.google.co.in/" class="social-icon">
                <i class="fab fa-google"></i>
              </a>
              <a href="#" class="social-icon">
                <i class="fab fa-linkedin-in"></i>
              </a>
            </div>
          </form>
          <form action="regnew" class="sign-up-form" method="post" onsubmit="return logivali()">
          <!--   <h2 class="title">Sign up</h2> -->
            <div class="input-field">
              <i class="fas fa-user"></i>
              <input type="text" placeholder="Email" name="email" id="email"/>
               
            </div>
           <div><span id="emailerror"></span></div>
            <div class="input-field">
              <i class="fas fa-lock"></i>
              <input type="password" placeholder="Password" name="password" id="password"/>
            </div>
            <div><span id="passworderror"></span></div>
            <div class="input-field">
              <i class="fas fa-envelope"></i>
              <input type="text" placeholder="Name" name="name" id="name"/>
            </div>
            <span id="naerror"></span>
            <div class="input-field">
              <i class="fas fa-envelope"></i>
              <input type="text" placeholder="Contact" name="contact" id="contact" />
            </div>
            <span id="coerror"></span>
            <div class="input-field">
              <i class="fas fa-envelope"></i>
              <input type="text" placeholder="Address" name="address" id="address" />
            </div>
            <span id="aderror"></span>
            <input type="submit" class="btn" value="Sign up" />
            <p class="social-text">Or Sign up with social platforms</p>
            <div class="social-media">
              <a href="#" class="social-icon">
                <i class="fab fa-facebook-f"></i>
              </a>
              <a href="#" class="social-icon">
                <i class="fab fa-twitter"></i>
              </a>
              <a href="#" class="social-icon">
                <i class="fab fa-google"></i>
              </a>
              <a href="#" class="social-icon">
                <i class="fab fa-linkedin-in"></i>
              </a>
            </div>
          </form>
        </div>
      </div>

      <div class="panels-container">
        <div class="panel left-panel">
          <div class="content">
            <h3>New here ?</h3>
            <p>
              Register With Us, Enjoy GreatDeals EveryDay!
            </p>
            <button class="btn transparent" id="sign-up-btn">
              Sign up
            </button>
            <br><br>
          </div>
          <img src="img/log.svg" class="image" alt="" />
        </div>
        <div class="panel right-panel">
          <div class="content">
            <h3>One of us ?</h3>
            <p>
              Already A Customer, Login
            </p>
            <button class="btn transparent" id="sign-in-btn">
              Login
            </button>
          </div>
          <img src="img/register.svg" class="image" alt="" />
        </div>
      </div> 
    </div>

    <script>
    const sign_in_btn = document.querySelector("#sign-in-btn");
    const sign_up_btn = document.querySelector("#sign-up-btn");
    const container = document.querySelector(".container");

    sign_up_btn.addEventListener("click", () => {
      container.classList.add("sign-up-mode");
    });

    sign_in_btn.addEventListener("click", () => {
      container.classList.remove("sign-up-mode");
    });
    function vali()
    {
    	var flag=0;
    	if(document.getElementById('em').value=="")
    		{
    		document.getElementById('emerror').innerHTML="Please Enter Email"; flag=1;
    		}
    	else
    		{
    		document.getElementById('emerror').innerHTML="";
    		}
    	
    	if(document.getElementById('pa').value=="")
		{
		document.getElementById('paerror').innerHTML="Please Enter Password"; flag=1;
		}
	else
		{
		document.getElementById('paerror').innerHTML="";
		}
    	if(flag==1)
    		return false;
    	else
    		return true;
    }
    function logivali()
    {
    	var flag=0;
    	if(document.getElementById('email').value=="")
    	{
    		document.getElementById('emailerror').innerHTML="Please Enter Email"; flag=1;
    	}
    	else
    	{
    		document.getElementById('emailerror').innerHTML="";
    	}
    	
    	if(document.getElementById('password').value=="")
		{
		document.getElementById('passworderror').innerHTML="Please Enter Password"; flag=1;
		}
	else
		{
		document.getElementById('passworderror').innerHTML="";
		}
    	
    	if(document.getElementById('name').value=="")
    		{
    		document.getElementById('naerror').innerHTML="Please Enter Name"; flag=1;
    		}
    	else
    		{
    		document.getElementById('naerror').innerHTML="";
    		}
    	
    	if(document.getElementById('contact').value=="")
		{
		document.getElementById('coerror').innerHTML="Please Enter Contact"; flag=1;
		}
	else
		{
		document.getElementById('coerror').innerHTML="";
		}
    	
    	if(document.getElementById('address').value=="")
		{
		document.getElementById('aderror').innerHTML="Please Enter Address"; flag=1;
		}
	else
		{
		document.getElementById('aderror').innerHTML="";
		}
    	if(flag==1)
    		return false;
    	else
    		return true;
    	
    }
    </script>
    <script type="text/javascript">
 
    history.pushState(null, document.title, location.href);
    history.back();
    history.forward();
    window.onpopstate = function () {
        history.go(1);
    };
    </script>
    
    <script type="text/javascript">
   
    function disableBack() { window.history.forward(); }
    setTimeout("disableBack()", 0);
    window.onunload = function () { null };
</script>

<script type = "text/javascript" > 

    function preventBack() { window.history.forward(); }  
    setTimeout("preventBack()", 0);  
    window.onunload = function () { null };  
</script> 

	<script type="text/javascript">
	
	window.location.hash="no-back-button";
	window.location.hash="Again-No-back-button";//again because google chrome don't insert first hash into history
	window.onhashchange=function(){window.location.hash="no-back-button";}
	</script>
	
	<script type="text/javascript">
	
    history.pushState(null, null, location.href);
    history.back();
    history.backward();
    window.onpopstate = function () { history.go(1); };
	</script>
	
	<script type="text/javascript">
	
	$(window).on('beforeunload', function(){
	      return false;
	});
	</script>
	
	<script type="text/javascript">
	var message = "${loginstatus}";
	if(message=="fail")
		{
		
		swal({
	        title: "Failed !",
	        text: "Wrong Credentials Please Try Again",
	        type: "error"
		});
		}
	</script>
  	<script type="text/javascript">
  	var messageregister = "${registerstatus}";
  	if(messageregister=="fail")
	{
	
	swal({
        title: "Failed !",
        text: "Poor Credentials Please Try Again",
        type: "error"
	});
	}
  	else if(messageregister=="pass")
  	{
  		swal({
  	        title: "Congratulations",
  	        text: "Register Successfully",
  	        type: "success"
  		});
  	}
  	</script>
  </body>
</html>