<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="table-responsive">
    <div style="text-align: right; margin-bottom: 10px;">
        <button class="btn btn-primary" onclick="showChartModal('chartModalBLPTP','lineChartBLPTP')">
            Show Graph
        </button>
    </div>

    <c:choose>
        <c:when test="${not empty finalDataList}">
            <table class="table table-bordered table-striped">
                <thead class="tbl-header">
                    <tr class="table-primary text-center">
                        <th>S.No</th>
                        <th>MSN</th>
                        <th>TS</th>
                        <th>V_R</th>
                        <th>V_Y</th>
                        <th>V_B</th>
                        <th>I_R</th>
                        <th>I_Y</th>
                        <th>I_B</th>
                        <th>WH_IMP</th>
                        <th>VAH_IMP</th>
                        <th>WH_EXP</th>
                        <th>VAH_EXP</th>
                        <th>VARH_Q1</th>
                        <th>VARH_Q2</th>
                        <th>VARH_Q3</th>
                        <th>VARH_Q4</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${finalDataList}" varStatus="loop">
                        <tr class="text-center">
                            <td>${loop.index + 1}</td>
                            <td>${row['MSN']}</td>
                            <td>${row['TS']}</td>
                            <td>${row['V_R']}</td>
                            <td>${row['V_Y']}</td>
                            <td>${row['V_B']}</td>
                            <td>${row['I_R']}</td>
                            <td>${row['I_Y']}</td>
                            <td>${row['I_B']}</td>
                            <td>${row['WH_IMP']}</td>
                            <td>${row['VAH_IMP']}</td>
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
            <div class="alert alert-dark text-center" role="alert">No data found.</div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Modal -->
