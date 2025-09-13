<%@ Page Language="C#" AutoEventWireup="true" CodeFile="user.aspx.cs" Inherits="user" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Bakery Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
	<meta charset="utf-8">
	<meta name="keywords" content="Baked a Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
	<script>
		addEventListener("load", function () {
			setTimeout(hideURLbar, 0);
		}, false);

		function hideURLbar() {
			window.scrollTo(0, 1);
		}
	</script>
	<link href="css/bootstrap.css" rel='stylesheet' type='text/css' />
	<link href="css/contact.css" rel='stylesheet' type='text/css' />
	<link href="css/style.css" rel='stylesheet' type='text/css' />
	<link href="css/fontawesome-all.css" rel="stylesheet">
	<link href="//fonts.googleapis.com/css?family=Poiret+One" rel="stylesheet">
	<link href="//fonts.googleapis.com/css?family=Roboto:100,100i,300,300i,400,400i,500,500i,700" rel="stylesheet">

  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.4.1/css/bootstrap.min.css">

  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>

  <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>

  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js"></script>

    <style>
        .nav-item{
        background:violet;
        color:white;
        border:6px solid white;
        
        border-radius:10px;
        }

        .nav-item:hover{
        background:violet;
        color:white;
        border:6px solid white;
        box-shadow:0px 1px purple;
        }
        </style>
