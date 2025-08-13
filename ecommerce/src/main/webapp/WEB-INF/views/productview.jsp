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
    <title>Product View</title>
    <meta name="keywords" content="">
    <meta name="description" content="">
    <meta name="author" content="">

    <!-- Site Icons -->
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
    <link rel="apple-touch-icon" href="images/apple-touch-icon.png">
    
    
    
    <!-- Bootstrap CSS -->
    <link href='<c:url value="/resources/css/bootstrap.min.css"/>' rel="stylesheet" >
    <!-- Site CSS -->
    <link href='<c:url value="/resources/css/style.css"/>' rel="stylesheet" >
    <!-- Responsive CSS -->
    <link href='<c:url value="/resources/css/responsive.css"/>' rel="stylesheet" >
    <!-- Custom CSS -->
    <link href='<c:url value="/resources/css/custom.css"/>' rel="stylesheet" >
    
     <link rel="stylesheet" href="path/to/font-awesome/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.12.1/css/all.min.css">
    
    
    
    
    
    
    
    
    

    <!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
      <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
    <![endif]-->

</head>

<body>
    <!-- Start Main Top -->
    <div class="main-top">
        <div class="container-fluid">
            <div class="row">
                <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
				
                  
                    <div class="our-link">
                        <ul>
                            <li><a href="#"><i class="fa fa-user s_color"></i> My Account</a></li>
                            
                            <li><a href="#"><i class="fas fa-headset"></i> Contact Us</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                <%if(session.getAttribute("email")==null){ %>
					<div class="login-box">
						<select id="basic" class="selectpicker show-tick form-control" data-placeholder="Sign In">
							<option>Register Here</option>
							<option>Sign In</option>
						</select>
					</div>
					<%}%>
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

    <!-- Start Main Top -->
    
    <header class="main-header">
        <!-- Start Navigation -->
        <nav class="navbar navbar-expand-lg navbar-light bg-light navbar-default bootsnav">
            <div class="container">
                <!-- Start Header Navigation -->
             
                <!-- End Header Navigation -->

                <!-- Collect the nav links, forms, and other content for toggling -->
                
                <div class="collapse navbar-collapse" id="navbar-menu">
                    <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                        <li class="nav-item"><a class="nav-link" href="dashboard">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="about.html">About Us</a></li>
                        <li class="dropdown active">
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
                        <li class="search"><a href="#"><i class="fa fa-search"></i></a></li>
                        <li class="side-menu"><a href="#">
						<i class="fa fa-shopping-bag"></i>
                            <span class="badge" id="totalcount"><c:out value="${countcart }"></c:out></span>
							<p id="sidecart">My Cart</p>
					</a></li>
                    </ul>
                </div>
                <!-- End Atribute Navigation -->
            </div>
            <!-- Start Side Menu -->
            <div class="side">
                <a href="#" class="close-side"><i class="fa fa-times"></i></a>
                <li class="cart-box">
                    <ul class="cart-list" id="ull">
                    <c:forEach var="i" items="${sidelist }">
                        <li id="lii">
                            <a href="productdis?id=${i.productid}" class="photo"><img src='<c:url value="/resources/images/${i.productimage}"/>' class="cart-thumb" alt="" /></a>
                            <h6 id="productn${i.productid }"><a href="#"><c:out value="${i.productname }"></c:out> </a></h6>
                            <p><span id="productq${i.productid }"><c:out value="${i.quantity }"></c:out></span> x - <span class="price" id="productp${i.productid }"><c:out value="${i.price }"></c:out></span></p>
                        </li>
                        </c:forEach>
                    </ul>
                    
                     <a href="cart" class="btn btn-default hvr-hover btn-cart">VIEW CART</a>
                </li>
            </div>
            <!-- End Side Menu -->
        </nav>
        <!-- End Navigation -->
    </header>
    <!-- End Main Top -->
  <div class="alert alert-success" id="productalert"  role="alert" style="display:none; text-align:center; justify-content: center;">
  					Product Added to Cart Successfully   
  </div>
    <!-- Start Top Search -->
    <div class="top-search">
        <div class="container">
            <div class="input-group">
                <span class="input-group-addon"><i class="fa fa-search"></i></span>
                <input type="text" class="form-control" placeholder="Search">
                <span class="input-group-addon close-search"><i class="fa fa-times"></i></span>
            </div>
        </div>
    </div>
    <!-- End Top Search -->

    <!-- Start All Title Box -->
   
    <!-- End All Title Box -->

    <!-- Start Shop Detail  -->
    <div class="shop-detail-box-main">
        <div class="container">
            <div class="row">
                <div class="col-xl-5 col-lg-5 col-md-6">
                    <div id="carousel-example-1" class="single-product-slider carousel slide" data-ride="carousel">
                        <div class="carousel-inner" role="listbox">
                            <div class="carousel-item active">  <img src='<c:url value="/resources/images/${pic}"/>' class="d-block w-100"  alt="First slide"> </div>
                            <div class="carousel-item"> <img src='<c:url value="/resources/images/${pic}"/>' class="d-block w-100" alt="Second slide"> </div>
                            <div class="carousel-item"> <img src='<c:url value="/resources/images/${pic}"/>' class="d-block w-100" alt="Third slide"> </div>
                        </div>
                        <a class="carousel-control-prev" href="#carousel-example-1" role="button" data-slide="prev"> 
						<i class="fa fa-angle-left" aria-hidden="true"></i>
						<span class="sr-only">Previous</span> 
					</a>
                        <a class="carousel-control-next" href="#carousel-example-1" role="button" data-slide="next"> 
						<i class="fa fa-angle-right" aria-hidden="true"></i> 
						<span class="sr-only">Next</span>
					</a>
                        <ol class="carousel-indicators">
                            <li data-target="#carousel-example-1" data-slide-to="0" class="active">
                                <img class="d-block w-100 img-fluid" src="images/smp-img-01.jpg" alt="" />
                            </li>
                            <li data-target="#carousel-example-1" data-slide-to="1">
                                <img class="d-block w-100 img-fluid" src="images/smp-img-02.jpg" alt="" />
                            </li>
                            <li data-target="#carousel-example-1" data-slide-to="2">
                                <img class="d-block w-100 img-fluid" src="images/smp-img-03.jpg" alt="" />
                            </li>
                        </ol>
                    </div>
                </div>
                <c:forEach var="prod" items="${list }">
                <div class="col-xl-7 col-lg-7 col-md-6">
                    <div class="single-product-details">
                    	<input type="hidden" value="${prod.productId }" id="productid">
                        <h2 id="prodname"><c:out value="${prod.productName }"></c:out></h2>
                        <h5> <del><c:out value="${prod.productPrice+200 }"></c:out></del>&nbsp;&nbsp;&nbsp;<span id="prodprice"><c:out value="${prod.productPrice }"></c:out></span></h5>
                        <p class="available-stock"><span> Stock Left  <c:out value="${prod.productStock }"></c:out> available </span><p>
						<h4>Short Description:</h4>
						<p><c:out value="${prod.productDisc }"></c:out> </p>
						<ul>
							<li>
								<div class="form-group quantity-box">
									<label class="control-label">Quantity</label>
									<input class="form-control" value="1" min="1" max="${prod.productStock }" type="number" id="quantity">
								</div>
							</li>
						</ul>

						

						<div class="add-to-btn">
							<div class="add-comp">
							  	<!-- <a class="btn hvr-hover" data-fancybox-close="" href="#">Buy New</a> -->
								<a class="btn hvr-hover" data-fancybox-close="" href="#" id="${prod.productId }" onclick="checkelement()">Add to cart</a>								
							</div>
							<div class="share-bar">
								<a class="btn hvr-hover" href="#"><i class="fab fa-facebook" aria-hidden="true"></i></a>
								<a class="btn hvr-hover" href="#"><i class="fab fa-google-plus" aria-hidden="true"></i></a>
								<a class="btn hvr-hover" href="#"><i class="fab fa-twitter" aria-hidden="true"></i></a>
								<a class="btn hvr-hover" href="#"><i class="fab fa-pinterest-p" aria-hidden="true"></i></a>
								<a class="btn hvr-hover" href="#"><i class="fab fa-whatsapp" aria-hidden="true"></i></a>
							</div>
						</div>
                    </div>
                </div>
                </c:forEach>
                
                
            </div>
			
			

            
        </div>
    </div>
    <!-- End Cart -->

    <!-- Start Instagram Feed  -->
    <div class="instagram-box" style="background-color: white;">
        <div class="main-instagram owl-carousel owl-theme">
        
        <c:forEach var="bc" items="${belowcrowsel }">
            <div class="item">
                <div class="ins-inner-box">
                <a href="productdis?id=${bc.productId}">
                   <img src='<c:url value="/resources/images/${bc.productImage}"/>'>
                   <h1 style="color:red;">${bc.productName}</h1>
                   <!--  <div class="hov-in"> -->
                        <i class="fab fa-${bc.category }"></i>
                    <!-- </div> -->
                    </a>
                </div>
            </div>
        </c:forEach>
           
        </div>
    </div>
    <!-- End Instagram Feed  -->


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
                            <h4>About Freshshop</h4>
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.</p> 
							<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. </p> 							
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
                                    <p><i class="fas fa-map-marker-alt"></i>Address: Michael I. Days 3756 <br>Preston Street Wichita,<br> KS 67213 </p>
                                </li>
                                <li>
                                    <p><i class="fas fa-phone-square"></i>Phone: <a href="tel:+1-888705770">+1-888 705 770</a></p>
                                </li>
                                <li>
                                    <p><i class="fas fa-envelope"></i>Email: <a href="mailto:contactinfo@gmail.com">contactinfo@gmail.com</a></p>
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
    <div class="footer-copyright">
        <p class="footer-company">All Rights Reserved. &copy; 2023 
            
    </div>
    <!-- End copyright  -->

    <a href="#" id="back-to-top" title="Back to top" style="display: none;">&uarr;</a>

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
    
   
   
   <script type="text/javascript">
   
   
   function checkelement()
   {
	   var idr=document.getElementById("productid").value;
	   if(document.getElementById("quantity").value>100)
		   {
		   	 alert("Value Cannot be Greater than 100");
		   	 location.reload();
		   }
	   else if(document.getElementById("quantity").value<0)
		   {
		   		alert("Value Cannot be Less Than 0");
		   		location.reload();
		   }
	 //  alert("check element");
	 else{
	   $.ajax({
			type:"GET",
			url: "productcheck",
			dataType:"json",
			data:{id:idr},
			success:function(response){
				//alert(response);
				var pr=response.toString();
					if(pr=="false")
						vali(idr);
					else
						validonothing(idr);
				}
			});
	 }
   }
   	function vali(a)
   	{
   	//alert("inside vali()");
   	var str=a;
   	var quant=document.getElementById("quantity").value;
   	 $.ajax({
				type:"GET",
				url: "productviewadd",
				dataType:"json",
				data:{id:str,quantity:quant},
				success : function(response) {
					document.getElementById("productalert").style.display="block";
					setInterval('document.getElementById("productalert").style.display="none"', 2500);
					
					 var ul=document.getElementById("ull");
					 var li = document.createElement('li');
					
					 
					 var prodname=document.getElementById("prodname").innerHTML;
					 var quant=document.getElementById("quantity").value;
					 var prodprice=document.getElementById("prodprice").innerHTML;
					 var id=document.getElementById("productid").value;
			
					 
	li.innerHTML="<a href=\"#\" class=\"photo\"><img src=\"#\" class=\"cart-thumb\" alt=\"\" /></a> <h6><a href=\"#\" id=\"prodn\">\"prodname\"</a></h6>  <p><span id=\"prodq\">  x  </span> - <span class=\"price\" id=\"prodp\"></span></p>";
				
					 
 
					 ul.appendChild(li);
				
				var n=Number(document.getElementById("totalcount").innerHTML);
				document.getElementById("totalcount").innerHTML=n+1;
				document.getElementById("prodn").innerHTML=prodname;
				document.getElementById("prodq").innerHTML=quant;
				document.getElementById("prodp").innerHTML=prodprice;
					
					
				document.getElementById("sidecart").click();
				}
			});
   }
   	
   	function validonothing(a)
   	{
   		//alert("inside validonothing ()");
   		var quant=document.getElementById("quantity").value;
   		var a=document.getElementById("productid").value;
   	 $.ajax({
			type:"GET",
			url: "productviewupdate",
			dataType:"json",
			data:{quantity:quant,id:a},
			success : function(response) {
				
			}
   	 });
	document.getElementById("productq"+a).innerHTML=document.getElementById("quantity").value;
	document.getElementById("sidecart").click();
	document.getElementById("productalert").style.display="block";
	setInterval('document.getElementById("productalert").style.display="none"', 2000);
   		
   		
   		
   	}
   </script>
    
    
</body>

</html>  