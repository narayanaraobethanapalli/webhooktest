<nav class="navbar bg-light navbar-light">

                <a href="home" class="navbar-brand mx-4 mb-3" >
                    <!-- <h3 class="text-primary"><i class="fa fa-hashtag me-2"></i>SMART METERS</h3> -->
                    <img style="width:186px;" alt="not found" src="images/logos/Animation.gif">
                </a>
                
                <div class="navbar-nav w-100" id="menuDiv">
                
                    <a href="home" class="nav-item nav-link"><i class="fa fa-tachometer-alt me-2"></i>Dashboard</a>
                    <a href="smProjectStatus" class="nav-item nav-link"><i class="fa fa-tasks me-2"></i>Project Status</a>
                    <a href="loadProfiles" class="nav-item nav-link"><i class="fa fa-copy me-2"></i>Profile Data</a>
                  <!--   <a href="prepaidConfig" class="nav-item nav-link"><i class="fa fa-podcast me-2"></i>Prepaid Services</a> -->
                    
                   <div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" style="cursor:pointer;"><i class="fa fa-unlink me-2"></i>Prepaid Configuration</a>
                        <div class="dropdown-menu bg-transparent border-0">
                        	<a href="prepaidServices" class="nav-item nav-link"><i class="fa fa-podcast me-2"></i>Prepaid Services</a>
                        	<a href="ledgerReport" class="nav-item nav-link"><i class="fa fa-copy me-2"></i>Prepaid Daily Ledger</a> 
                        </div>
                    </div>
                    
                    
                    <div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" style="cursor:pointer;"><i class="fa fa-users-cog me-2"></i>Consumer Analysis</a>
                        <div class="dropdown-menu bg-transparent border-0">
                        	<a href="dailyConsumptionNegativeCount" class="dropdown-item">Negative Consumption</a>
                        	<a href="serviceConnectionAnalysis?phase=3&voltageType=Low" class="dropdown-item">Low Voltage 3 Phase SCs</a>
						    <a href="serviceConnectionAnalysis?phase=3&voltageType=High" class="dropdown-item">High Voltage 3 Phase SCs</a>
						    <a href="voltageMissingServicesCT" class="dropdown-item">Voltage Missing Services(CT)</a>
						    <a href="currentMissingServicesCT" class="dropdown-item">Current Missing Services(CT)</a>
                        </div>
                    </div>
                    
                    
                    <div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" style="cursor:pointer;"><i class="fa fa-indent me-2"></i>Network Analysis</a>
                        <div class="dropdown-menu bg-transparent border-0">
                        	<a href="dtrSaidiSaifi" class="dropdown-item">DTR SAIDI SAIFI</a>
                        	<a href="dtrAnalysis" class="dropdown-item">DTR Analysis</a>
                        	<a href="fdr11KvAnalysis" class="dropdown-item">11KV Feeder Analysis</a>
                        </div>
                    </div>
                    
                    
                    <div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" style="cursor:pointer;"><i class="fa fa-unlink me-2"></i>RC - DC</a>
                        <div class="dropdown-menu bg-transparent border-0">
                        	<a href="rcdcReport" class="dropdown-item">RC-DC Report</a>
                        	<a href="rcDcAgeWiseReport" class="dropdown-item">RC DC Age Wise </a>
                        </div>
                    </div>
                    
                    
                    <div class="nav-item dropdown">
						<a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" style="cursor:pointer;"><i class="fa fa-th me-2"></i>Exceptions</a>
						<div class="dropdown-menu bg-transparent border-0">
                        	<a href="smComplaintsReport" class="dropdown-item">SM Complaints </a>
                        	<a href="fdrDtrNewChargeReport" class="dropdown-item">DTR Installation</a>
                        	<a href="smMrtToAeslReport" class="dropdown-item">SM MRT to AESL</a	>
						</div>
					</div>
					
                    
                    <div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" style="cursor:pointer;"><i class="fa fa-th me-2"></i>Outliers</a>
                        <div class="dropdown-menu bg-transparent border-0">
                        	<a href="smSteertLights" class="dropdown-item">Street Lights-Day Consumption</a>
                    		<a href="smGovtBodies" class="dropdown-item">Govt Bodies-Night Consumption</a>
                        </div>
                    </div>
					

 					<a href="smValidations" class="nav-item nav-link"><i class="fa fa-copy me-2"></i>Validation Estimate Edit</a>
 					


                    
                   <!--<div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown"><i class="fa fa-list-alt me-2"></i>Insights</a>
                        <div class="dropdown-menu bg-transparent border-0">
                        	<a href="smValidations" class="dropdown-item">VEE</a>
                       </div> -->
                        
          </div>
                    
                    
                   
</nav>
<script type="text/javascript">
$('#menuDiv a').each(function(){
	var a_href = $(this).attr('href');
	$("#menuDiv a").addClass("nav-item nav-link");
	if((window.location.href).includes(a_href)){
		$(this).addClass("nav-item nav-link active");
    }
})
</script>