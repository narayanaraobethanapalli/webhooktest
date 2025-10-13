<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="table-responsive">
    <div style="text-align: right; margin-bottom: 10px;">
        <button class="btn btn-primary" onclick="showChartModal('chartModalBLPVI','lineChartBLPVI')">Show Graph</button>
    </div>

    <c:choose>
        <c:when test="${not empty finalDataList}">
            <table class="table table-bordered table-striped">
                <thead class="tbl-header">
                    <tr class="table-primary text-center">
                        <th>S.No</th>
                        <th>MSN</th>
                        <th>TS</th>
                        <th>V</th>
                        <th>I_P</th>
                        <th>I_N</th>
                        <th>PF</th>
                        <th>FREQ</th>
                        <th>W_IMP</th>
                        <th>VA_IMP</th>
                        <th>WH_IMP</th>
                        <th>VAH_IMP</th>
                        <th>MD_W_IMP</th>
                        <th>MD_VA_IMP</th>
                        <th>MD_W_EXP</th>
                        <th>MD_VA_EXP</th>
                        <th>WH_EXP</th>
                        <th>VAH_EXP</th>
                        <th>LOAD_LMT_STAT</th>
                        <th>LOAD_LMT_VAL</th>
                        <th>CUM_MD_W_IMP</th>
                        <th>CUM_MD_VA_IMP</th>
                        <th>SIG_QLTY</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${finalDataList}" varStatus="loop">
                        <tr class="text-center">
                            <td>${loop.index + 1}</td>
                            <td>${row['MSN']}</td>
                            <td>${row['TS']}</td>
                            <td>${row['V']}</td>
                            <td>${row['I_P']}</td>
                            <td>${row['I_N']}</td>
                            <td>${row['PF']}</td>
                            <td>${row['FREQ']}</td>
                            <td>${row['W_IMP']}</td>
                            <td>${row['VA_IMP']}</td>
                            <td>${row['WH_IMP']}</td>
                            <td>${row['VAH_IMP']}</td>
                            <td>${row['MD_W_IMP']}</td>
                            <td>${row['MD_VA_IMP']}</td>
                            <td>${row['MD_W_EXP']}</td>
                            <td>${row['MD_VA_EXP']}</td>
                            <td>${row['WH_EXP']}</td>
                            <td>${row['VAH_EXP']}</td>
                            <td>${row['LOAD_LMT_STAT']}</td>
                            <td>${row['LOAD_LMT_VAL']}</td>
                            <td>${row['CUM_MD_W_IMP']}</td>
                            <td>${row['CUM_MD_VA_IMP']}</td>
                            <td>${row['SIG_QLTY']}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <div class="alert alert-dark text-center">No data found</div>
        </c:otherwise>
    </c:choose>
</div>


