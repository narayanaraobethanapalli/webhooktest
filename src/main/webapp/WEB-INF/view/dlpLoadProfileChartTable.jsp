<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-zoom"></script>
<script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2.2.0/dist/chartjs-plugin-datalabels.min.js"></script>


<div class="table-responsive">
    <div style="text-align: right; margin-bottom: 10px;">
        <button class="btn btn-primary" onclick="showChartModal('chartModalDLP','lineChartDLP')">Show Graph</button>
    </div>
    <c:choose>
        <c:when test="${not empty finalDataList}">
            <table class="table table-bordered table-striped">
                <thead class="tbl-header">
                    <tr class="table-primary text-center">
                        <th>S.No</th>
                        <th>MSN</th>
                        <th>TIME STAMP</th>
                        <th>KWH IMP</th>
                        <th>KVAH IMP</th>
                        <th>KWH EXP</th>
                        <th>KVAH EXP</th>
                        <th>KVARH Q1</th>
                        <th>KVARH Q2</th>
                        <th>KVARH Q3</th>
                        <th>KVARH Q4</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${finalDataList}" varStatus="loop">
                        <tr class="text-center">
                            <td>${loop.index + 1}</td>
                            <td>${row['MSN']}</td>
                            <td>${row['TS']}</td>
                            <td>${row['KWH_IMP']}</td>
                            <td>${row['KVAH_IMP']}</td>
                            <td>${row['WH_EXP']}</td>
                            <td>${row['VAH_EXP']}</td>
                            <td>${row['VARH_Q1']}</td>
                            <td>${row['VARH_Q2']}</td>
                            <td>${row['VARH_Q3']}</td>
                            <td>${row['VARH_Q4']}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <div class="alert alert-dark text-center">No Data Found.</div>
        </c:otherwise>
    </c:choose>
</div>


<div id="chartModalDLP" style="display:none; position:fixed; z-index:1200; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.5);">
    <div style="background:#fff; margin:20px auto; padding:20px; border-radius:8px; width:95%; height:90%; max-width:1800px; position:relative; display:flex; flex-direction:column;">
        <button onclick="closeChartModal('chartModalDLP')" style="position:absolute; top:10px; right:15px; font-size:24px; border:none; background:none;">&times;</button>
        <h3 style="text-align:center;">DLP Load Profile Graph</h3>
        <div style="display:flex; justify-content:flex-end; align-items:center; gap:10px; margin-bottom:15px;">
            <button class="btn btn-outline-primary" id="prevPageDLP" onclick="changePageDLP(-1)">&#8592;</button>
            <select id="pageSelectDLP" onchange="jumpToPageDLP()" style="padding:6px 10px; border-radius:4px; border:1px solid #ccc;"></select>
            <button class="btn btn-outline-primary" id="nextPageDLP" onclick="changePageDLP(1)">&#8594;</button>
        </div>
        <div style="flex:1; display:flex; align-items:center; justify-content:center;">
            <div style="width:100%; height:100%; max-width:1700px; max-height:700px;">
                <canvas id="lineChartDLP" style="width:100%; height:100%;"></canvas>
            </div>
        </div>
    </div>
</div>