</head>
<body>
    <form runat="server">
    <div>
    <header>
		<div class="top-bar_sub container-fluid">
			<div class="row">
				<div class="col-md-4 top-forms text-left mt-4"  data-aos="fade-up">
					<span>Welcome <b><asp:Label ID="Label2" runat="server" Text=""></asp:Label></b>&nbsp;!</span>
					<span class="mx-lg-4 mx-md-2  mx-1">
						<a href="logout.aspx" style="text-decoration:none;">
							<i class="fas fa-lock"></i> Sign Out</a>
					</span>
					
				</div>
				<div class="col-md-4 logo text-center" data-aos="fade-up">
					<a class="navbar-brand" href="index.html">
						<i class="fab fa-gitkraken"></i> <font color="yellow" face="algerian">Bakery</font></a>
				</div>

				<div class="col-md-4 log-icons text-right"  data-aos="fade-up">

					<ul class="social_list1 mt-4">

						<li>
							<a href="#" class="facebook1 mx-2">
								<i class="fab fa-facebook-f"></i>

							</a>
						</li>
						<li>
							<a href="#" class="dribble3">
								
                                <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
							</a>
						</li>
						<li>
							<a href="AddtoCart.aspx" class="twitter2 mx-2">
								<i class="fas fa-cart-plus"></i>
							</a>
						</li>
						<li>
							<a href="#" class="pin">
								<i class="fab fa-pinterest-p"></i>
							</a>
						</li>
					</ul>
				</div>
			</div>
		</div>
	</header>
	
	<!--//banner-->
	<!--/nav-->
	
            <div class="header_top" id="home">
		<nav class="navbar navbar-expand-lg navbar-light bg-light">
			<button class="navbar-toggler navbar-toggler-right mx-auto" type="button" data-toggle="collapse" data-target="#navbarSupportedContent"
			    aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
				<span class="navbar-toggler-icon"></span>
			</button>


			<div class="collapse navbar-collapse" style="background:white;">
				<ul class="navbar-nav mx-auto" id="d1" style="background:blue;border:10px solid white;text-indent:30px;">
					
					<li class="nav-item">
						<a class="nav-link" href="user.aspx"><font color="white" size="3"><b>Order Now</b></font></a>
					</li>
					
					<li class="nav-item">
						<a class="nav-link" href="userorder_list.aspx"><font color="white" size="3"><b>Listed Orders</b></font></a>
					</li>

                    
				</ul>
			</div>
		</nav>

	</div>



    
        <div class="banner">



		<div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel">
			<ol class="carousel-indicators">
				<li data-target="#carouselExampleIndicators" data-slide-to="0" class="active"></li>
				<li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
				<li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
				<li data-target="#carouselExampleIndicators" data-slide-to="3"></li>
			</ol>



			<div class="carousel-inner" role="listbox">
				<div class="carousel-item active">
					<div class="carousel-caption">
						<h3>Bakers Delight Your
							<span>Local Baker</span>
						</h3>

					</div>
				</div>
				<div class="carousel-item item2">
					<div class="carousel-caption">
						<h3>Freshly baked all day
							<span>Every day!</span>
						</h3>

					</div>
				</div>
				<div class="carousel-item item3">
					<div class="carousel-caption">
						<h3>Bakers Delight Your
							<span>Local Baker</span>
						</h3>

					</div>
				</div>
				<div class="carousel-item item4">
					<div class="carousel-caption">
						<h3>Freshly baked all day
							<span>Every day!</span>
						</h3>

					</div>
				</div>
			</div>
			<a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-slide="prev">
				<span class="carousel-control-prev-icon" aria-hidden="true"></span>
				<span class="sr-only">Previous</span>
			</a>
			<a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-slide="next">
				<span class="carousel-control-next-icon" aria-hidden="true"></span>
				<span class="sr-only">Next</span>
			</a>
		</div>
	</div>
	<!--//nav-->
	<ol class="breadcrumb">
		<li class="breadcrumb-item">
			<a href="index.aspx">Home</a>
		</li>
		<li class="breadcrumb-item active">Show Products</li>
	</ol>
	<!--/main-->
	<section class="banner-bottom">

		<h3 class="tittle">Product List</h3>
		<p class="sub text-center">We love to discuss your idea</p>
		
		<div class="ad-inf-sec">
			<div class="container">
				<div class="address row">

					<div class="col-lg-4 address-grid" data-aos="zoom-in">
						<div class="row address-info">
							<div class="col-md-4 address-left text-center">
								<i class="far fa-map"></i>
							</div>
							<div class="col-md-8 address-right text-left">
								<h6>Address</h6>
								<p> Sanskruti Apartment,B-205,Post Office,Virar(E).</p>
							</div>
						</div>

					</div>
					<div class="col-lg-4 address-grid" data-aos="zoom-in">
						<div class="row address-info">
							<div class="col-md-4 address-left text-center">
								<i class="far fa-envelope"></i>
							</div>
							<div class="col-md-8 address-right text-left">
								<h6>Email</h6>
								<p><a href="mailto:example@email.com"> krishsecured@gmail.com</a>

								</p>
							</div>

						</div>
					</div>
					<div class="col-lg-4 address-grid" data-aos="zoom-in">
						<div class="row address-info">
							<div class="col-md-4 address-left text-center">
								<i class="fas fa-mobile-alt"></i>
							</div>
							<div class="col-md-8 address-right text-left">
								<h6>Phone</h6>
								<p>7208921898</p>

							</div>

						</div>
					</div>
				</div>
			</div>
		</div>
        <br/>
		<div class="container" style="border:5px solid grey;border-radius:10px;">
		    <br />
            <h2 style="text-align:center;font-family:algerian;color:red">Bakery Products&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </h2>

            <asp:DropDownList AutoPostBack="true" ID="DropDownList2" style="border:1px solid blue;padding:8px;border-radius:10px;outline:none;position:absolute;top:25px;" runat="server" OnSelectedIndexChanged="DropDownList2_SelectedIndexChanged">
                <asp:ListItem>Select Category</asp:ListItem>
             <asp:ListItem>Breads & Buns</asp:ListItem>
         <asp:ListItem>Cakes</asp:ListItem>
             <asp:ListItem>Rusk Toast</asp:ListItem>
             <asp:ListItem>Pies</asp:ListItem>
             <asp:ListItem>Pastries</asp:ListItem>
             <asp:ListItem>Sweets</asp:ListItem>
             <asp:ListItem>Ice Creams</asp:ListItem>
             <asp:ListItem>Muffin & Cupcakes</asp:ListItem>
             <asp:ListItem>Chocolate Snacks</asp:ListItem>
            </asp:DropDownList>
            &nbsp; 
            <asp:DataList ID="DataList1" runat="server" RepeatColumns="5" OnItemCommand="DataList1_ItemCommand">
                
                
                <ItemTemplate>
                          

                    <table style="border:5px double skyblue" cellspacing="4" cellpadding="5" bordercolor="orange" >
                        <tr align="center">
                            
                            <br />
                            <td colspan="2" style="border:5px double skyblue;background:skyblue;color:white;"><b><font size="4"><%# Eval("pname") %></font></b></td>
                        </tr>
                        
                        <tr align="center">
                            <hr />
                            
                            <td colspan="2"><asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("image") %>' Height="140" Width="190"></asp:Image></td>
                            
                                           
                        </tr>

                        

                        <tr align="center">
                            <td colspan="2"><b>Price:</b><%# Eval("price") %>&nbsp;Rs.</td>
                            
                        </tr>

                        <tr align="center">
                            <td colspan="2" style="border:5px double skyblue"><b>Quantity </b>
                                <asp:DropDownList ID="DropDownList1" runat="server">
            <asp:ListItem>1</asp:ListItem>
            
            
        </asp:DropDownList>
                                

                            </td>
                            
                        </tr>
                            
                                
                        <tr align="center">
                            <td colspan="2" style="border:5px double skyblue">
                                <asp:LinkButton ID="LinkButton1" title="Add to Cart" CommandArgument='<%# Eval("pid") %>' CommandName="addtocart" runat="server"><img src="images/cart.png" height="50" width="50"></img>


                                </asp:LinkButton>     
                                </td>
                        </tr>

                       
                    </table>
                
                        
                </ItemTemplate>
                
		    </asp:DataList>	
            <br/>
		</div>
	</section>
	<!--//main-->
	<!--footer-->
	<footer>
		<div class="container">
			<div class="row">
				<div class="col-lg-4 footer-grid text-left" data-aos="fade-right" >
					<h3>About US</h3>
					<p>We are Provides such kinds of Products that's all Products are Branded with Free Home Delivery.</p>
					<div class="read">
						<a href="" class="btn btn-primary read-m">Read More</a>
					</div>
				</div>
				<!-- subscribe -->
				<div class="col-lg-8 subscribe-main footer-grid text-left" data-aos="fade-left">
					<h2>Subscribe for hot updates</h2>
					<div class="subscribe-main text-left">
						<div class="subscribe-form">
							
								<input class="form-control" type="email" placeholder="Enter your email...">
								<button type="submit" class="btn btn-primary submit">Submit</button>
							

						</div>
						<p>We respect your privacy.No spam ever!</p>
					</div>
					<!-- //subscribe -->
					<div class="footer-cpy text-left">
						<div class="copyrighttop">
							<ul>
								<li class="mx-lg-3 mx-md-2 mx-1">
									<a class="facebook" href="#">
										<i class="fab fa-facebook-f"></i>
										<span>Facebook</span>
									</a>
								</li>
								<li>
									<a class="facebook" href="#">
										<i class="fab fa-twitter"></i>
										<span>Twitter</span>
									</a>
								</li>
								<li class="mx-lg-3 mx-md-2 mx-1">
									<a class="facebook" href="#">
										<i class="fab fa-google-plus-g"></i>
										<span>Google+</span>
									</a>
								</li>
								<li>
									<a class="facebook" href="#">
										<i class="fab fa-pinterest-p"></i>
										<span>Pinterest</span>
									</a>
								</li>
							</ul>
						</div>
						<div class="copyrightbottom">
							<p>© 2020 Bakery. All Rights Reserved | Design by&nbsp; Robo Krish</p>

						</div>
					</div>
				</div>
			</div>
			<!-- //footer -->
		</div>
	</footer>
	<!---->

	<!---->
	<!-- js -->
	<script src="js/jquery-2.2.3.min.js"></script>
	<!-- //js -->
	<!-- /js files -->
	<link href='css/aos.css' rel='stylesheet prefetch' type="text/css" media="all" />
	<link href='css/aos-animation.css' rel='stylesheet prefetch' type="text/css" media="all" />
	<script src='js/aos.js'></script>
	<script src="js/aosindex.js"></script>
	<!-- //js files -->
	<!--/ start-smoth-scrolling -->
	<script src="js/move-top.js"></script>
	<script src="js/easing.js"></script>
	<script>
		jQuery(document).ready(function ($) {
			$(".scroll").click(function (event) {
				event.preventDefault();
				$('html,body').animate({
					scrollTop: $(this.hash).offset().top
				}, 900);
			});
		});
	</script>
	<!--// end-smoth-scrolling -->
	<script>
		$(document).ready(function () {
			/*
									var defaults = {
							  			containerID: 'toTop', // fading element id
										containerHoverID: 'toTopHover', // fading element hover id
										scrollSpeed: 1200,
										easingType: 'linear' 
							 		};
									*/

			$().UItoTop({
				easingType: 'easeOutQuart'
			});

		});
	</script>
	<a href="#home" class="scroll" id="toTop" style="display: block;">
		<span id="toTopHover" style="opacity: 1;"> </span>
	</a>
	<!-- //Custom-JavaScript-File-Links -->
	<script src="js/bootstrap.js"></script>

    </div>
 
        
 
</form>
      
</body>
</html>
