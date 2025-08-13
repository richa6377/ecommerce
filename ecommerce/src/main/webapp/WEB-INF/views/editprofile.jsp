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
    <title>Edit Profile</title>
   

    <!-- Site Icons -->
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
    <link rel="apple-touch-icon" href="images/apple-touch-icon.png">
 
 	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.12.1/css/all.min.css">
 	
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
               <!--  <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                     <div class="our-link">
                        <ul>
                            <li><a href="#"><i class="fa fa-user s_color"></i> My Account</a></li>
                            <li><a href="#"><i class="fas fa-location-arrow"></i> Our location</a></li>
                            <li><a href="#"><i class="fas fa-headset"></i> Contact Us</a></li>
                        </ul>
                    </div> 
                </div> -->
                <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                 <%if(session.getAttribute("email")==null){ %>
					<div class="login-box">
						<select id="basic" class="selectpicker show-tick form-control" data-placeholder="Sign In">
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
                <h1>Edit Profile </h1>
                    <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                        <li class="nav-item"><a class="nav-link" href="dashboard">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="about">About Us</a></li>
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
                <%-- <div class="attr-nav">
                    <ul>
                        <li class="search"><a href="#"><i class="fa fa-search"></i></a></li>
                        <li class="side-menu"><a href="#">
						<i class="fa fa-shopping-bag"></i>
                            <span class="badge">${cartnumber }</span>
							<p editable="false">My Cart</p>
					</a></li>
                    </ul>
                </div> --%>
                <!-- End Atribute Navigation -->
            </div>
            <!-- Start Side Menu -->
           
            <!-- End Side Menu -->
        </nav>
        <!-- End Navigation -->
    </header>
    <!-- End Main Top -->
		 <div class="alert alert-success" id="productalert"  role="alert" style="display:none; text-align:center; justify-content: center;">
  				Details Updated Successfully   
  		</div>
    <!-- Start Top Search -->
   <!--  <div class="top-search">
        <div class="container">
            <div class="input-group">
                <span class="input-group-addon"><i class="fa fa-search"></i></span>
                <input type="text" class="form-control" placeholder="Search">
                <span class="input-group-addon close-search"><i class="fa fa-times"></i></span>
            </div>
        </div>
    </div> -->
    <!-- End Top Search -->

    <!-- Start All Title Box -->
    
    <!-- End All Title Box -->

    <!-- Start Cart  -->
  <div class="content" style=" max-width: 60em;
  margin: auto;
  background: white;
  padding: 10px;">
    	<div class="col-sm-6 col-lg-6 mb-3" style="max-width: 75%;">
                    <div class="checkout-address">
                        <div class="title-left">
                            <h3>Billing address</h3>
                        </div>
                       
                            <div class="mb-3">
                                <label for="username">Name</label>
                                <div class="input-group">
                                    <input type="text" class="form-control" id="FirstName" name="name" placeholder="" value="${customer.name }">
                                    <div class="invalid-feedback" style="width: 100%;"> Your Name is required. </div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="username">Phone Number</label>
                                <div class="input-group">
                                    <input type="text" class="form-control" id="phone" name="phone" placeholder="" value="${customer.contact }"  >
                                    <div class="invalid-feedback" style="width: 100%;"> Your username is required. </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label for="email">Email Address</label>
                                <input type="email" class="form-control" id="email" name="email" placeholder="" value="${customer.email }">
                                <div class="invalid-feedback"> Please enter a valid email address for shipping updates. </div>
                            </div>
                          <%--   <div class="mb-3">
                                <label for="address">Address</label>
                                <input type="text" class="form-control" id="address" placeholder="" value="${customer.address }" required>
                                <div class="invalid-feedback"> Please enter your shipping address. </div>
                            </div> --%>
                            <div class="mb-3">
                            	<label for="address">Please Select Address To Update</label>
                            	<select name="category" class="form-control" id="selectBox" onclick="printvalue()">
                            	<c:forEach var="address" items="${address }">
                            	   <option value="${address}" id="${address }" ><c:out value="${address }"></c:out></option>
                            	   </c:forEach>
                            	</select>
                            </div>
                               <div class="mb-3">
                                <label for="address">Address</label>
                                <input type="text" class="form-control" id="address" name="address" placeholder="">
                                <div class="invalid-feedback"> Please enter your shipping address. </div>
                            </div>
                            <!-- <div class="mb-3">
                                <label for="address2">Address 2 *</label>
                                <input type="text" class="form-control" id="address2" placeholder=""> </div> -->
                            <!-- <div class="row">
                                <div class="col-md-5 mb-3">
                                    <label for="country">Country *</label>
                                    <select class="wide w-100" id="country">
									<option value="Choose..." data-display="Select">Choose...</option>
									<option value="United States">United States</option>
								</select>
                                    <div class="invalid-feedback"> Please select a valid country. </div>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label for="state">State *</label>
                                    <select class="wide w-100" id="state">
									<option data-display="Select">Choose...</option>
									<option>California</option>
								</select>
                                    <div class="invalid-feedback"> Please provide a valid state. </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label for="zip">Zip *</label>
                                    <input type="text" class="form-control" id="zip" placeholder="" required>
                                    <div class="invalid-feedback"> Zip code required. </div>
                                </div>
                            </div> -->
                            <hr class="mb-4">
                            
                            <hr class="mb-4">
                           
                            <button onclick="updatedetails()">Update Record</button>
                            
                            <hr class="mb-1"> 
                    </div>
                </div>
                </div>
    <!-- End Cart -->

    <!-- Start Instagram Feed  -->
    
    <!-- End Instagram Feed  -->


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
      
      <script type="text/javascript">
		<%if(session.getAttribute("upstatus")!=null){
			if(session.getAttribute("upstatus").equals("pass"))
			{
				%>
				document.getElementById("productalert").innerHTML="Details Updated Successfully ";
				document.getElementById("productalert").style.display="block";
				setInterval('document.getElementById("productalert").style.display="none"', 3000);
				
		<%	}
			else
			{ %>
			document.getElementById("productalert").className="alert alert-danger";
			document.getElementById("productalert").innerHTML="Please Enter Proper Values";
			document.getElementById("productalert").style.display="block";
			setInterval('document.getElementById("productalert").style.display="none"', 3000);
			
		<%	}
		}  session.removeAttribute("upstatus");%>
      
		
      </script>
      <script type="text/javascript">
      function printvalue()
		{
			
    	  var selectBox = document.getElementById("selectBox");
    	    var selectedValue = selectBox.value;
			document.getElementById("address").value=selectedValue;
			
		}
      
      </script>
      
      <script type="text/javascript">
      function updatedetails()
      {
    	  var name=document.getElementById("FirstName").value;
    	  var phone=document.getElementById("phone").value;
    	  var email=document.getElementById("email").value;
    	  var addres=document.getElementById("address").value;
    	  var selectBox = document.getElementById("selectBox");
  	      var selectedValue = selectBox.options[selectBox.selectedIndex].value;
    	  $.ajax({
    			type:"POST",
				url: "editprofileupdate",
				dataType:"json",
				data:{name:name,phone:phone,email:email,address:addres,selectedval:selectedValue},
				success : function(response)
				{
					location.reload();
				}
    	  });
      }
      </script>
      
      
</body>

</html>