<!-- Chart Modal -->
<div id="chartModalBLPVI" style="display:none; position:fixed; z-index:1200; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.5);">
    <div style="background:#fff; margin:20px auto; padding:20px; border-radius:8px; width:95%; height:90%; max-width:1800px; position:relative; display:flex; flex-direction:column;">
        <button onclick="closeChartModal('chartModalBLPVI')" style="position:absolute; top:10px; right:15px; font-size:24px; border:none; background:none;">&times;</button>
        <h3 style="text-align:center;">IP_SP Graph - Time Wise</h3>
        <div style="flex:1; display:flex; align-items:center; justify-content:center;">
            <canvas id="lineChartBLPVI" style="width:100% !important; height:100% !important; max-width:1700px; max-height:750px; background-color: #fff;"></canvas>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    function showChartModal(modalId, canvasId) {
        document.getElementById(modalId).style.display = 'block';
        renderChartBLPVI(canvasId);
    }

    function closeChartModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
    }

    var labels = [];
    var vData = [];
    var iPData = [];
    var iNData = [];
    var pfData = [];
    var freqData = [];
    var wImpData = [];
    var vaImpData = [];
    var whImpData = [];
    var vahImpData = [];
    var mdWImpData = [];
    var mdVaImpData = [];
    var mdWExpData = [];
    var mdVaExpData = [];
    var whExpData = [];
    var vahExpData = [];
    var loadLmtStatData = [];
    var loadLmtValData = [];
    var cumMdWImpData = [];
    var cumMdVaImpData = [];
    var sigQltyData = [];

    <c:forEach var="item" items="${finalDataList}">
        labels.push("${item['TS']}");
        vData.push(parseFloat("${item['V']}") || 0);
        iPData.push(parseFloat("${item['I_P']}") || 0);
        iNData.push(parseFloat("${item['I_N']}") || 0);
        pfData.push(parseFloat("${item['PF']}") || 0);
        freqData.push(parseFloat("${item['FREQ']}") || 0);
        wImpData.push(parseFloat("${item['W_IMP']}") || 0);
        vaImpData.push(parseFloat("${item['VA_IMP']}") || 0);
        whImpData.push(parseFloat("${item['WH_IMP']}") || 0);
        vahImpData.push(parseFloat("${item['VAH_IMP']}") || 0);
        mdWImpData.push(parseFloat("${item['MD_W_IMP']}") || 0);
        mdVaImpData.push(parseFloat("${item['MD_VA_IMP']}") || 0);
        mdWExpData.push(parseFloat("${item['MD_W_EXP']}") || 0);
        mdVaExpData.push(parseFloat("${item['MD_VA_EXP']}") || 0);
        whExpData.push(parseFloat("${item['WH_EXP']}") || 0);
        vahExpData.push(parseFloat("${item['VAH_EXP']}") || 0);
        loadLmtStatData.push("${item['LOAD_LMT_STAT']}");
        loadLmtValData.push(parseFloat("${item['LOAD_LMT_VAL']}") || 0);
        cumMdWImpData.push(parseFloat("${item['CUM_MD_W_IMP']}") || 0);
        cumMdVaImpData.push(parseFloat("${item['CUM_MD_VA_IMP']}") || 0);
        sigQltyData.push(parseFloat("${item['SIG_QLTY']}") || 0);
    </c:forEach>

    var sortedIndices = labels
        .map((label, idx) => ({
            date: new Date(label.split(' ')[0].split('-').reverse().join('-') + ' ' + label.split(' ')[1]),
            idx
        }))
        .sort((a, b) => a.date - b.date)
        .map(obj => obj.idx);

    var sortedLabels = sortedIndices.map(i => labels[i]);
    var sortedV = sortedIndices.map(i => vData[i]);
    var sortedIP = sortedIndices.map(i => iPData[i]);
    var sortedIN = sortedIndices.map(i => iNData[i]);
    var sortedPF = sortedIndices.map(i => pfData[i]);
    var sortedFreq = sortedIndices.map(i => freqData[i]);
    var sortedWImp = sortedIndices.map(i => wImpData[i]);
    var sortedVaImp = sortedIndices.map(i => vaImpData[i]);
    var sortedWhImp = sortedIndices.map(i => whImpData[i]);
    var sortedVahImp = sortedIndices.map(i => vahImpData[i]);
    var sortedMdWImp = sortedIndices.map(i => mdWImpData[i]);
    var sortedMdVaImp = sortedIndices.map(i => mdVaImpData[i]);
    var sortedMdWExp = sortedIndices.map(i => mdWExpData[i]);
    var sortedMdVaExp = sortedIndices.map(i => mdVaExpData[i]);
    var sortedWhExp = sortedIndices.map(i => whExpData[i]);
    var sortedVahExp = sortedIndices.map(i => vahExpData[i]);
    var sortedLoadLmtStat = sortedIndices.map(i => loadLmtStatData[i]);
    var sortedLoadLmtVal = sortedIndices.map(i => loadLmtValData[i]);
    var sortedCumMdWImp = sortedIndices.map(i => cumMdWImpData[i]);
    var sortedCumMdVaImp = sortedIndices.map(i => cumMdVaImpData[i]);
    var sortedSigQlty = sortedIndices.map(i => sigQltyData[i]);

    var datesSet = new Set();
    sortedLabels.forEach(function(label) {
        var datePart = label.split(' ')[0];
        datesSet.add(datePart);
    });

    var singleDateLabel = null;
    if (datesSet.size === 1) {
        singleDateLabel = Array.from(datesSet)[0];
        sortedLabels = sortedLabels.map(function(label) {
            return label.split(' ')[1];  // show only time part
        });
    }

    function renderChartBLPVI(canvasId) {
        var ctx = document.getElementById(canvasId).getContext('2d');
        if(window[canvasId + '_chart']) {
            window[canvasId + '_chart'].destroy();
        }

        window[canvasId + '_chart'] = new Chart(ctx, {
            type: 'line',
            data: {
                labels: sortedLabels,
                datasets: [
                    { label: 'V', data: sortedV, borderColor: 'rgba(255, 99, 132, 0.8)', backgroundColor: 'rgba(255, 99, 132,0.3)', fill: false, tension: 0.1 },
                    { label: 'I_P', data: sortedIP, borderColor: 'rgba(54, 162, 235, 0.8)', backgroundColor: 'rgba(54, 162, 235,0.3)', fill: false, tension: 0.1 },
                    { label: 'I_N', data: sortedIN, borderColor: 'rgba(255, 206, 86, 0.8)', backgroundColor: 'rgba(255, 206, 86,0.3)', fill: false, tension: 0.1 },
                    { label: 'PF', data: sortedPF, borderColor: 'rgba(75, 192, 192, 0.8)', backgroundColor: 'rgba(75, 192, 192,0.3)', fill: false, tension: 0.1 },
                    { label: 'FREQ', data: sortedFreq, borderColor: 'rgba(153, 102, 255, 0.8)', backgroundColor: 'rgba(153, 102, 255,0.3)', fill: false, tension: 0.1 },
                    { label: 'W_IMP', data: sortedWImp, borderColor: 'rgba(255, 159, 64, 0.8)', backgroundColor: 'rgba(255, 159, 64,0.3)', fill: false, tension: 0.1 },
                    { label: 'VA_IMP', data: sortedVaImp, borderColor: 'rgba(199, 199, 199, 0.8)', backgroundColor: 'rgba(199, 199, 199,0.3)', fill: false, tension: 0.1 },
                    { label: 'WH_IMP', data: sortedWhImp, borderColor: 'rgba(100, 149, 237, 0.8)', backgroundColor: 'rgba(100, 149, 237,0.3)', fill: false, tension: 0.1 },
                    { label: 'VAH_IMP', data: sortedVahImp, borderColor: 'rgba(255, 99, 132, 0.5)', backgroundColor: 'rgba(255, 99, 132, 0.15)', fill: false, tension: 0.1 },
                    { label: 'MD_W_IMP', data: sortedMdWImp, borderColor: 'rgba(54, 162, 235, 0.5)', backgroundColor: 'rgba(54, 162, 235, 0.15)', fill: false, tension: 0.1 },
                    { label: 'MD_VA_IMP', data: sortedMdVaImp, borderColor: 'rgba(255, 206, 86, 0.5)', backgroundColor: 'rgba(255, 206, 86, 0.15)', fill: false, tension: 0.1 },
                    { label: 'MD_W_EXP', data: sortedMdWExp, borderColor: 'rgba(75, 192, 192, 0.5)', backgroundColor: 'rgba(75, 192, 192, 0.15)', fill: false, tension: 0.1 },
                    { label: 'MD_VA_EXP', data: sortedMdVaExp, borderColor: 'rgba(153, 102, 255, 0.5)', backgroundColor: 'rgba(153, 102, 255, 0.15)', fill: false, tension: 0.1 },
                    { label: 'WH_EXP', data: sortedWhExp, borderColor: 'rgba(255, 159, 64, 0.5)', backgroundColor: 'rgba(255, 159, 64, 0.15)', fill: false, tension: 0.1 },
                    { label: 'VAH_EXP', data: sortedVahExp, borderColor: 'rgba(199, 199, 199, 0.5)', backgroundColor: 'rgba(199, 199, 199, 0.15)', fill: false, tension: 0.1 },
                    { label: 'LOAD_LMT_VAL', data: sortedLoadLmtVal, borderColor: 'rgba(106, 90, 205, 0.5)', backgroundColor: 'rgba(106, 90, 205, 0.15)', fill: false, tension: 0.1 },
                    { label: 'CUM_MD_W_IMP', data: sortedCumMdWImp, borderColor: 'rgba(255, 140, 0, 0.5)', backgroundColor: 'rgba(255, 140, 0, 0.15)', fill: false, tension: 0.1 },
                    { label: 'CUM_MD_VA_IMP', data: sortedCumMdVaImp, borderColor: 'rgba(0, 128, 128, 0.5)', backgroundColor: 'rgba(0, 128, 128, 0.15)', fill: false, tension: 0.1 },
                    { label: 'SIG_QLTY', data: sortedSigQlty, borderColor: 'rgba(128, 0, 128, 0.5)', backgroundColor: 'rgba(128, 0, 128, 0.15)', fill: false, tension: 0.1 }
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
                    tooltip: {
                        mode: 'index',
                        intersect: false
                    }
                },
                scales: {
                    x: {
                        title: {
                            display: true,
                            text: datesSet.size === 1 ? 'Time (HH:mm:ss)' : 'Timestamp (dd-MM-yyyy HH:mm:ss)'
                        },
                        ticks: {
                            maxRotation: 90,
                            minRotation: 45,
                            autoSkip: true,
                            maxTicksLimit: 20
                        }
                    },
                    y: {
                        title: {
                            display: true,
                            text: 'Values'
                        },
                        beginAtZero: false
                    }
                }
            }
        });
    }
</script>