<div id="chartModalBLPTP" style="display:none; position:fixed; z-index:1200; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.5);">
    <div style="background:#fff; margin:20px auto; padding:20px; border-radius:8px; width:95%; height:90%; max-width:1800px; position:relative; display:flex; flex-direction:column;">
        <button onclick="closeChartModal('chartModalBLPTP')" style="position:absolute; top:10px; right:15px; font-size:24px; border:none; background:none;">&times;</button>
        <h3 style="text-align:center;">BLP_TP Graph - Timestamp Wise</h3>
        <div style="flex:1; display:flex; align-items:center; justify-content:center;">
            <canvas id="lineChartBLPTP" style="width:100% !important; height:100% !important; max-width:1700px; max-height:750px; background-color: #fff;"></canvas>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    function showChartModal(modalId, canvasId) {
        document.getElementById(modalId).style.display = 'block';
        renderChartBLPTP(canvasId);
    }

    function closeChartModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
    }

    var labels = [];
    var vRData = [];
    var vYData = [];
    var vBData = [];
    var iRData = [];
    var iYData = [];
    var iBData = [];
    var whImpData = [];
    var vahImpData = [];
    var whExpData = [];
    var vahExpData = [];
    var varhQ1Data = [];
    var varhQ2Data = [];
    var varhQ3Data = [];
    var varhQ4Data = [];

    <c:forEach var="item" items="${finalDataList}">
        labels.push("${item['TS']}");
        vRData.push(parseFloat("${item['V_R']}") || 0);
        vYData.push(parseFloat("${item['V_Y']}") || 0);
        vBData.push(parseFloat("${item['V_B']}") || 0);
        iRData.push(parseFloat("${item['I_R']}") || 0);
        iYData.push(parseFloat("${item['I_Y']}") || 0);
        iBData.push(parseFloat("${item['I_B']}") || 0);
        whImpData.push(parseFloat("${item['WH_IMP']}") || 0);
        vahImpData.push(parseFloat("${item['VAH_IMP']}") || 0);
        whExpData.push(parseFloat("${item['WH_EXP']}") || 0);
        vahExpData.push(parseFloat("${item['VAH_EXP']}") || 0);
        varhQ1Data.push(parseFloat("${item['VARH_Q1']}") || 0);
        varhQ2Data.push(parseFloat("${item['VARH_Q2']}") || 0);
        varhQ3Data.push(parseFloat("${item['VARH_Q3']}") || 0);
        varhQ4Data.push(parseFloat("${item['VARH_Q4']}") || 0);
    </c:forEach>

    var sortedIndices = labels
        .map((label, idx) => ({
            date: new Date(label.split(' ')[0].split('-').reverse().join('-') + ' ' + label.split(' ')[1]),
            idx
        }))
        .sort((a, b) => a.date - b.date)
        .map(obj => obj.idx);

    var sortedLabels = sortedIndices.map(i => labels[i]);
    var sortedVR = sortedIndices.map(i => vRData[i]);
    var sortedVY = sortedIndices.map(i => vYData[i]);
    var sortedVB = sortedIndices.map(i => vBData[i]);
    var sortedIR = sortedIndices.map(i => iRData[i]);
    var sortedIY = sortedIndices.map(i => iYData[i]);
    var sortedIB = sortedIndices.map(i => iBData[i]);
    var sortedWHIMP = sortedIndices.map(i => whImpData[i]);
    var sortedVAHIMP = sortedIndices.map(i => vahImpData[i]);
    var sortedWHEXP = sortedIndices.map(i => whExpData[i]);
    var sortedVAHEXP = sortedIndices.map(i => vahExpData[i]);
    var sortedVARHQ1 = sortedIndices.map(i => varhQ1Data[i]);
    var sortedVARHQ2 = sortedIndices.map(i => varhQ2Data[i]);
    var sortedVARHQ3 = sortedIndices.map(i => varhQ3Data[i]);
    var sortedVARHQ4 = sortedIndices.map(i => varhQ4Data[i]);

    var datesSet = new Set();
    sortedLabels.forEach(function(label) {
        var datePart = label.split(' ')[0];
        datesSet.add(datePart);
    });

    var singleDateLabel = null;
    if (datesSet.size === 1) {
        singleDateLabel = Array.from(datesSet)[0];
        sortedLabels = sortedLabels.map(function(label) {
            return label.split(' ')[1];
        });
    }

    function renderChartBLPTP(canvasId) {
        var ctx = document.getElementById(canvasId).getContext('2d');
        if (window[canvasId + '_chart']) {
            window[canvasId + '_chart'].destroy();
        }

        window[canvasId + '_chart'] = new Chart(ctx, {
            type: 'line',
            data: {
                labels: sortedLabels,
                datasets: [
                    { label: 'V_R', data: sortedVR, borderColor: 'rgba(255, 99, 132, 0.8)', backgroundColor: 'rgba(255, 99, 132, 0.3)', fill: false, tension: 0.1 },
                    { label: 'V_Y', data: sortedVY, borderColor: 'rgba(54, 162, 235, 0.8)', backgroundColor: 'rgba(54, 162, 235, 0.3)', fill: false, tension: 0.1 },
                    { label: 'V_B', data: sortedVB, borderColor: 'rgba(255, 206, 86, 0.8)', backgroundColor: 'rgba(255, 206, 86, 0.3)', fill: false, tension: 0.1 },
                    { label: 'I_R', data: sortedIR, borderColor: 'rgba(75, 192, 192, 0.8)', backgroundColor: 'rgba(75, 192, 192, 0.3)', fill: false, tension: 0.1 },
                    { label: 'I_Y', data: sortedIY, borderColor: 'rgba(153, 102, 255, 0.8)', backgroundColor: 'rgba(153, 102, 255, 0.3)', fill: false, tension: 0.1 },
                    { label: 'I_B', data: sortedIB, borderColor: 'rgba(255, 159, 64, 0.8)', backgroundColor: 'rgba(255, 159, 64, 0.3)', fill: false, tension: 0.1 },
                    { label: 'WH_IMP', data: sortedWHIMP, borderColor: 'rgba(199, 199, 199, 0.8)', backgroundColor: 'rgba(199, 199, 199, 0.3)', fill: false, tension: 0.1 },
                    { label: 'VAH_IMP', data: sortedVAHIMP, borderColor: 'rgba(100, 149, 237, 0.8)', backgroundColor: 'rgba(100, 149, 237, 0.3)', fill: false, tension: 0.1 },
                    { label: 'WH_EXP', data: sortedWHEXP, borderColor: 'rgba(255, 99, 132, 0.5)', backgroundColor: 'rgba(255, 99, 132, 0.15)', fill: false, tension: 0.1 },
                    { label: 'VAH_EXP', data: sortedVAHEXP, borderColor: 'rgba(54, 162, 235, 0.5)', backgroundColor: 'rgba(54, 162, 235, 0.15)', fill: false, tension: 0.1 },
                    { label: 'VARH_Q1', data: sortedVARHQ1, borderColor: 'rgba(255, 206, 86, 0.5)', backgroundColor: 'rgba(255, 206, 86, 0.15)', fill: false, tension: 0.1 },
                    { label: 'VARH_Q2', data: sortedVARHQ2, borderColor: 'rgba(75, 192, 192, 0.5)', backgroundColor: 'rgba(75, 192, 192, 0.15)', fill: false, tension: 0.1 },
                    { label: 'VARH_Q3', data: sortedVARHQ3, borderColor: 'rgba(153, 102, 255, 0.5)', backgroundColor: 'rgba(153, 102, 255, 0.15)', fill: false, tension: 0.1 },
                    { label: 'VARH_Q4', data: sortedVARHQ4, borderColor: 'rgba(255, 159, 64, 0.5)', backgroundColor: 'rgba(255, 159, 64, 0.15)', fill: false, tension: 0.1 }
                ]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'top' },
                    title: {
                        display: singleDateLabel !== null,
                        text: singleDateLabel !== null ? 'Date: ' + singleDateLabel : ''
                    },
                    tooltip: { mode: 'index', intersect: false }
                },
                scales: {
                    x: {
                        title: { display: true, text: datesSet.size === 1 ? 'Time (HH:mm:ss)' : 'Timestamp (dd-MM-yyyy HH:mm:ss)' },
                        ticks: { maxRotation: 90, minRotation: 45, autoSkip: true, maxTicksLimit: 20 }
                    },
                    y: {
                        title: { display: true, text: 'Values' },
                        beginAtZero: false
                    }
                }
            }
        });
    }
</script>
