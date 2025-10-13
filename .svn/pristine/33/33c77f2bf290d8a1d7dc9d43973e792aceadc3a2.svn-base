<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Smart Meters - Dashboard</title>
<jsp:include page="../plugins.jsp" />
<link rel="stylesheet"
	href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/ui/1.13.2/jquery-ui.js"></script>
<script src="assets/js/tableToExcel.js"></script>

<style>
.nav-tabs .nav-link1.active, .nav-tabs .nav-item.show .nav-link1 {
	color: white;
	background-color: #009CFF;
	border: unset;
	font-weight: bold;
	margin-bottom: -2px;
	text-decoration: none !important;
}

.nav-tabs .nav-link1 {
	text-decoration: none !important;
}

#monthPicker, #fromDate, #toDate, #singleDate {
	width: 140px;
	display: inline-block;
}

label {
	font-size: 13px;
	margin-bottom: 2px;
}

#borderId {
	background-color: #E7E9EB;
	border-radius: 5px;
	padding: 0.01em 16px;
	margin: 20px 0;
	box-shadow: 0 2px 4px 0 rgba(0, 0, 0, 0.16), 0 2px 10px 0
		rgba(0, 0, 0, 0.12) !important;
}

.form-control:disabled, .form-control:read-only {
	background-color: #ffffff;
	opacity: 1;
}

.table-striped>tbody>tr:nth-of-type(odd) {
	--bs-table-accent-bg: unset;
}

.card .table-responsive {
    max-height: 65vh !important;
}
</style>
<script>
    $(function () {
    	$(".dwnExcel").click(function () {
            var table = $("#exportTable");
            // console.log(table);
            debugger;
            TableToExcel.convert(table[0], {
                name: `Service Connection Analysis ${voltageType} Voltage ${phase} Phase SCs.xlsx`,
                sheet: {
                    name: 'Service Connection Analysis'
                }
            });
        });

    });
    </script>
</head>
<body>
	<div class="position-relative bg-white d-flex p-0">
		<div class="sidebar pe-4 pb-3"><jsp:include
				page="../sideMenu.jsp" /></div>
		<div class="content w-100">
			<jsp:include page="../header.jsp" />
			<div class="content-main" style="min-height: 100%;">
				<div class="card">
					<div class="card-body">
						<h4 class="pageHeading">
						Service Connection Analysis ${voltageType}  Voltage (${phase} Phase SCs)
						</h4>
						<!--  
                        <div id="borderId">
                            <div class="d-flex justify-content-center pt-3"></div>
                        </div>
                        -->
						<div id="loaderDiv" style="display: none;" align="center">
							<img src="assets/new/img/lg.dual-ring-loader.gif"
								style="width: 150px;">
						</div>
						<div id="result-container" class="mt-4">
						
						<div class="d-flex justify-content-between mb-2">         
        
         <c:choose>
         	<c:when test="${not empty section}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}&division=${division}&subdivision=${subdivision}"> Back</a>
             </c:when>
             <c:when test="${not empty subdivision}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}&division=${division}"> Back</a>
             </c:when>
             <c:when test="${not empty division}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}"> Back</a>
             </c:when>
             <c:when test="${not empty circle}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}"> Back</a>
             </c:when>
         </c:choose>
       
    </div>

							<div class="table-responsive">
								<table class="table table-bordered table-striped" id="exportTable">
									<thead class="tbl-header">
										<tr class="table-primary text-center">
											<th>S.No</th>
											<th>Circle</th>
											<th>Division</th>
											<th>Sub Division</th>
											<th>Section</th>
																														
											<th>SCNO</th>
											<th>Name</th>
											<th>Category</th>
											<th>Load Unit</th>
											<th>Phase</th>
											<th>Contracted Load</th>
											<th>No. of Slots</th>
											
										</tr>
									</thead>
									<tbody>
										<c:choose>
											<c:when test="${not empty listData}">
												<c:forEach var="row" items="${listData}"
													varStatus="status">
													<tr class="text-center">
														<td>${status.index + 1}</td>
														<td style="text-align:left;" >${row['CIRCLE_NAME']}</td>
														<td style="text-align:left;">${row['DIVISION_NAME']}</td>
														<td style="text-align:left;" >${row['SUBDIV_NAME']}</td>
														<td style="text-align:left;" >${row['SECTION_NAME']}</td>
														
														<td>${row['SCNO']}</td>
														<td style="text-align:left;" >${row['NAME']}</td>
														<td>${row['CATEGORY']}</td>
														<td>${row['LOAD_UNIT']}</td>
														
														<td>${row['PHASE']}</td>
														<td>${row['CONTRACTED_LOAD']}</td>
														<td>
															<a href="getServiceConnectionAnalysisSlotsListDayWise?month=${month}&scNo=${row['SCNO']}&voltageType=${voltageType}&viewType=${viewType}&phase=${phase}&circle=${circle}&division=${division}&subdivision=${subdivision}&section=${section}">${row['NOOFSLOTS']}</a>
														</td>
														
													</tr>
												</c:forEach>
											</c:when>
											<c:otherwise>
												<tr>
													<td colspan="12" class="text-center">No data found</td>
												</tr>
											</c:otherwise>
										</c:choose>
									</tbody>
								</table>
							</div>
							
							
							<div class="row element" style="display: block;">
			         <div style="display: flex; justify-content: flex-end; gap: 10px;">
                                    <button class="dwnExcel" >Download EXCEL Report</button>
                     </div>
			</div>
							
						</div>
					</div>
				</div>
			</div>
			<jsp:include page="../footer.jsp" />
		</div>
		<a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i
			class="bi bi-arrow-up"></i></a>
	</div>
</body>
</html>
