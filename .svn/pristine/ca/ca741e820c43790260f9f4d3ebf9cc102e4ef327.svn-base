<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <title>Smart Meters</title>
    <!-- Meta -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0, minimal-ui">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="description" content="APEPDCL" />
    <meta name="keywords" content="free dashboard template, free admin, free bootstrap template, bootstrap admin template, admin theme, admin dashboard, dashboard template, admin template, responsive" />
    <meta name="author" content="codedthemes">
    
    <!-- Google font-->
    <link href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600" rel="stylesheet">
    <!-- Required Fremwork -->
    <link rel="stylesheet" type="text/css" href="assets/css/bootstrap/css/bootstrap.min.css">
    <!-- themify-icons line icon -->
    <link rel="stylesheet" type="text/css" href="assets/icon/themify-icons/themify-icons.css">
    <!-- ico font -->
    <link rel="stylesheet" type="text/css" href="assets/icon/icofont/css/icofont.css">
    <!-- Style.css -->
    <link rel="stylesheet" type="text/css" href="assets/css/style.css">
    <link rel="stylesheet" href="new/assets/css/responsive css.css" />
    <link rel="stylesheet" href="new/assets/css/compatible_styling.css">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    
    <style type="text/css">
    .enter-numbr {
	position: relative;
	padding: 0px !important;
	display: flex;
	}
    </style>
    <script>
	//For disable backword button
	history.pushState(null, null, "login");
    window.onpopstate = function () {
        history.go(1);
    };
</script>

</head>

<body class="fix-menu">

<!-- new style include page -->
<jsp:include page="newTheme_CssInclude_page/js_css_includePage.jsp" />

        <!-- Pre-loader start -->
    <div class="theme-loader">
        <div class="loader-track">
            <div class="loader-bar"></div>
        </div>
    </div>
    <!-- Pre-loader end -->
    <div class="loginPageTittle">
        	<span>APEPDCL - SMART METERS - ANALYTICS</span>
     </div>

    <section class="login p-fixed d-flex text-center bg-primary common-img-bg">
        <!-- Container-fluid starts -->
        <div class="container" style="max-width: 74%;">
            <div class="row">
            	<div class="col-sm-6" style="display: flex; align-items: center;">
            		<img class="loginImg" style="height: 46vh;" alt="not found" src="images/logos/Animation.gif">
            	</div>
                <div class="col-sm-6">
                    <div class="login-card card-block auth-body ml-auto" style="display: block;" >
                        <form class="md-float-material" id="loginform" method="post" action="javascript:;" autocomplete="off">
<!--                             <div class="text-center ms_mar_top" > -->
                                <!-- <img style="width: 250px;display: block; margin: auto;" src="new/images/EP MRT Logo.png" alt="logo.png">&nbsp;&nbsp;&nbsp; <h3 style="font-family: bold;margin-top: 0px;"></h3> -->
<!--                             </div> -->
                            <div class="auth-box" style="margin-bottom: 25px;">
                            
                            <div class="LogoTittle">
	                            <div class="logo"><img alt="not found" src="/images/logos/Logo.png"></div>

	                            <span class="tittle">Login</span>
<!-- 	                            <span class="subtittle">Login to your account to continue</span> -->
                            </div>
                            
                            <div style="text-align:center;color: red;" id="failMsg" class="failure-message">${errorMsg}</div>
                            <div id="loginDiv">
                                <div style="padding:2px 20px;">
	                                <div class="userinputgroup">
			        					<span>Phone Number</span>
