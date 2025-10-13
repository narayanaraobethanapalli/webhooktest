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
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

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
            TableToExcel.convert(table[0], {
                name: `Day Wise Service Connection Analysis ${voltageType} Voltage ${phase} Phase SCs.xlsx`,
                sheet: { name: 'Day Wise Service Connection Analysis' }
            });
        });
    });
</script>
</head>
<body>
	<div class="position-relative bg-white d-flex p-0">
		<div class="sidebar pe-4 pb-3"><jsp:include page="../sideMenu.jsp" /></div>
		<div class="content w-100">
			<jsp:include page="../header.jsp" />
			<div class="content-main" style="min-height: 100%;">
				<div class="card">
					<div class="card-body">
						<h4 class="pageHeading">
						Day Wise Service Connection Analysis ${voltageType}  Voltage (${phase} Phase SCs) Slots Details
						</h4>
						
						<div id="loaderDiv" style="display: none;" align="center">
							<img src="assets/new/img/lg.dual-ring-loader.gif"
								style="width: 150px;">
						</div>
						<div id="result-container" class="mt-4">
						
						<div class="d-flex justify-content-between mb-2">         
        
						<c:url var="backUrl" value="getServiceConnectionAnalysisSlotsListDayWise">
							<c:param name="month" value="${month}" />
							<c:param name="scNo" value="${scNo}" />
							<c:param name="voltageType" value="${voltageType}" />
							<c:param name="viewType" value="${viewType}" />
							<c:param name="phase" value="${phase}" />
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

						<div>
							<button type="button" class="btn btn-info" onclick="showChartModal()" style="padding:8px 18px; font-size:16px;">Graph</button>
						</div>
       
    					</div>

							<div class="table-responsive">
								<table class="table table-bordered table-striped" id="exportTable">
									<thead class="tbl-header">
										<tr class="table-primary text-center">
											<th>S.No</th>																					
											<th>Time Slots</th>
											<th>Voltage - R Ph</th>
											<th>Voltage - Y Ph</th>
											<th>Voltage - B Ph</th>
											<th>Current - R Ph</th>
											<th>Current - Y Ph</th>
											<th>Current - B Ph</th>
										</tr>
									</thead>
									<tbody>
										<c:choose>
											<c:when test="${not empty listData}">
												<c:forEach var="row" items="${listData}" varStatus="status">
													<tr class="text-center">
														<td>${status.index + 1}</td>			
														<td>${row['TS']}</td>
														<td>${row['V_R']}</td>
														<td>${row['V_Y']}</td>
														<td>${row['V_B']}</td>
														<td>${row['I_R']}</td>
														<td>${row['I_Y']}</td>
														<td>${row['I_B']}</td>
													</tr>
												</c:forEach>
											</c:when>
											<c:otherwise>
												<tr>
													<td colspan="8" class="text-center">No data found</td>
												</tr>
											</c:otherwise>
										</c:choose>
									</tbody>
								</table>

								<!-- Modal for Chart -->
								<div id="chartModal" style="display:none; position:fixed; z-index:1900; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.4);">
								    <div style="background:#fff; margin:20px auto; padding:20px; border-radius:8px; width:98vw; height:90vh; max-width:1800px; max-height:900px; position:relative; display:flex; flex-direction:column;">
								        <button onclick="closeChartModal()" style="position:absolute; top:10px; right:15px; font-size:24px;">&times;</button>
								        <h3 id="chartTitle" style="text-align:center;">Voltage and Current Graph</h3>
								        <div style="flex:1; display:flex; align-items:center; justify-content:center;">
								            <canvas id="lineChart" style="width:100% !important; height:100% !important; max-width:1700px; max-height:750px;background-color: beige;"></canvas>
								        </div>
								    </div>
								</div>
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

