 <jsp:include page="newTheme_CssInclude_page/OfterLoginDashBoardCss_js.jsp" />
 
 <nav class="navbar navbar-expand bg-light navbar-light sticky-top px-4 py-0">
                <a href="home" class="navbar-brand d-flex d-lg-none me-4">
                    <h2 class="text-primary mb-0"><i class="fa fa-hashtag"></i></h2>
                </a>
                <a href="#" class="sidebar-toggler-topHeader flex-shrink-0">
                    <i class="fa fa-bars"></i>
                </a>
                
                
                <div style="width: 100%; text-align: center; font-weight: 700; display: flex; justify-content: center; gap: 30px;">
                	<div class="logo"><img height="40px" alt="not found" src="/images/logos/Logo.png"></div>
                	<div class="headerTittle">
                		<h3 style="margin-bottom: unset; line-height: unset;" class="text-primary"><i class="fa me-2"></i>APEPDCL - SMART METERS - ANALYTICS</h3>
                	</div>
                </div>
                
                <form class="d-none d-md-flex ms-4">
                    <input style="width: 220px;" class="form-control border-0" type="search" placeholder="Search">
                </form>
                
                <div class="navbar-nav align-items-center ms-auto">
                    <!-- <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">
                            <i class="fa fa-envelope me-lg-2"></i>
                            <span class="d-none d-lg-inline-flex">Message</span>
                        </a>
                        <div class="dropdown-menu dropdown-menu-end bg-light border-0 rounded-0 rounded-bottom m-0">
                            <a href="#" class="dropdown-item">
                                <div class="d-flex align-items-center">
                                    <img class="rounded-circle" src="img/user.jpg" alt="" style="width: 40px; height: 40px;">
                                    <div class="ms-2">
                                        <h6 class="fw-normal mb-0">Jhon send you a message</h6>
                                        <small>15 minutes ago</small>
                                    </div>
                                </div>
                            </a>
                            <hr class="dropdown-divider">
                            <a href="#" class="dropdown-item">
                                <div class="d-flex align-items-center">
                                    <img class="rounded-circle" src="img/user.jpg" alt="" style="width: 40px; height: 40px;">
                                    <div class="ms-2">
                                        <h6 class="fw-normal mb-0">Jhon send you a message</h6>
                                        <small>15 minutes ago</small>
                                    </div>
                                </div>
                            </a>
                            <hr class="dropdown-divider">
                            <a href="#" class="dropdown-item">
                                <div class="d-flex align-items-center">
                                    <img class="rounded-circle" src="img/user.jpg" alt="" style="width: 40px; height: 40px;">
                                    <div class="ms-2">
                                        <h6 class="fw-normal mb-0">Jhon send you a message</h6>
                                        <small>15 minutes ago</small>
                                    </div>
                                </div>
                            </a>
                            <hr class="dropdown-divider">
                            <a href="#" class="dropdown-item text-center">See all message</a>
                        </div>
                    </div> -->
                    <!-- <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">
                            <i class="fa fa-bell me-lg-2"></i>
                            <span class="d-none d-lg-inline-flex">Notification</span>
                        </a>
                        <div class="dropdown-menu dropdown-menu-end bg-light border-0 rounded-0 rounded-bottom m-0">
                            <a href="#" class="dropdown-item">
                                <h6 class="fw-normal mb-0">Profile updated</h6>
                                <small>15 minutes ago</small>
                            </a>
                            <hr class="dropdown-divider">
                            <a href="#" class="dropdown-item">
                                <h6 class="fw-normal mb-0">New user added</h6>
                                <small>15 minutes ago</small>
                            </a>
                            <hr class="dropdown-divider">
                            <a href="#" class="dropdown-item">
                                <h6 class="fw-normal mb-0">Password changed</h6>
                                <small>15 minutes ago</small>
                            </a>
                            <hr class="dropdown-divider">
                            <a href="#" class="dropdown-item text-center">See all notifications</a>
                        </div>
                    </div> -->
                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">
                            <!-- <img class="rounded-circle me-lg-2" src="img/user.jpg" alt="" style="width: 40px; height: 40px;"> -->
                            <i class="fa fa-user fontawesome_icons" style="left: 3px;" aria-hidden="true" style="width: 40px; height: 40px;"></i>
                            <span class="d-none d-lg-inline-flex">${loginPhno}</span>
                        </a>
                        <div class="dropdown-menu dropdown-menu-end bg-light border-0 rounded-0 rounded-bottom m-0">
                           <!--  <a href="#" class="dropdown-item">My Profile</a>
                            <a href="#" class="dropdown-item">Settings</a> -->
                            <a href="smweblogout" class="dropdown-item">Log Out</a>
                        </div>
                    </div>
                </div>
            </nav>
            
            
            
<script type="text/javascript">
//Sidebar Toggler 2 top not working
$('.sidebar-toggler-topHeader').click(function () {
    $('.sidebar, .content').toggleClass("open");
    return false;
});
history.pushState(null, null, location.href.split("?")[0]);



var timeoutTimer;
var expireTime = 1000*60*60;//60min
function expireSession(){
    clearTimeout(timeoutTimer);
    timeoutTimer = setTimeout("IdleTimeout()", expireTime);
}
function IdleTimeout() {
    localStorage.setItem("logoutMessage", true);
    window.location.href="/logout";
}
$(document).on('click mousemove scroll', function() {
    expireSession();
});
expireSession();

</script>