<!-- 										<i class="fa fa-user fontawesome_icons" style="left: 3px;" aria-hidden="true"></i> -->
										<i class="fa-solid fa-phone fontawesome_icons" style="left: 3px;" aria-hidden="true"></i>
										<input id="phno" name="phno" type="text" class="userInput allowNumeric" placeholder="Enter Valid Phone Number" required="required" maxlength="10"> 
										<span class="md-line"></span>
									</div>
									<div class="userinputgroup">
								 	<div class="col-md-12 col-sm-12 col-xs-12 captch-mobile-block forMobile"> 
										<canvas id="captchaCanvas" width="125" height="40"></canvas>
										<button id="captchResetId" onclick="reloadCaptcha()"> <i class="fa fa-refresh"></i> </button>
									</div>	
									<div class="col-md-12 col-sm-12 col-xs-12 enter-numbr captch-mobile-input-block forMobile"> 
									 	<input id="captchVal" type="text" class="allowAlphaNumeric CaptchaInput" placeholder="CAPTCHA" class="form-control" maxlength="6" oncopy="return false" onpaste="return false" onselectstart="return false" oncut="return false"> 
									 </div>
									</div>
								</div>
								<div class="row" style="padding:10px 20px;">
                                    <div class="col-md-12">
                                        <button style="font-size: 16px;" type="button" class="btn btn-primary btn-md btn-block waves-effect text-center m-b-20 loginbtn" id="sendOtpBtn" onclick="sendOtp()" disabled="disabled">Sign in</button>
                                    </div>
                                </div>
                                </div>
                                <div id="rcDcOtpDiv" style="display: none; padding: 10px 0px 20px 0px;">
                                <div id="otpDiv" ></div>
                                <div id="otpBtnDiv" style="margin-top: 10px;"></div>
                                </div>
 							<div id="dvLoading" style="display: none;"></div>
                            </div>
                        </form>
                        <!-- end of form -->
                    </div>
                    <!-- Authentication card end -->
                </div>
                <!-- end of col-sm-12 -->
            </div>
            <!-- end of row -->
        </div>
        <!-- end of container-fluid -->
    </section>
    
    <!-- Required Jquery -->
    <script src='assets/js1/login.js'></script>
    <script type="text/javascript" src='assets/js1/AesUtil.js'></script>
	<script type="text/javascript" src='assets/js1/pbkdf2.js'></script>
	<script type="text/javascript" src='assets/js1/aes.js'></script>  
	
    <script type="text/javascript" src="assets/js/jquery/jquery.min.js"></script>
    <script type="text/javascript" src="assets/js/jquery-ui/jquery-ui.min.js"></script>
    <script type="text/javascript" src="assets/js/popper.js/popper.min.js"></script>
    <script type="text/javascript" src="assets/js/bootstrap/js/bootstrap.min.js"></script>
    <!-- jquery slimscroll js -->
    <script type="text/javascript" src="assets/js/jquery-slimscroll/jquery.slimscroll.js"></script>
    <!-- modernizr js -->
    <script type="text/javascript" src="assets/js/modernizr/modernizr.js"></script>
    <script type="text/javascript" src="assets/js/modernizr/css-scrollbars.js"></script>
    <script type="text/javascript" src="assets/js/common-pages.js"></script>
    <script type="text/javascript">
    $(document).ready(function() { 
    	$('#phno').val('');
    	$('#captchVal').val('');
    	
    	 reloadCaptcha();
    	 $('#phno').keyup(function (event) { 
    		 checkPreValid();
    	  });
    	 $('#captchVal').keyup(function (event) {            
    		 checkPreValid();
    	  });
    	 
    	 $('.allowNumeric').keypress(function (e) {
  		    var regex = new RegExp("^[0-9]+$");
  		    var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
  		     if (regex.test(str)) {
  		        return true;
  		    } 
  		    e.preventDefault();
  		    return false;
  		});
  		
  		 $('.allowNumeric').bind("cut copy paste",function(e) {
  		     e.preventDefault();
  		 });
  		 
    	 $('.allowAlphaNumeric').keypress(function (e) {
 		    var regex = new RegExp("^[a-zA-Z0-9]+$");
 		    var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
 		     if (regex.test(str)) {
 		        return true;
 		    } 
 		    e.preventDefault();
 		    return false;
 		});
 		
 		 $('.allowAlphaNumeric').bind("cut copy paste",function(e) {
 		     e.preventDefault();
 		 });
 		 
 		$("#sendOtpBtn").on( "click", function() {
 			$('#failMsg').html('');
 			var phno=$('#phno').val().trim();
 			var captchVal=$('#captchVal').val().trim();
 			if(phno == undefined || phno === ''){
 				$('#failMsg').html('Please enter mobile number!');
 				$('#failMsg').show();
 				$('form#loginform #phno').val('');
 				return false;
 			}
 			if(phno.length != 10){
 				$('#failMsg').html('Please enter valid mobile number!');
 				$('#failMsg').show();
 				$('form#loginform #phno').val('');
 				return false;
 			}
 			if(captchVal == undefined || captchVal === ''){
 				$('#failMsg').html('Please enter captch!');
 				$('#failMsg').show();
 				$('form#loginform #captchVal').val('');
 				return false;
 			}
 			if(phno.length==10&&captchVal.length==6){
 				$('#dvLoading').show();
 				$('#loginDiv').hide();
 				$('#dvLoading').html('<div class="loaderDisplay" align="center"><img src="assets/new/img/lg.dual-ring-loader.gif" style="width:150px;"></div>');
 				setTimeout("sendOtp(0)", 1000);
 				//sendOtp(0);
 			$('#otpDiv').html('<input type="hidden" id="phno" name="phno" value="'+phno+'"/><input type="hidden" id="captchVal" name="captchVal" value="'+captchVal+'"/><b><span style="color: #4e1073;font-size: 16px;font-family: serif;">OTP :</span></b>'+
						'<input type="text" id="otpVal" class="optInput" name="otpVal" placeholder="Please Enter OTP" maxlength="6" size="6" style="width:200px;"/> '+
						'<span class="countdown" style="color: red;"></span>');
	    	 $('.countdown').html('');
	    	 
 			}
	    });
    });
   function checkPreValid(){
	   $("#sendOtpBtn").attr('disabled' , true);
	   if($('#phno').val().trim().length==10&&$('#captchVal').val().trim().length==6){
		   $("#sendOtpBtn").attr('disabled' , false);
	   }
   }
   
   function sendOtp(sendOtpFlag){
	  // alert(sendOtpFlag);
		if(sendOtpFlag>=0&&sendOtpFlag<=1){
			var sta=sendOtptoEndUser();
			    if(!sta){
			    	return false;
			    }else{
			    	$('#loginDiv').html('');
			    	$('#loginDiv').show();
					$('#dvLoading').html('');
			    	$('#rcDcOtpDiv').show();
			$('#otpBtnDiv').html('<button id="otpBtn" class="btn btn-primary mr-1 cls-submit" onclick="validateOtp()">Validate</button> &nbsp;&nbsp;&nbsp;<button id="otpBtnBack" class="btn btn-primary mr-1 cls-submit" onclick="backOtp()">Back</button>');
		    $('.countdown').html('');
		  
		 sendOtpFlag=sendOtpFlag+1;	
	    var timer2 = "3:01";
	    var interval = setInterval(function() {
		
	    var timer = timer2.split(':');
	      //by parsing integer, I avoid all extra string processing
	      var minutes = parseInt(timer[0], 10);
	      var seconds = parseInt(timer[1], 10);
	      --seconds;
	      minutes = (seconds < 0) ? --minutes : minutes;
	      seconds = (seconds < 0) ? 59 : seconds;
	      seconds = (seconds < 10) ? '0' + seconds : seconds;
	      //minutes = (minutes < 10) ?  minutes : minutes;
	      $('.countdown').html(minutes + ':' + seconds);
	      if (minutes < 0) {
	    	  $('.countdown').html('');
	    	  $('#otpBtnDiv').html('<button  class="btn btn-primary mr-1 cls-submit" onclick="sendOtp('+sendOtpFlag+')">Re Send OTP</button> &nbsp;&nbsp;&nbsp;<button id="otpBtnBack" class="btn btn-primary mr-1 cls-submit" onclick="backOtp()">Back</button>');
	    	  clearInterval(interval);
	      }
	      //check if both minutes and seconds are 0
	      if ((seconds <= 0) && (minutes <= 0)) {
	    	  $('.countdown').html('');
	    	  $('#otpBtnDiv').html('<button  class="btn btn-primary mr-1 cls-submit" onclick="sendOtp('+sendOtpFlag+')">Re Send OTP</button> &nbsp;&nbsp;&nbsp;<button id="otpBtnBack" class="btn btn-primary mr-1 cls-submit" onclick="backOtp()">Back</button>');
	    	  clearInterval(interval);
	      }
	      timer2 = minutes + ':' + seconds;
	    }, 1000);
		}
		}else{
			$('#otpBtnDiv').html('Please try later...');
		    $('.countdown').html('');
		}
		
	}
   
   function sendOtptoEndUser(){
		var myMap = {};
		var usernameEncyption = Encrypt($('#phno').val());
		var passwordEncription = Encrypt($('#captchVal').val());
		myMap["phno"]=usernameEncyption;
		myMap["captchVal"]=passwordEncription;
		
		var sta=false;
		$.ajax({
			url : "getOTPSMlogin",
			type : 'POST',
			data : JSON.stringify(myMap),
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType: "application/json",
		    processData : false,
		    async : false,
			beforeSend: function () {}
			}).done(function (response) {
				if(response=='fail'){
					location.href="login?msg=Unable to send OTP...";
				}else if(response=='error'){
					location.href="login?msg=Something went wrong...";
				}else if(response=='session'){
					location.href="login?msg=Session expired, please login...";
				}else if(response=='invalid'){
					location.href="login?msg=Invalid Captcha...";
				}else{
					displayCustomAlert(response);	
					sta=true;
				}
			});
		return sta;
	}
   
	 function reloadCaptcha() {
	    	var convasText = "";
			$('#captchVal').val('');
			var URL = 'generateCaptcha';
			var params = '';
			$.ajax({
				url: URL,
				type: 'POST',
				data: params,
				async: true,
				success: function(response){
					
					convasText = response;
					const canvas = document.getElementById('captchaCanvas');
				    const ctx = canvas.getContext('2d');
				    // Clear the canvas
				    ctx.clearRect(0, 0, canvas.width, canvas.height);
				    // Set the background color
				    ctx.fillStyle = '#f0f0f0';
				    ctx.fillRect(0, 0, canvas.width, canvas.height);
				    ctx.font = '30px Arial';
				    ctx.fillStyle = '#333';
				    ctx.textAlign = 'center';
				    ctx.textBaseline = 'middle';

				    // Draw the text on the canvas
				    ctx.fillText(response, canvas.width / 2, canvas.height / 2);
				    addNoise(ctx, canvas);
					return false;
				},
				error: function (e) {
					convasText = '';
					return false;
				}
			});
		}
	 function addNoise(ctx, canvas) {
		    const numLines = 100;
		    const numDots = 5000;

		    // Draw random lines
		    for (let i = 0; i < numLines; i++) {
		        const x1 = Math.random() * canvas.width;
		        const y1 = Math.random() * canvas.height;
		        const x2 = Math.random() * canvas.width;
		        const y2 = Math.random() * canvas.height;

		        ctx.strokeStyle = 'rgba(0.1, 0.1, 0.5, 0.1)';
		        ctx.lineWidth = 1;
		        ctx.beginPath();
		        ctx.moveTo(x1, y1);
		        ctx.lineTo(x2, y2);
		        ctx.stroke();
		    }

		    // Draw random dots
		    for (let i = 0; i < numDots; i++) {
		        const x = Math.random() * canvas.width;
		        const y = Math.random() * canvas.height;

		        ctx.fillStyle = 'rgba(0.1, 0.1, 0.5, 0.1)';
		        ctx.beginPath();
		        ctx.arc(x, y, 1, 0, 2 * Math.PI);
		        ctx.fill();
		    }
		}
	 function backOtp(){
		 location.reload();
	 }
	 
	 function displayCustomAlert(errorCustomMsg) {
		 Swal.fire({
		 		title: "",
		 		text: errorCustomMsg,
		 		type: "info",
		 		icon: "info",
		 		showCancelButton: false,
		 		confirmButtonColor: '#6777ef',
		 		cancelButtonColor: '#DD6B55',
		 		confirmButtonText: 'OK',
		 		closeOnConfirm: true,
		 		closeOnCancel: true
		 	}).then((result) => {
		 		if(result.isConfirmed){
		 			 return false;
		 		}
		 	});
		}
    </script>

</body>
<script src="new/assets/js/jquery.min.js"></script>
	<script src="assets/swal_js/sweetalert.js"></script>
	<script src="assets/swal_js/swal_ sweetalert2-v11-15-3.js"></script>
</html>

