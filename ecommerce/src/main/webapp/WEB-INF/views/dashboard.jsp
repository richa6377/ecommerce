<%@page import="ecommerce.pojo.Product"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="ecommerce.connection.connectionprovider"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<!-- Basic -->

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">

    <!-- Mobile Metas -->
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Site Metas -->
    <title>Welcome to the RJS</title>
    <meta name="keywords" content="">
    <meta name="description" content="">
    <meta name="author" content="">

    <!-- Site Icons -->
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
    <link rel="apple-touch-icon" href="images/apple-touch-icon.png">
    
    <link rel="stylesheet" href="path/to/font-awesome/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.12.1/css/all.min.css">

    <!-- Bootstrap CSS -->
    <link href='<c:url value="/resources/css/bootstrap.min.css"/>' rel="stylesheet" >
    <!-- Site CSS -->
    <link href='<c:url value="/resources/css/style.css"/>' rel="stylesheet" >
    <!-- Responsive CSS -->
    <link href='<c:url value="/resources/css/responsive.css"/>' rel="stylesheet" >
    <!-- Custom CSS -->
    <link href='<c:url value="/resources/css/custom.css"/>' rel="stylesheet" >

   
    <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
    <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
   

</head>

<body>
    <!-- Start Main Top -->
    <div class="main-top">
        <div class="container-fluid">
            <div class="row">
                <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
					

                    <div class="our-link">
                        <ul>                          
                            <li><a href="details"><i class="fa fa-user fa-2x"></i> My Account</a></li>
                            <li><a href="#"><i class="fas fa-location-arrow"></i> Our location</a></li>
                            <li><a href="#"><i class="fas fa-headset"></i> Contact Us</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                <%if(session.getAttribute("email")==null){ %>
					<div class="login-box">
						<select id="basic" class="selectpicker show-tick form-control" data-placeholder="Sign In" onchange="checkAlert()">
							<option>Register Here</option>
							<option>Sign In</option>
						</select>
					</div>
					<%} %>
                    <div class="text-slid-box">
                        <div id="offer-box" class="carouselTicker">
                            <ul class="offer-box">
                                <li>
                                    <i class="fab fa-opencart"></i> 20% off Entire Purchase Promo code: offT80
                                </li>
                                <li>
                                    <i class="fab fa-opencart"></i> 50% - 80% off on Vegetables
                                </li>
                                <li>
                                    <i class="fab fa-opencart"></i> Off 10%! Shop Vegetables
                                </li>
                                <li>
                                    <i class="fab fa-opencart"></i> Off 50%! Shop Now
                                </li>
                                <li>
                                    <i class="fab fa-opencart"></i> Off 10%! Shop Vegetables
                                </li>
                                <li>
                                    <i class="fab fa-opencart"></i> 50% - 80% off on Vegetables
                                </li>
                                <li>
                                    <i class="fab fa-opencart"></i> 20% off Entire Purchase Promo code: offT30
                                </li>
                                <li>
                                    <i class="fab fa-opencart"></i> Off 50%! Shop Now 
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- End Main Top -->
<div class="alert alert-success" id="productalert"  role="alert" style="display:none; text-align:center; justify-content: center;">
  					Product Added to Cart Successfully   
  </div>
    <!-- Start Main Top -->
    <header class="main-header">
        <!-- Start Navigation -->
        <nav class="navbar navbar-expand-lg navbar-light bg-light navbar-default bootsnav">
            <div class="container">
                <!-- Start Header Navigation -->
                <div class="navbar-header">
                    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbar-menu" aria-controls="navbars-rs-food" aria-expanded="false" aria-label="Toggle navigation">
                    <i class="fa fa-bars"></i>
                </button>
                    <a class="navbar-brand" href="index.html"><img src="images/logo.png" class="logo" alt=""></a>
                </div>
                <!-- End Header Navigation -->

                <!-- Collect the nav links, forms, and other content for toggling -->
                <div class="collapse navbar-collapse" id="navbar-menu">
                    <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                        <li class="nav-item active"><a class="nav-link" href="index.html">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="about.html">About Us</a></li>
                        <li class="dropdown">
                            <a href="#" class="nav-link dropdown-toggle arrow" data-toggle="dropdown">SHOP</a>
                            <ul class="dropdown-menu">
								<li><a href="shop.html">Sidebar Shop</a></li>
								<li><a href="shop-detail.html">Shop Detail</a></li>
                                <li><a href="cart.html">Cart</a></li>
                                <li><a href="checkout.html">Checkout</a></li>
                                <li><a href="my-account.html">My Account</a></li>
                                <li><a href="wishlist.html">Wishlist</a></li>
                            </ul>
                        </li>
                        <li class="nav-item"><a class="nav-link" href="gallery.html">Gallery</a></li>
                        <li class="nav-item"><a class="nav-link" href="contact-us.html">Contact Us</a></li>
                    </ul>
                </div>
                <!-- /.navbar-collapse -->

                <!-- Start Atribute Navigation -->
                <div class="attr-nav">
                    <ul>
                       
                        <li class="side-menu">
							<a href="#">
								<i class="fa fa-shopping-bag"></i>
								<span class="badge" id="totalcount">${cartnumber }</span>
								<p id="cartopen">My Cart</p>
							</a>
						</li>
                    </ul>
                </div>
                <!-- End Atribute Navigation -->
            </div>
            <!-- Start Side Menu -->
            
            <div class="side">
                <a href="#" class="close-side"><i class="fa fa-times"></i></a>
                <li class="cart-box">
                    <ul class="cart-list" id="ull">
                    <c:forEach var="i" items="${sidecart }">
                        <li id="lii">
                            <a href="productdis?id=${i.productid}" class="photo"><img src='<c:url value="/resources/images/${i.productimage}"/>' class="cart-thumb" alt="" /></a>
                            <h6 id="productn${i.productid }"><a href="#"><c:out value="${i.productname }"></c:out> </a></h6>
                            <p><span id="productq${i.productid }"><c:out value="${i.quantity }"></c:out></span> x - <span class="price" id="productp${i.productid }"><c:out value="${i.price }"></c:out></span></p>
                        </li>
                        </c:forEach>
                        
                       
                    </ul>
                     
                            <a href="cart" class="btn btn-default hvr-hover btn-cart">VIEW CART</a>
                            <%-- <span class="float-right" id="total"><strong>Total</strong>:<span id="totalamount"> ${totalamount }</span></span> --%>
                     
                </li>
            </div>
            <!-- End Side Menu -->
        </nav>
        <!-- End Navigation -->
    </header>
    <!-- End Main Top -->

    <!-- Start Top Search -->
   
    <!-- End Top Search -->

    <!-- Start Slider -->
    <div id="slides-shop" class="cover-slides" style="margin-block-end: 1em;">
        <ul class="slides-container">
            <li class="text-center">
                <img src="<c:url value='resources/images/advertise.jpg'/>" alt="Discount Images">
                <div class="container">
                    <div class="row">
                        <div class="col-md-12">
                            <h1 class="m-b-20"><strong>Welcome To <br>Ramkudi Jhamkudi shop</strong></h1>
                            <p class="m-b-40">Great discounts on All Deals.</p>
                            <p><a class="btn hvr-hover" href="#">Shop New</a></p>
                        </div>
                    </div>
                </div>
            </li>
            <li class="text-center">
                <img src="<c:url value='resources/images/bestprice.jpg'/>" alt="">
                <div class="container">
                    <div class="row">
                        <div class="col-md-12">
                            <p class="m-b-40">Great Deals and Great Prices.</p>
                            <p><a class="btn hvr-hover" href="#">Shop New</a></p>
                        </div>
                    </div>
                </div>
            </li>
            <li class="text-center">
                <img src="<c:url value='resources/images/amazonpay.jpg'/>" alt="">
                <div class="container">
                    <div class="row">
                        <div class="col-md-12">
                            <p class="m-b-40">Flat 10% off on Amazon Credit Card Pay.</p>
                            <p><a class="btn hvr-hover" href="#">Shop New</a></p>
                        </div>
                    </div>
                </div>
            </li>
        </ul>
        <div class="slides-navigation">
            <a href="#" class="next"><i class="fa fa-angle-right" aria-hidden="true"></i></a>
            <a href="#" class="prev"><i class="fa fa-angle-left" aria-hidden="true"></i></a>
        </div>
    </div>
    <!-- End Slider -->
    	
			    <c:set var="i" value="${1}"></c:set>
   			   <c:forEach var="product" items="${list }">
	 			<div class="row special-list" style="border: 1px solid black;">
	 			
                <div class="col-lg-3 col-md-6 special-grid best-seller">
                    <div class="products-single fix">
                        <div class="box-img-hover">
                            <div class="type-lb">
                                <p class="sale">Sale</p>
                            </div>
                       
					<img src='<c:url value="/resources/images/${product.productImage}"/>' class="img-fluid" alt="product_images">
						
						      
                            
                            <div class="mask-icon">
                                <ul>
                                    <li><a href="productdis?id=${product.productId }" data-toggle="tooltip" data-placement="right" title="View"><i class="fas fa-eye"></i></a></li>