<script>
    function showChartModal(modalId, canvasId) {
        document.getElementById(modalId).style.display = 'block';
        currentPageDLP = 0;
        setTimeout(function(){
            resizeModalCanvas();
            renderChart(canvasId, dataMapDLP, false);
            populatePageSelect();
        }, 50);
    }


    function closeChartModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
    }


    window.addEventListener('resize', resizeModalCanvas);
    function resizeModalCanvas() {
        var canvas = document.getElementById('lineChartDLP');
        var parent = canvas.parentElement;
        canvas.width = parent.offsetWidth;
        canvas.height = parent.offsetHeight;
    }


    var dataMapDLP = {};
    <c:forEach var="item" items="${finalDataList}">
        (function(){
            var ts = "${item['TS']}";
            var date = ts.split(' ')[0];
            var kwhImp = parseFloat("${item['KWH_IMP']}") || 0;
            var kvahImp = parseFloat("${item['KVAH_IMP']}") || 0;
            var whExp = parseFloat("${item['WH_EXP']}") || 0;
            var vahExp = parseFloat("${item['VAH_EXP']}") || 0;
            var varhQ1 = parseFloat("${item['VARH_Q1']}") || 0;
            var varhQ2 = parseFloat("${item['VARH_Q2']}") || 0;
            var varhQ3 = parseFloat("${item['VARH_Q3']}") || 0;
            var varhQ4 = parseFloat("${item['VARH_Q4']}") || 0;
            if(!dataMapDLP[date]){
                dataMapDLP[date] = {
                    kwhImpSum:0, kvahImpSum:0, whExpSum:0, vahExpSum:0,
                    varhQ1Sum:0, varhQ2Sum:0, varhQ3Sum:0, varhQ4Sum:0, count:0
                };
            }
            dataMapDLP[date].kwhImpSum += kwhImp;
            dataMapDLP[date].kvahImpSum += kvahImp;
            dataMapDLP[date].whExpSum += whExp;
            dataMapDLP[date].vahExpSum += vahExp;
            dataMapDLP[date].varhQ1Sum += varhQ1;
            dataMapDLP[date].varhQ2Sum += varhQ2;
            dataMapDLP[date].varhQ3Sum += varhQ3;
            dataMapDLP[date].varhQ4Sum += varhQ4;
            dataMapDLP[date].count += 1;
        })();
    </c:forEach>


    var pagedLabelsDLP = [];
    var pagedDataKWH = [];
    var pagedDataKVAH = [];
    var pagedDataWH_EXP = [];
    var pagedDataVAH_EXP = [];
    var pagedDataVARH_Q1 = [];
    var pagedDataVARH_Q2 = [];
    var pagedDataVARH_Q3 = [];
    var pagedDataVARH_Q4 = [];
    var currentPageDLP = 0;
    var pageSizeDLP = 50;


    function updatePageDataDLP(labels, dataKWH, dataKVAH, dataWH_EXP, dataVAH_EXP, dataVARH_Q1, dataVARH_Q2, dataVARH_Q3, dataVARH_Q4) {
        var start = currentPageDLP * pageSizeDLP;
        var end = start + pageSizeDLP;
        pagedLabelsDLP = labels.slice(start, end);
        pagedDataKWH = dataKWH.slice(start, end);
        pagedDataKVAH = dataKVAH.slice(start, end);
        pagedDataWH_EXP = dataWH_EXP.slice(start, end);
        pagedDataVAH_EXP = dataVAH_EXP.slice(start, end);
        pagedDataVARH_Q1 = dataVARH_Q1.slice(start, end);
        pagedDataVARH_Q2 = dataVARH_Q2.slice(start, end);
        pagedDataVARH_Q3 = dataVARH_Q3.slice(start, end);
        pagedDataVARH_Q4 = dataVARH_Q4.slice(start, end);
        document.getElementById("prevPageDLP").disabled = (currentPageDLP === 0);
        document.getElementById("nextPageDLP").disabled = (end >= labels.length);
        var select = document.getElementById("pageSelectDLP");
        if(select){
            select.value = currentPageDLP;
        }
    }


    function changePageDLP(dir) {
        var totalLabels = Object.keys(dataMapDLP).length;
        var maxPage = Math.ceil(totalLabels / pageSizeDLP) - 1;
        currentPageDLP = Math.min(Math.max(currentPageDLP + dir, 0), maxPage);
        renderChart("lineChartDLP", dataMapDLP, true);
    }


    function jumpToPageDLP() {
        var select = document.getElementById("pageSelectDLP");
        if(!select) return;
        var selectedPage = parseInt(select.value);
        currentPageDLP = selectedPage;
        renderChart("lineChartDLP", dataMapDLP, true);
    }


    function populatePageSelect() {
        var select = document.getElementById("pageSelectDLP");
        if(!select) return;
        select.innerHTML = '';
        var totalLabels = Object.keys(dataMapDLP).length;
        var totalPages = Math.ceil(totalLabels / pageSizeDLP);
        for(var i=0; i < totalPages; i++){
            var option = document.createElement('option');
            option.value = i;
            option.text = 'Page ' + (i+1);
            select.appendChild(option);
        }
        select.value = currentPageDLP;
    }


    function renderChart(canvasId, dataMap, fromPageNav) {
        var labels = [], dataKWH = [], dataKVAH = [], dataWH_EXP = [], dataVAH_EXP = [], dataVARH_Q1 = [], dataVARH_Q2 = [], dataVARH_Q3 = [], dataVARH_Q4 = [];
        for (var date in dataMap) {
            labels.push(date);
            var count = dataMap[date].count || 1;
            dataKWH.push(dataMap[date].kwhImpSum / count);
            dataKVAH.push(dataMap[date].kvahImpSum / count);
            dataWH_EXP.push(dataMap[date].whExpSum / count);
            dataVAH_EXP.push(dataMap[date].vahExpSum / count);
            dataVARH_Q1.push(dataMap[date].varhQ1Sum / count);
            dataVARH_Q2.push(dataMap[date].varhQ2Sum / count);
            dataVARH_Q3.push(dataMap[date].varhQ3Sum / count);
            dataVARH_Q4.push(dataMap[date].varhQ4Sum / count);
        }


        updatePageDataDLP(labels, dataKWH, dataKVAH, dataWH_EXP, dataVAH_EXP, dataVARH_Q1, dataVARH_Q2, dataVARH_Q3, dataVARH_Q4);


        var ctx = document.getElementById(canvasId).getContext('2d');
        if (window[canvasId + '_chart']) window[canvasId + '_chart'].destroy();


        var chartType = pagedLabelsDLP.length === 1 ? 'bar' : 'line';


        const isSingleDateBar = (chartType === 'bar' && pagedLabelsDLP.length === 1);


        window[canvasId + '_chart'] = new Chart(ctx, {
            type: chartType,
            data: {
                labels: pagedLabelsDLP,
                datasets: [
                    {
                        label: 'KWH IMP',
                        data: pagedDataKWH,
                        borderColor: 'rgba(255,0,0,0.8)',
                        backgroundColor: isSingleDateBar ? 'rgba(255,0,0,0.8)' : 'rgba(255,0,0,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    },
                    {
                        label: 'KVAH IMP',
                        data: pagedDataKVAH,
                        borderColor: '#0266B4',
                        backgroundColor: isSingleDateBar ? '#0266B4' : 'rgba(2,102,180,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    },
                    {
                        label: 'WH EXP',
                        data: pagedDataWH_EXP,
                        borderColor: 'rgba(0,128,0,0.8)',
                        backgroundColor: isSingleDateBar ? 'rgba(0,128,0,0.8)' : 'rgba(0,128,0,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    },
                    {
                        label: 'VAH EXP',
                        data: pagedDataVAH_EXP,
                        borderColor: 'rgba(255,165,0,0.8)',
                        backgroundColor: isSingleDateBar ? 'rgba(255,165,0,0.8)' : 'rgba(255,165,0,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    },
                    {
                        label: 'VARH Q1',
                        data: pagedDataVARH_Q1,
                        borderColor: 'rgba(128,0,128,0.8)',
                        backgroundColor: isSingleDateBar ? 'rgba(128,0,128,0.8)' : 'rgba(128,0,128,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    },
                    {
                        label: 'VARH Q2',
                        data: pagedDataVARH_Q2,
                        borderColor: 'rgba(255,20,147,0.8)',
                        backgroundColor: isSingleDateBar ? 'rgba(255,20,147,0.8)' : 'rgba(255,20,147,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    },
                    {
                        label: 'VARH Q3',
                        data: pagedDataVARH_Q3,
                        borderColor: 'rgba(0,206,209,0.8)',
                        backgroundColor: isSingleDateBar ? 'rgba(0,206,209,0.8)' : 'rgba(0,206,209,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    },
                    {
                        label: 'VARH Q4',
                        data: pagedDataVARH_Q4,
                        borderColor: 'rgba(255,105,180,0.8)',
                        backgroundColor: isSingleDateBar ? 'rgba(255,105,180,0.8)' : 'rgba(255,105,180,0.3)',
                        fill: chartType === 'line' ? false : true,
                        tension: 0.2,
                        pointRadius: 3,
                        barPercentage: isSingleDateBar ? 0.3 : 0.9,
                        categoryPercentage: isSingleDateBar ? 0.3 : 0.8
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { position: 'top' },
                    tooltip: { enabled: true },
                    datalabels: { display: false },
                    zoom: {
                        zoom: { wheel: { enabled: true }, pinch: { enabled: true }, mode: 'x' },
                        pan: { enabled: true, mode: 'x' }
                    }
                },
                scales: {
                    x: {
                        title: { display: true, text: 'Date' },
                        ticks: { autoSkip: false },
                        grid: { drawBorder: false, drawOnChartArea: false }
                    },
                    y: {
                        title: { display: true, text: 'Value' },
                        beginAtZero: true,
                        grid: { drawBorder: false }
                    }
                }
            },
            plugins: [ChartDataLabels]
        });
    }
</script>