<script>
    function showChartModal() {
        document.getElementById('chartModal').style.display = 'block';
        renderChart();
    }
    function closeChartModal() {
        document.getElementById('chartModal').style.display = 'none';
    }

    // Collect raw data
    var rawData = [];
    <c:forEach var="item" items="${listData}">
        rawData.push({
            ts: "${item.TS}",
            date: "${item.TS}".split(' ')[0],
            time: "${item.TS}".split(' ')[1],
            ir: parseFloat("${item.I_R}"),
            iy: parseFloat("${item.I_Y}"),
            ib: parseFloat("${item.I_B}"),
            vr: parseFloat("${item.V_R}"),
            vy: parseFloat("${item.V_Y}"),
            vb: parseFloat("${item.V_B}")
        });
    </c:forEach>

    // Find unique dates
    var uniqueDates = [...new Set(rawData.map(d => d.date))];

    var labels = [];
    var dataIR = [], dataIY = [], dataIB = [], dataVR = [], dataVY = [], dataVB = [];
    var chartTitle = "Voltage and Current Graph";

    if (uniqueDates.length === 1) {
        // Single date → use time slots
        var singleDate = uniqueDates[0];
        chartTitle = "Voltage and Current Graph - " + singleDate;
        rawData.forEach(d => {
            labels.push(d.time);
            dataIR.push(d.ir);
            dataIY.push(d.iy);
            dataIB.push(d.ib);
            dataVR.push(d.vr);
            dataVY.push(d.vy);
            dataVB.push(d.vb);
        });
    } else {
        // Multiple dates → aggregate by date
        var dataMap = {};
        rawData.forEach(d => {
            if (!dataMap[d.date]) {
                dataMap[d.date] = { ir:0, iy:0, ib:0, vr:0, vy:0, vb:0, count:0 };
            }
            dataMap[d.date].ir += isNaN(d.ir)?0:d.ir;
            dataMap[d.date].iy += isNaN(d.iy)?0:d.iy;
            dataMap[d.date].ib += isNaN(d.ib)?0:d.ib;
            dataMap[d.date].vr += isNaN(d.vr)?0:d.vr;
            dataMap[d.date].vy += isNaN(d.vy)?0:d.vy;
            dataMap[d.date].vb += isNaN(d.vb)?0:d.vb;
            dataMap[d.date].count++;
        });

        for (var date in dataMap) {
            labels.push(date);
            dataIR.push(dataMap[date].ir / dataMap[date].count);
            dataIY.push(dataMap[date].iy / dataMap[date].count);
            dataIB.push(dataMap[date].ib / dataMap[date].count);
            dataVR.push(dataMap[date].vr / dataMap[date].count);
            dataVY.push(dataMap[date].vy / dataMap[date].count);
            dataVB.push(dataMap[date].vb / dataMap[date].count);
        }
    }

    var chartInstance = null;
    function renderChart() {
        var ctx = document.getElementById('lineChart').getContext('2d');
        if(chartInstance) { chartInstance.destroy(); }

        document.getElementById("chartTitle").innerText = chartTitle;

        chartInstance = new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [
                    { label: 'Current - R Ph', data: dataIR, borderColor: 'red', fill: false, tension: 0.1 },
                    { label: 'Current - Y Ph', data: dataIY, borderColor: 'orange', fill: false, tension: 0.1 },
                    { label: 'Current - B Ph', data: dataIB, borderColor: 'blue', fill: false, tension: 0.1 },
                    { label: 'Voltage - R Ph', data: dataVR, borderColor: 'darkred', borderDash:[5,5], fill: false, tension: 0.1 },
                    { label: 'Voltage - Y Ph', data: dataVY, borderColor: 'darkorange', borderDash:[5,5], fill: false, tension: 0.1 },
                    { label: 'Voltage - B Ph', data: dataVB, borderColor: 'darkblue', borderDash:[5,5], fill: false, tension: 0.1 }
                ]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { display: true, position: 'top' }
                },
                scales: {
                    x: { title: { display: true, text: uniqueDates.length === 1 ? "Time Slots ("+uniqueDates[0]+")" : "Date" } },
                    y: { title: { display: true, text: 'Value' } }
                }
            }
        });
    }
</script>

</html>