<!--                                     <li><a href="#" data-toggle="tooltip" data-placement="right" title="Compare"><i class="fas fa-sync-alt"></i></a></li> -->
                                    <!-- <li><a href="#" data-toggle="tooltip" data-placement="right" title="Add to Wishlist"><i class="far fa-heart"></i></a></li> -->
                                </ul>
                                <a class="cart" id="addcart${product.productId }" onclick="check(this)">Add to Cart</a>
                               
                            </div>
                        </div>
                        <div class="why-text">
                            <h4 id="prod_name${product.productId }"><c:out value="${product.productName }"></c:out></h4>
                            
                        </div>
                          
                    </div>
                  
                </div>
                <div class="col-lg-3 col-md-6 special-grid best-seller" style="max-width:60%">
                		 <input type="hidden" id="nam${product.productId }" value="${product.productId }">
                       <a href="productdis?id=${product.productId }"><h1><c:out value="${product.productDisc }"></c:out></h1></a>
                       <img src='<c:url value="/resources/images/rating.png"/>' class="img-fluid" alt="Image" height=200px>
                       <h1>RS.<span id="prod_price${product.productId }"><c:out value="${product.productPrice }"></c:out></span></h1>
                       <h3>Flat INR 10% Off on Amazon Pay BankCards</h3>
                       <div>Offer Will End In <span id="time${i }" style="color:red;"></span> minutes!</div>
                       <c:set var="i" value="${i+1}"></c:set>
                       <%-- <h3>GET IT BY<%=%></h3> --%>
                   </div>
                </div>
              
               </c:forEach>
                
                
                
           <!-- pagination code -->      
	  <nav aria-label="Page navigation example">
	  <ul class="pagination justify-content-center">
	    <li class="page-item disabled">
	       <a class="page-link"  tabindex="-1">Page Numbers</a> 
	    </li>
	    <c:set var="i" value="1"></c:set>
	    <c:forEach begin="1" end="${totalrecord }">
	    <li class="page-item"><a class="page-link" href="dashboard" id="${i-1 }" onclick="pagination(this)"><c:out value="${i }"></c:out></a></li>
	    <c:set var="i" value="${i+1	 }"></c:set>
	    </c:forEach>
	    <li class="page-item">
	      <%-- <a class="page-link" href="dashboard" id="${i }" >Next</a> --%>
	    </li>
	  </ul>
	</nav>   

    <!-- Start Footer  -->
    <footer>
        <div class="footer-main">
            <div class="container">
				<div class="row">
					<div class="col-lg-4 col-md-12 col-sm-12">
						<div class="footer-top-box">
							<h3>Business Time</h3>
							<ul class="list-time">
								<li>Monday - Friday: 08.00am to 05.00pm</li> <li>Saturday: 10.00am to 08.00pm</li> <li>Sunday: <span>Closed</span></li>
							</ul>
						</div>
					</div>
					<div class="col-lg-4 col-md-12 col-sm-12">
						<div class="footer-top-box">
							<h3>Newsletter</h3>
							<form class="newsletter-box">
								<div class="form-group">
									<input class="" type="email" name="Email" placeholder="Email Address*" />
									<i class="fa fa-envelope"></i>
								</div>
								<button class="btn hvr-hover" type="submit">Submit</button>
							</form>
						</div>
					</div>
					<div class="col-lg-4 col-md-12 col-sm-12">
						<div class="footer-top-box">
							<h3>Social Media</h3>
							<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit.</p>
							<ul>
                                <li><a href="#"><i class="fab fa-facebook" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fab fa-twitter" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fab fa-linkedin" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fab fa-google-plus" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fa fa-rss" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fab fa-pinterest-p" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fab fa-whatsapp" aria-hidden="true"></i></a></li>
                            </ul>
						</div>
					</div>
				</div>
				<hr>
                <div class="row">
                    <div class="col-lg-4 col-md-12 col-sm-12">
                        <div class="footer-widget">
                            <h4>About RJS</h4>
                            <p>RJS is a Amazing E-Commerce Platform</p> 
							<p>Offering Great Deals and Great Discount.</p> 							
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-12 col-sm-12">
                        <div class="footer-link">
                            <h4>Information</h4>
                            <ul>
                                <li><a href="#">About Us</a></li>
                                <li><a href="#">Customer Service</a></li>
                                <li><a href="#">Our Sitemap</a></li>
                                <li><a href="#">Terms &amp; Conditions</a></li>
                                <li><a href="#">Privacy Policy</a></li>
                                <li><a href="#">Delivery Information</a></li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-12 col-sm-12">
                        <div class="footer-link-contact">
                            <h4>Contact Us</h4>
                            <ul>
                                <li>
                                    <p><i class="fas fa-map-marker-alt"></i>Address: This Earth <br>Preston Street Wichita,<br> KS 302032 </p>
                                </li>
                                <li>
                                    <p><i class="fas fa-phone-square"></i>Phone: <a href="tel:++91-100">100</a></p>
                                </li>
                                <li>
                                    <p><i class="fas fa-envelope"></i>Email: <a href="mailto:RJS@gmail.com">rjs@gmail.com</a></p>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </footer>
    <!-- End Footer  -->

    <!-- Start copyright  -->
    
    <!-- End copyright  -->

    <a href="#top" id="back-to-top" title="Back to top" style="display: none;">&uarr;</a>
    <button onclick="scrollTopAnimated(2000)">Scroll Top</button>
    <!-- ALL JS FILES -->
    <script src="<c:url value="/resources/js/jquery-3.2.1.min.js"/>"></script>
    <script src="<c:url value="/resources/js/popper.min.js"/>"></script>
    <script src="<c:url value="/resources/js/bootstrap.min.js"/>"></script>
    <!-- ALL PLUGINS -->
    <script src="<c:url value="/resources/js/jquery.superslides.min.js"/>"></script>
    <script src="<c:url value="/resources/js/bootstrap-select.js"/>"></script>
    <script src="<c:url value="/resources/js/inewsticker.js"/>"></script>
    <script src="<c:url value="/resources/js/bootsnav.js"/>"></script>
    <script src="<c:url value="/resources/js/images-loded.min.js"/>"></script>
    <script src="<c:url value="/resources/js/isotope.min.js"/>"></script>
    <script src="<c:url value="/resources/js/owl.carousel.min.js"/>"></script>
    <script src="<c:url value="/resources/js/baguetteBox.min.js"/>"></script>
    <script src="<c:url value="/resources/js/form-validator.min.js"/>"></script>                  
    <script src="<c:url value="/resources/js/contact-form-script.js"/>"></script>
    <script src="<c:url value="/resources/js/custom.js"/>"></script>
    <script src="<c:url value="/resources/js/jquery-ui.js"/>"></script>
    <script src="<c:url value="/resources/js/jquery.nicescroll.min.js"/>"></script>
    <script src="//ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>
      
      
     
      
      <script type="text/javascript">
      function check(a)
      {
    	  var str=a.id;
    	  var res = str.charAt(str.length-1);
    	  $.ajax({
  			type:"GET",
  			url: "productcheck",
  			dataType:"json",
  			data:{id:res},
  			success:function(response){
  				//alert(response);
  				var pr=response.toString();
  					if(pr=="false")
  						doaddrow(res);
  					else
  						myfunc(res);
  				}
  			});    	  
      }
     
      function myfunc(a)
      {
    	  
    	  $.ajax({
				type:"GET",
				url: "additem",
				dataType:"json",
				data:{id:a},
				success : function(response) {
						//alert(response);
	                    document.getElementById("productq"+a).innerHTML=response; 
	                    
	                }
			         
			});
      }
      function doaddrow(a)
      {
    	  //alert("inside do add row function "+a);
    	  //alert(document.getElementById("quant"+a).value);
    	  var p=a;
    	  $.ajax({
				type:"GET",
				url: "additem",
				dataType:"json",
				data:{id:a},
				success : function(response) {
					document.getElementById("productalert").style.display="block";
					setInterval('document.getElementById("productalert").style.display="none"', 2500);
					
					 var ul=document.getElementById("ull");
					 var li = document.createElement('li');
					
					 
					 var prodname=document.getElementById("prod_name"+a).innerHTML;
					 //var quant=document.getElementById("productq"+a).innerHTML;
					 var prodprice=document.getElementById("prod_price"+a).innerHTML;
					 /* var id=document.getElementById("productid").value; */
			
					 
	li.innerHTML="<a href=\"#\" class=\"photo\"><img src=\"#\" class=\"cart-thumb\" alt=\"\" /></a> <h6><a href=\"#\" id=\"productn"+p+"\">\"prodname\"</a></h6>  <p><span id=\"productq"+p+"\">  x  </span> - <span class=\"price\" id=\"productp"+p+"\"></span></p>";
	
	ul.appendChild(li);
				
	            var n=Number(document.getElementById("totalcount").innerHTML);
				document.getElementById("totalcount").innerHTML=n+1;
				document.getElementById("productn"+a).innerHTML=prodname;
				document.getElementById("productq"+a).innerHTML=1+" x";
				document.getElementById("productp"+a).innerHTML=prodprice;
					
				document.getElementById("cartopen").click();
				}
			});
      }
      
      </script>
      
      <script type="text/javascript">
      function pagination(a)
      {
    	
    	 var str=a.id;
    	 
    	 $.ajax({
   			type:"GET",
   			url: "pagination",
   			dataType:"json",
   			data:{pageno:str},
   			success : function(response) {
   				location.reload();
   			}
   			
    	 });
    	 
      }
      </script>
      
   <script type="text/javascript">
   function startTimer(duration, display) {
	   var timer = duration, minutes, seconds;
	   setInterval(function () {
	       minutes = parseInt(timer / 60, 10)
	       seconds = parseInt(timer % 60, 10);

	       minutes = minutes < 10 ? "0" + minutes : minutes;
	       seconds = seconds < 10 ? "0" + seconds : seconds;

	       display.textContent = minutes + " " + " " + seconds;

	       if (--timer < 0) {
	           timer = duration;
	       }
	     console.log(parseInt(seconds))
	     window.localStorage.setItem("seconds",seconds)
	     window.localStorage.setItem("minutes",minutes)
	   }, 1000);
	   }

	   window.onload = function () {
		 for(var i=1;i<=<%=Product.getkitterecord()%>;i++)
	 {
	     sec  = parseInt(window.localStorage.getItem("seconds"))
	     min = parseInt(window.localStorage.getItem("minutes"))

	     if(parseInt(min*sec)){
	       var fiveMinutes = (parseInt(min*60)+sec);
	     }else{
	       var fiveMinutes = 60 * 5;
	     }
	       //var fiveMinutes = 60 * 5;
	     display = document.querySelector('#time'+i);
	     startTimer(fiveMinutes, display);
	     
	 }
	   };
   </script>
   
   <script type="text/javascript">
   function checkAlert() {
	  
	   location.href = "login";
	   }
	
   </script>
   
   <script type="text/javascript">
   var stepTime = 20;
   var docBody = document.body;
   var focElem = document.documentElement;

   var scrollAnimationStep = function (initPos, stepAmount) {
       var newPos = initPos - stepAmount > 0 ? initPos - stepAmount : 0;

       docBody.scrollTop = focElem.scrollTop = newPos;

       newPos && setTimeout(function () {
           scrollAnimationStep(newPos, stepAmount);
       }, stepTime);
   }

   var scrollTopAnimated = function (speed) {
       var topOffset = docBody.scrollTop || focElem.scrollTop;
       var stepAmount = topOffset;

       speed && (stepAmount = (topOffset * stepTime)/speed);

       scrollAnimationStep(topOffset, stepAmount);
   };
   </script>
</body>

</html>