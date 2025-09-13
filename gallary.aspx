<%@ Page Language="C#" AutoEventWireup="true" CodeFile="gallary.aspx.cs" Inherits="gallary" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bakery Management System</title>
    <link rel="icon" href="images/cake6.jpg" />
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
	<meta charset="utf-8"/>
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
	<link rel="stylesheet" href="css/flexslider.css" type="text/css" media="screen" property="" />
	<link href="css/style.css" rel='stylesheet' type='text/css' />
	<link href="css/fontawesome-all.css" rel="stylesheet"/>
	<link href="css/simpleLightbox.css" rel='stylesheet' type='text/css' />
	<link href="//fonts.googleapis.com/css?family=Poiret+One" rel="stylesheet"/>
	<link href="//fonts.googleapis.com/css?family=Lato:100i,300,300i,400,400i,700,700i,900" rel="stylesheet"/>
	<link href="//fonts.googleapis.com/css?family=Roboto:100,100i,300,300i,400,400i,500,500i,700" rel="stylesheet"/>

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
    
    <div>
   <header>
		<div class="top-bar_sub container-fluid">
			<div class="row">
				<div class="col-md-4 top-forms text-left mt-4"  data-aos="fade-up">
					<span>Welcome Back!</span>
					<span class="mx-lg-4 mx-md-2  mx-1">
						<a href="#" style="text-decoration:none;" >
							<i class="fas fa-lock"></i> Sign In</a>
					</span>
					<span>
						<a href="#" style="text-decoration:none;">
							<i class="far fa-user"></i> Register</a>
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
							<a href="#" class="twitter2">
								<i class="fab fa-twitter"></i>

							</a>
						</li>
						<li>
							<a href="#" class="dribble3 mx-2">
								<i class="fab fa-dribbble"></i>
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
					<li class="nav-item" style="text-align:center;">
						<a class="nav-link" href="index.aspx"><font color="white" size="3"><b>Home</b></font>
							<span class="sr-only">(current)</span>
						</a>
					</li>
					<li class="nav-item">
						<a class="nav-link" href="about.aspx"><font color="white" size="3"><b>About</b></font></a>
					</li>
					
					<li class="nav-item">
						<a class="nav-link" href="blogs.aspx"><font color="white" size="3"><b>Blog</b></font></a>
					</li>

                    <li class="nav-item">
						<a class="nav-link" href="gallary.aspx"><font color="white" size="3"><b>Gallary</b></font></a>
					</li>
					

                    <li class="nav-item">
						<a class="nav-link" href="contact.aspx"><font color="white" size="3"><b>Contact</b></font></a>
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
		<li class="breadcrumb-item active">Gallery</li>
	</ol>
	<!--/main-->
	<!--/Gallry-->
	<section class="banner-bottom">
		<div class="container">
			<h3 class="tittle">Our Gallery</h3>
			<div class="row inner-sec">
				<div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p1.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/p1.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>
					<div class="section_1_gallery_grid" data-aos="zoom-in">
						<a title="Very Very Tasty and Popular." href="images/p2.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/p2.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>
				</div>
				<div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/p4.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>
					<div class="section_1_gallery_grid" data-aos="zoom-in">
						<a title="Very Very Tasty and Popular." href="images/p5.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/p5.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>
				<div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p3.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/p3.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>
					<div class="section_1_gallery_grid" data-aos="zoom-in">
						<a title="Very Very Tasty and Popular." href="images/p2.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/p2.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

                    
				</div>

                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake1.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>
					

				</div>

                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake2.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>



                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake3.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>


                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake4.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>


                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake5.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>


                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake6.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>

                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake7.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>

                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cake8.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>


                <div class="col-md-4 proj_gallery_grid" data-aos="zoom-in">
					<div class="section_1_gallery_grid">
						<a title="Very Very Tasty and Popular." href="images/p4.jpg">
							<div class="section_1_gallery_grid1">
								<img src="images/cakes4.jpg" alt=" " class="img-fluid" />
								<div class="proj_gallery_grid1_pos">
									<h3>Baked Food</h3>
									<p>Very Fantastic</p>
								</div>
							</div>
						</a>
					</div>

				</div>

			</div>
		</div>
	</section>
	<!--//gallery-->
	<!--footer-->
	<footer>
		<div class="container">
			<div class="row">
				<div class="col-lg-4 footer-grid text-left" data-aos="fade-right" >
					<h3>About US</h3>
					<p>We are Provides such kinds of Products that's all Products are Branded with Free Home Delivery.</p>
					<div class="read">
						<a href="#" class="btn btn-primary read-m">Read More</a>
					</div>
				</div>
				<!-- subscribe -->
				<div class="col-lg-8 subscribe-main footer-grid text-left" data-aos="fade-left">
					<h2>Subscribe for hot updates</h2>
					<div class="subscribe-main text-left">
						<div class="subscribe-form">
							<form action="#" method="post" class="subscribe_form">
								<input class="form-control" type="email" placeholder="Enter your email..." required="">
								<button type="submit" class="btn btn-primary submit">Submit</button>
							</form>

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
							<p>© 2020 Bakery. All Rights Reserved | Design by Robo Krish</p>

						</div>
					</div>
				</div>
			</div>
			<!-- //footer -->
		</div>
	</footer>
	<!---->

	<!-- js -->
	<script src="js/jquery-2.2.3.min.js"></script>
	<!-- //js -->
	<!-- simpleLightbox -->
	<script src="js/simpleLightbox.js"></script>
	<script>
		$('.proj_gallery_grid a').simpleLightbox();
	</script>
	<!-- //simpleLightbox -->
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



<div class="modal fade" id="myModal2">
    <div class="modal-dialog">
      <div class="modal-content">
      
        <!-- Modal Header -->
        <div class="modal-header">
         
          <button type="button" class="close" data-dismiss="modal">&times;</button>
        </div>
        
        <!-- Modal body -->
        <div class="modal-body">
        
				<div class="container">

<div class="form-group">
      <h3 style="text-align:center;font-family:algerian;color:violet">Bakery System Login</h3>
      
    </div>
<hr/>
<div class="card">
			<div class="card card-body">
	<div class="container">
  
  <form  method="post" id="a1" runat="server">
  <div class="form-group">
      
    </div>
  
    <div class="form-group">
      <label for="email">Username:</label>
        <asp:TextBox  class="form-control" placeholder="Enter Username" ID="TextBox1" runat="server"></asp:TextBox>
       
    </div>
	
	<div class="form-group">
      <label for="email">Password:</label>
        <asp:TextBox ID="TextBox2" placeholder="Enter Password" class="form-control" runat="server" TextMode="Password"></asp:TextBox>
    </div>
    
   
        <asp:Button class="btn btn-secondary" ID="Button1" runat="server" Text="Login"  TextMode="Password"/>
  </form>
  </div>
</div>
		 
        </div>
        
        <!-- Modal footer -->
        <div class="modal-footer">
          <button type="button" class="btn btn-danger" data-dismiss="modal">Close</button>
        </div>
        
      </div>
    </div>
  </div>
  
</div>
  
</div>


    
</body>
</html>
