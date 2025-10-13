<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<%-- <jsp:include page="../pluginsForTemplate.jsp" />
<jsp:include page="../pluginsForCommon.jsp" />
<jsp:include page="../pluginsForDataTable.jsp" />
<jsp:include page="../pluginsForDatePicker.jsp" /> --%>

 <jsp:include page="plugins.jsp" />
<style>

table {
	display: block;
	overflow-x: auto;
	white-space: nowrap;
}

form div {
  display: inline !important;
  margin-left: 50px !important; /* Optional: Add spacing between buttons */
}

form label {
  display: inline; /* Or inline-block */
}


.radioClass{
     height:16px; width:16px; 
     vertical-align: middle;
     cursor:pointer;
}

label span{
                margin-left: 10px;
                font-weight: 900;
}

.labelFonts b{
                   /* font-size:12px; */
 }

#borderId{
              background-color: #E7E9EB;
              border-radius: 5px;
              padding: 0.01em 16px;
              margin: 20px 0;
              box-shadow: 0 2px 4px 0 rgba(0, 0, 0, 0.16), 0 2px 10px 0 rgba(0, 0, 0, 0.12) !important;
              text-align:center;
}
.PrepaidConfiTables col-5{
	
}
  
</style>

<script src="https://code.highcharts.com/highcharts.js"></script>
<script src="https://code.highcharts.com/modules/exporting.js"></script>
<script src="https://code.highcharts.com/modules/export-data.js"></script>
<script src="https://code.highcharts.com/modules/accessibility.js"></script>
<script src="https://code.highcharts.com/themes/adaptive.js"></script>
</head>
<body>

 <div class="position-relative bg-white d-flex p-0">
      
        <!-- Sidebar Start -->
        <div class="sidebar pe-4 pb-3">
            <jsp:include page="sideMenu.jsp" />
        </div>
        <!-- Sidebar End -->


        <!-- Content Start -->
        <div class="content">
            <jsp:include page="header.jsp" />
           
			<div class="card">
				<div class="card-body">
					<h4 class="pageHeading">Prepaid Configuration</h4>
		
		<div id="borderId">
				    <div class="row">
							<div class="col-md-2">
								<label class="labelFonts"><b>Circle Name</b></label><br>
								<select id="circle" name="circle" style="width: 100%;" onchange="getDropDownSelectionsData('DIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b>Division Name</b></label><br>
								<select id="division" name="division" style="width: 100%;" onchange="getDropDownSelectionsData('SUBDIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b>Service Connection</b></label><br>
								<select id="subdivision" name="subdivision" style="width: 100%;" onchange="getDropDownSelectionsData('SECTIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2 submitBtn">
								<button type="submit" class="btn btn-primary mr-1 cls-submit" onclick="getSearch()">Submit</button>
							</div>
							
				    </div>
			</div>
			
			<!-- =================================== this is for data =================================== -->
<div class="PrepaidConfiTables">
<div class="row"> <!-- this is for heading boxes -->
	<div class="col-3">
		<div class="card card_shadow">
			<span class="Heading">eWallet</span>
			<span class="CardValue">E21720114</span>
		</div>
	</div>
	<div class="col-3">
		<div class="card card_shadow">
			<span class="Heading">Topup During the Month</span>
			<span class="CardValue">168</span>
		</div>
	</div>
	<div class="col-3">
		<div class="card card_shadow">
			<span class="Heading">Consumed During the Month</span>
			<span class="CardValue">310.25</span>
		</div>
	</div>
	<div class="col-3">
		<div class="card card_shadow">
			<span class="Heading">Balance as on Date</span>
			<span class="CardValue">23.16</span>
		</div>
	</div>
</div>


<div class="tableBg Bg00">
<div class="table-responsive">
	<table class="table table-bordered">
	    <thead class="tbl-header">
	        <tr class="table-primary text-center">
	            <th>Circle Name</th>
	            <th>Division Name</th>
	            <th>Sub Div Name</th>
	            <th>Section Name</th>
	            <th>Consumer Name</th>
	            <th>Meter No</th>
	            <th>Contract Load</th>
	            <th>Bill Status</th>
	            <th>Prepaid Start Date</th>
	        </tr>
	    </thead>
	    <tbody>
            <tr class="text-center">
                <td>115451I900010052</td>
                <td>20418960</td>
                <td>P.V.A.SATHRI</td>
                <td>2004-11</td>
                <td>1</td>
                <td>1</td>
                <td>ERO-NARSIPATNAM</td>
                <td>ANAKAPALLI</td>
                <td>NARSIPATNAM</td>
            </tr>
	    </tbody>
	</table>
</div>
</div>

<div class="row">
<div class="col-5">
<div class="tableBg Bg01">
	<div class="TableHeading">
		<span>AESL Daily Calculation</span>
	</div>
	<div class="table-responsive">
		<table class="table table-bordered">
		    <thead class="tbl-header">
		        <tr class="table-primary text-center">
		            <th>Bill Date</th>
		            <th>Bill Units</th>
		            <th>Energy Charge</th>
		            <th>ED Charge</th>
		            <th>Total Amount</th>
		            <th>Record Create Date</th>
		        </tr>
		    </thead>
		    <tbody>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
	            <tr class="text-center">
	                <td>115451I900010052</td>
	                <td>20418960</td>
	                <td>P.V.A.SATHRI</td>
	                <td>2004-11</td>
	                <td>1</td>
	                <td>1</td>
	            </tr>
		    </tbody>
		</table>
	</div>
