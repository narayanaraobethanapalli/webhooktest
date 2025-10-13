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
                name: `Day Wise Service Connection Analysis ${voltageType} Voltage ${phase} Phase SCs.xlsx`,
                sheet: {
                    name: 'Day Wise Service Connection Analysis'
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
						Day Wise Service Connection Analysis ${voltageType}  Voltage (${phase} Phase SCs) Slots Details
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
        
						<c:url var="backUrl" value="getServiceConnectionAnalysisSlotsList">
						<c:param name="viewType" value="${viewType}" />
						<c:param name="voltageType" value="${voltageType}" />
						<c:param name="phase" value="${phase}" />
						<c:param name="month" value="${month}" />

						<c:if test="${not empty circle}">
						<c:param name="circle" value="${circle}" />
						</c:if>
						<c:if test="${not empty division}">
						<c:param name="division" value="${division}" />
						</c:if>
						<c:if test="${not empty subdivision}">
						<c:param name="subdivision" value="${subdivision}" />
						</c:if>
						<c:if test="${not empty section}">
						<c:param name="section" value="${section}" />
						</c:if>
						</c:url>

						<a class="btn btn-secondary" href="${backUrl}">Back</a>

       
    </div>

							<div class="table-responsive">
								<table class="table table-bordered table-striped" id="exportTable">
									<thead class="tbl-header">
										<tr class="table-primary text-center">
											<th>S.No</th>
																									
											<th>SCNO</th>
											<th>Date</th>
											<th>Slots</th>
											
										</tr>
									</thead>
									<tbody>
									    <c:set var="totalSlots" value="0" scope="page"/>
										<c:choose>
											<c:when test="${not empty listData}">
												<c:forEach var="row" items="${listData}"
													varStatus="status">
													<tr class="text-center">
														<td>${status.index + 1}</td>
														<td>${row['SCNO']}</td>
														<td>${row['TS_DT']}</td>
														<td>
															<a href="getServiceConnectionAnalysisSlotsListDetails?month=${row['TS_DT']}&scNo=${scNo}&voltageType=${voltageType}&phase=${phase}&viewType=${viewType}&circle=${circle}&division=${division}&subdivision=${subdivision}&section=${section}">	${row['NOOF_SLOTS']} </a>
														</td>
														
													</tr>
													<c:set var="totalSlots" value="${totalSlots + row['NOOF_SLOTS']}" scope="page"/>
												</c:forEach>
											</c:when>
											<c:otherwise>
												<tr>
													<td colspan="4" class="text-center">No data found</td>
													
												</tr>
											</c:otherwise>
										</c:choose>
									</tbody>
									
									<tfoot>
									    <tr class="table-secondary text-center fw-bold">
									        <th colspan="3" style="text-align:right">Total</th>
									        
									        <th>
									        <a href="getServiceConnectionAnalysisSlotsListDetails?month=${month}&scNo=${scNo}&voltageType=${voltageType}&phase=${phase}&viewType=${viewType}&slotType=Total&circle=${circle}&division=${division}&subdivision=${subdivision}&section=${section}">${totalSlots} </a>
									        </th>
									    </tr>
									</tfoot>
									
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
