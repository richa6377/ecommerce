<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
     <%@ taglib uri = "http://java.sun.com/jsp/jstl/functions" prefix = "fn" %>
    <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Order Details</title>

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
    
    <!-- End Main Top -->

    <!-- Start Main Top -->
    
    <!-- End Main Top -->

    <!-- Start Top Search -->
   
    <!-- End Top Search -->

    <!-- Start Slider -->
    
    <!-- End Slider -->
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
                
                	<h1>Yours Orders </h1>  
                	   
                    <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                        <li class="nav-item active"><a class="nav-link" href="dashboard">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="about">About Us</a></li>
                        <li class="nav-item"><a class="nav-link" href="dashboard">Shop</a></li>
                        <li class="nav-item"><a class="nav-link" href="gallery.html">Gallery</a></li>
                        <li class="nav-item"><a class="nav-link" href="contact-us.html">Contact Us</a></li>
                    </ul>
                </div>
                <!-- /.navbar-collapse -->

                <!-- Start Atribute Navigation -->
               
                <!-- End Atribute Navigation -->
            </div>
            <!-- Start Side Menu -->
            
           <%--  <div class="side">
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
                            <span class="float-right" id="total"><strong>Total</strong>:<span id="totalamount"> ${totalamount }</span></span>
                     
                </li>
            </div> --%>
            <!-- End Side Menu -->
        </nav>
        <!-- End Navigation -->
    </header>
    <c:set var="hel" value="${orderitems }"></c:set>
    <c:if test="${fn:length(hel)==0}">
    	<center><h1>There Are No Orders Currently.</h1></center>
    </c:if>
    <c:forEach var="i" items="${orderitems }">
		<div class="row special-list" style="border: 1px solid black;">
	 			
                <div class="col-lg-3 col-md-6 special-grid best-seller">
                    <div class="products-single fix">
                        <div class="box-img-hover">
                            <div class="type-lb">
                               
                            </div>
                       
					<img src='<c:url value="/resources/images/${i.image}"/>' class="img-fluid" alt="product_images" height=120px width=150px>
						
						      
                            
                            <div class="maskk-icon">
                                <ul>
                                   
                                </ul>
                               
                               
                            </div>
                        </div>
                        <div class="why-text">
                            <h4 id="prod_name${product.productId }"><c:out value="${product.productName }"></c:out></h4>
                            
                        </div>
                          
                    </div>
                  
                </div>
                <div class="col-lg-3 col-md-6 special-grid best-seller" style="max-width:60%">
                		 
                       <a href="#" onclick="myFunction(this)" id="${i.orderid}"><h1><c:out value="${i.productname }"></c:out></h1></a>
                       
                       <h1>RS.<span id="prod_price"><c:out value="${i.price }"></c:out></span></h1>
                       <h2>Ordered Date- &nbsp; <span id="prod_price" >${i.date }</span></h2>
                       <h2>Order-ID- &nbsp; <span id="prod_id" >${i.orderid }</span></h2>
                       <c:if test="${i.dod==curdate }"><h2>Product Delivered</h2></c:if>
                       <c:if test="${i.dod!=curdate }"><h2>Estimated Delivery by - &nbsp; <span id="prod_dod" >${i.dod }</span></h2></c:if>
                       
                       <%-- <h3>GET IT BY<%=%></h3> --%>
                   </div>
                </div>	    
                
                
                
                
             </c:forEach> 
	


    <!-- Start Footer  -->
    
    <!-- End Footer  -->

    <!-- Start copyright  -->
    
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
    <script src="<c:url value="/resources/js/jquery-ui.js"/>"></script>
      <script src="<c:url value="/resources/js/jquery.nicescroll.min.js"/>"></script>
      <script src="//ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>
      
      
      <script type="text/javascript">
      
      function myFunction(a) {
    	  var str=a.id;
          var myWindow = window.open("orders_product_detail?id="+str, "_blank", "toolbar=no,scrollbars=yes,resizable=yes,top=500,left=500,width=500,height=400");
      }
  
      </script>
   

</body>
</html>