</div>
</div>
<div class="col-7">
<div class="row">
	<div class="col-6">
	<div class="tableBg Bg02">
		<div class="TableHeading">
			<span>Post Paid Closing Bill</span>
		</div>
		<div class="table-responsive">
			<table class="table table-bordered">
			    <thead class="tbl-header">
			        <tr class="table-primary text-center">
			            <th>Bill Last Date</th>
			            <th>Bill Units</th>
			            <th>Energy Charge</th>
			            <th>ED Charge</th>
			            <th>Other Charge</th>
			            <th>Total Bill Amount</th>
			        </tr>
			    </thead>
			    <tbody>
		            <tr class="text-center">
		                <td>10-08-2025</td>
		                <td>24</td>
		                <td>168.00</td>
		                <td>1.44</td>
		                <td>632.56</td>
		                <td>802.00</td>
		            </tr>
			    </tbody>
			</table>
		</div>
	</div>
	</div>
	<div class="col-6">
	<div class="tableBg Bg03">
		<div class="TableHeading">
			<span>Monthly Minimum Charges</span>
		</div>
		<div class="table-responsive">
			<table class="table table-bordered">
			    <thead class="tbl-header">
			        <tr class="table-primary text-center">
			            <th>Bill Last Date</th>
			            <th>Bill Units</th>
			            <th>Energy Charge</th>
			            <th>ED Charge</th>
			            <th>Other Charge</th>
			            <th>Total Bill Amount</th>
			        </tr>
			    </thead>
			    <tbody>
		            <tr class="text-center">
		                <td>10-08-2025</td>
		                <td>24</td>
		                <td>168.00</td>
		                <td>1.44</td>
		                <td>632.56</td>
		                <td>802.00</td>
		            </tr>
			    </tbody>
			</table>
		</div>
		</div>
	</div>
	
	<div class="col-12">
	<div class="tableBg Bg04">
		<div class="TableHeading">
			<span>Top Up Master</span>
		</div>
		<div class="table-responsive">
			<table class="table table-bordered">
			    <thead class="tbl-header">
			        <tr class="table-primary text-center">
			            <th>SCNO</th>
			            <th>UKSCNO</th>
			            <th>Name</th>
			            <th>Category</th>
			        </tr>
			    </thead>
			    <tbody>
		            <tr class="text-center">
		                <td>115451I900010052</td>
		                <td>20418960</td>
		                <td>P.V.A.SATHRI</td>
		                <td>2004-11</td>
		            </tr>
		            <tr class="text-center">
		                <td>115451I900010052</td>
		                <td>20418960</td>
		                <td>P.V.A.SATHRI</td>
		                <td>2004-11</td>
		            </tr>
		            <tr class="text-center">
		                <td>115451I900010052</td>
		                <td>20418960</td>
		                <td>P.V.A.SATHRI</td>
		                <td>2004-11</td>
		            </tr>
		            <tr class="text-center">
		                <td>115451I900010052</td>
		                <td>20418960</td>
		                <td>P.V.A.SATHRI</td>
		                <td>2004-11</td>
		            </tr>
			    </tbody>
			</table>
		</div>
		</div>
	</div>
	
<!-- 	thi is for chart -->
	<div class="col-12">
		<figure class="highcharts-figure">
		    <div id="container"></div>
		</figure>
	</div>
</div>
</div>
</div>
</div>
			
			<!-- =================================== this is for data end =================================== -->
			
			
			
            <!-- Footer Start -->
            <div class="container-fluid pt-4 px-4">
             <jsp:include page="footer.jsp" />
            </div>
            <!-- Footer End -->
        </div>
        <!-- Content End -->


        <!-- Back to Top -->
        <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
    </div>




<script>
Highcharts.chart('container', {
    chart: {
        type: 'line'
    },
    title: {
        text: 'Day wise Bill Units and Total Amount by Bill Date'
    },
    xAxis: {
        tickPositions: [15, 45, 74, 105],
        labels: {
            formatter: function () {
                const months = ['Jan', 'Feb', 'Mar', 'Apr'];
                return months[Math.floor(this.value / 30)];
            }
        }
    },
    yAxis: {
        title: {
            text: 'Day wise Bill Units and Total Amount'
        }
    },
    legend: {
        align: 'center',
        verticalAlign: 'top',
        layout: 'horizontal'
    },
    plotOptions: {
        line: {
            dataLabels: { enabled: false },
            enableMouseTracking: true
        }
    },
    series: [{
        name: 'Day wise Bill Units',
        data: [
            // Jan (31 days, sum = 300)
            10, 9, 8, 10, 12, 7, 8, 10, 11, 9, 9, 10, 8, 10, 12, 7, 10, 9, 8, 11, 12, 6, 10, 8, 10, 12, 7, 9, 8, 11, 10,

            // Feb (28 days, sum = 300)
            11, 10, 9, 12, 10, 10, 9, 10, 11, 8, 12, 9, 10, 9, 11, 10, 8, 11, 12, 7, 10, 9, 8, 10, 11, 9, 12, 11,

            // Mar (31 days, sum = 300)
            9, 10, 11, 8, 12, 10, 9, 10, 11, 9, 10, 10, 9, 11, 12, 7, 8, 10, 11, 9, 8, 10, 12, 7, 9, 8, 10, 11, 9, 10, 11,

            // Apr (30 days, sum = 300)
            10, 9, 11, 8, 12, 10, 9, 11, 8, 10, 11, 9, 10, 9, 11, 12, 7, 10, 9, 8, 10, 11, 9, 8, 10, 12, 7, 10, 11, 10
        ]
    }, {
        name: 'Total Amount',
        data: [
            // Jan (31 days, fixed at 1800)
            ...Array(31).fill(1800),
            // Feb (28 days, fixed at 2200)
            ...Array(28).fill(2200),
            // Mar (31 days, fixed at 2500)
            ...Array(31).fill(2500),
            // Apr (30 days, fixed at 2000)
            ...Array(30).fill(2000)
        ]
    }]
});

</script>
</body>


</html>