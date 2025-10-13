<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">
<meta charset="ISO-8859-1">
 <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="assets/new/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="assets/new/lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    <link href="assets/new/css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="assets/new/css/style.css" rel="stylesheet">
</head>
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
 <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="assets/new/lib/chart/chart.min.js"></script>
    <script src="assets/new/lib/easing/easing.min.js"></script>
    <script src="assets/new/lib/waypoints/waypoints.min.js"></script>
    <script src="assets/new/lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="assets/new/lib/tempusdominus/js/moment.min.js"></script>
    <script src="assets/new/lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="assets/new/lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

    <!-- Template Javascript -->
    <script src="assets/new/js/main.js"></script>
    <script src="new/assets/js/jquery.min.js"></script>
	<script src="assets/swal_js/sweetalert.js"></script>
	<script src="assets/swal_js/swal_ sweetalert2-v11-15-3.js"></script>
	<script>
	 function displayCustomAlert(errorCustomMsg) {
		 Swal.fire({
		 		title: "Warning",
		 		text: errorCustomMsg,
		 		type: "warning",
		 		icon: "warning",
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
	
</html>