<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="table-responsive">
    <div style="text-align: right; margin-bottom: 10px;">
        <button class="btn btn-primary" onclick="showChartModal('chartModalBPP','lineChartBPP')">Show Graph</button>
    </div>

    <c:choose>
        <c:when test="${not empty finalDataList}">
            <table class="table table-bordered table-striped">
                <thead class="tbl-header">
                    <tr class="table-primary text-center">
                        <th>S.No</th>
                        <th>MSN</th>
                        <th>TS</th>
                        <th>PF</th>
                        <th>WH_IMP</th>
                        <th>VAH_IMP</th>
                        <th>MD_W_IMP</th>
                        <th>MD_W_IMP_TS</th>
                        <th>MD_VA_IMP</th>
                        <th>MD_VA_IMP_TS</th>
                        <th>PWR_ON_DUR</th>
                        <th>WH_EXP</th>
                        <th>VAH_EXP</th>
                        <th>MD_W_EXP</th>
                        <th>MD_VA_EXP</th>
                        <th>NET_W</th>
                        <th>NET_VA</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${finalDataList}" varStatus="loop">
                        <tr class="text-center">
                            <td>${loop.index + 1}</td>
                            <td>${row['MSN']}</td>
                            <td>${row['TS']}</td>
                            <td>${row['PF']}</td>
                            <td>${row['WH_IMP']}</td>
                            <td>${row['VAH_IMP']}</td>
                            <td>${row['MD_W_IMP']}</td>
                            <td>${row['MD_W_IMP_TS']}</td>
                            <td>${row['MD_VA_IMP']}</td>
                            <td>${row['MD_VA_IMP_TS']}</td>
                            <td>${row['PWR_ON_DUR']}</td>
                            <td>${row['WH_EXP']}</td>
                            <td>${row['VAH_EXP']}</td>
                            <td>${row['MD_W_EXP']}</td>
                            <td>${row['MD_VA_EXP']}</td>
                            <td>${row['NET_W']}</td>
                            <td>${row['NET_VA']}</td>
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
<div id="chartModalBPP" style="display:none; position:fixed; z-index:1200; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.5);">
    <div style="background:#fff; margin:20px auto; padding:20px; border-radius:8px; width:95%; height:90%; max-width:1800px; position:relative; display:flex; flex-direction:column;">
        <button onclick="closeChartModal('chartModalBPP')" style="position:absolute; top:10px; right:15px; font-size:24px; border:none; background:none;">&times;</button>
        <h3 style="text-align:center;">BPP_SP Graph - Timestamp Wise</h3>
        <div style="flex:1; display:flex; align-items:center; justify-content:center;">
            <canvas id="lineChartBPP" style="width:100% !important; height:100% !important; max-width:1700px; max-height:750px; background-color: #fff;"></canvas>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    function showChartModal(modalId, canvasId) {
        document.getElementById(modalId).style.display = 'block';
        renderChartBPP(canvasId);
    }

    function closeChartModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
    }

    var labels = [];
    var pfData = [];
    var whImpData = [];
    var vahImpData = [];
    var mdWImpData = [];
    var mdWImpTSLabels = [];
    var mdVaImpData = [];
    var mdVaImpTSLabels = [];
    var pwrOnDurData = [];
    var whExpData = [];
    var vahExpData = [];
    var mdWExpData = [];
    var mdVaExpData = [];
    var netWData = [];
    var netVaData = [];

    <c:forEach var="item" items="${finalDataList}">
        labels.push("${item['TS']}");
        pfData.push(parseFloat("${item['PF']}") || 0);
        whImpData.push(parseFloat("${item['WH_IMP']}") || 0);
        vahImpData.push(parseFloat("${item['VAH_IMP']}") || 0);
        mdWImpData.push(parseFloat("${item['MD_W_IMP']}") || 0);
        mdWImpTSLabels.push("${item['MD_W_IMP_TS']}");
        mdVaImpData.push(parseFloat("${item['MD_VA_IMP']}") || 0);
        mdVaImpTSLabels.push("${item['MD_VA_IMP_TS']}");
        pwrOnDurData.push(parseFloat("${item['PWR_ON_DUR']}") || 0);
        whExpData.push(parseFloat("${item['WH_EXP']}") || 0);
        vahExpData.push(parseFloat("${item['VAH_EXP']}") || 0);
        mdWExpData.push(parseFloat("${item['MD_W_EXP']}") || 0);
        mdVaExpData.push(parseFloat("${item['MD_VA_EXP']}") || 0);
        netWData.push(parseFloat("${item['NET_W']}") || 0);
        netVaData.push(parseFloat("${item['NET_VA']}") || 0);
    </c:forEach>

    // Sort by date-time ascending
    var sortedIndices = labels
        .map((label, idx) => ({
            date: new Date(label.split(' ')[0].split('-').reverse().join('-') + ' ' + label.split(' ')[1]),
            idx
        }))
        .sort((a, b) => a.date - b.date)
        .map(obj => obj.idx);

    var sortedLabels = sortedIndices.map(i => labels[i]);
    var sortedPf = sortedIndices.map(i => pfData[i]);
    var sortedWhImp = sortedIndices.map(i => whImpData[i]);
    var sortedVahImp = sortedIndices.map(i => vahImpData[i]);
    var sortedMdWImp = sortedIndices.map(i => mdWImpData[i]);
    var sortedMdWImpTSLabels = sortedIndices.map(i => mdWImpTSLabels[i]);
    var sortedMdVaImp = sortedIndices.map(i => mdVaImpData[i]);
    var sortedMdVaImpTSLabels = sortedIndices.map(i => mdVaImpTSLabels[i]);
    var sortedPwrOnDur = sortedIndices.map(i => pwrOnDurData[i]);
    var sortedWhExp = sortedIndices.map(i => whExpData[i]);
    var sortedVahExp = sortedIndices.map(i => vahExpData[i]);
    var sortedMdWExp = sortedIndices.map(i => mdWExpData[i]);
    var sortedMdVaExp = sortedIndices.map(i => mdVaExpData[i]);
    var sortedNetW = sortedIndices.map(i => netWData[i]);
    var sortedNetVa = sortedIndices.map(i => netVaData[i]);

    // Extract unique dates
    var datesSet = new Set();
    sortedLabels.forEach(function(label) {
        var datePart = label.split(' ')[0];
        datesSet.add(datePart);
    });

    // If single date, transform labels to time only
    var singleDateLabel = null;
    if (datesSet.size === 1) {
        singleDateLabel = Array.from(datesSet)[0];
        sortedLabels = sortedLabels.map(function(label) {
            return label.split(' ')[1];
        });
    }

    function renderChartBPP(canvasId) {
        var ctx = document.getElementById(canvasId).getContext('2d');
        if (window[canvasId + '_chart']) {
            window[canvasId + '_chart'].destroy();
        }

        window[canvasId + '_chart'] = new Chart(ctx, {
            type: 'line',
            data: {
                labels: sortedLabels,
                datasets: [
                    { label: 'PF', data: sortedPf, borderColor: 'rgba(255, 99, 132, 0.8)', backgroundColor: 'rgba(255, 99, 132, 0.3)', fill: false, tension: 0.1 },
                    { label: 'WH_IMP', data: sortedWhImp, borderColor: 'rgba(54, 162, 235, 0.8)', backgroundColor: 'rgba(54, 162, 235, 0.3)', fill: false, tension: 0.1 },
                    { label: 'VAH_IMP', data: sortedVahImp, borderColor: 'rgba(255, 206, 86, 0.8)', backgroundColor: 'rgba(255, 206, 86, 0.3)', fill: false, tension: 0.1 },
                    { label: 'MD_W_IMP', data: sortedMdWImp, borderColor: 'rgba(75, 192, 192, 0.8)', backgroundColor: 'rgba(75, 192, 192, 0.3)', fill: false, tension: 0.1 },
                    { label: 'MD_VA_IMP', data: sortedMdVaImp, borderColor: 'rgba(153, 102, 255, 0.8)', backgroundColor: 'rgba(153, 102, 255, 0.3)', fill: false, tension: 0.1 },
                    { label: 'PWR_ON_DUR', data: sortedPwrOnDur, borderColor: 'rgba(255, 159, 64, 0.8)', backgroundColor: 'rgba(255, 159, 64, 0.3)', fill: false, tension: 0.1 },
                    { label: 'WH_EXP', data: sortedWhExp, borderColor: 'rgba(199, 199, 199, 0.8)', backgroundColor: 'rgba(199, 199, 199, 0.3)', fill: false, tension: 0.1 },
                    { label: 'VAH_EXP', data: sortedVahExp, borderColor: 'rgba(100, 149, 237, 0.8)', backgroundColor: 'rgba(100, 149, 237, 0.3)', fill: false, tension: 0.1 },
                    { label: 'MD_W_EXP', data: sortedMdWExp, borderColor: 'rgba(255, 99, 132, 0.5)', backgroundColor: 'rgba(255, 99, 132, 0.15)', fill: false, tension: 0.1 },
                    { label: 'MD_VA_EXP', data: sortedMdVaExp, borderColor: 'rgba(54, 162, 235, 0.5)', backgroundColor: 'rgba(54, 162, 235, 0.15)', fill: false, tension: 0.1 },
                    { label: 'NET_W', data: sortedNetW, borderColor: 'rgba(255, 206, 86, 0.5)', backgroundColor: 'rgba(255, 206, 86, 0.15)', fill: false, tension: 0.1 },
                    { label: 'NET_VA', data: sortedNetVa, borderColor: 'rgba(75, 192, 192, 0.5)', backgroundColor: 'rgba(75, 192, 192, 0.15)', fill: false, tension: 0.1 }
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
                        intersect: false,
                        callbacks: {
                            label: function(context) {
                                var label = context.dataset.label || '';
                                var idx = context.dataIndex;
                                // Show MD_W_IMP_TS and MD_VA_IMP_TS value in tooltip if applicable
                                if(label === 'MD_W_IMP') return label + ': ' + context.formattedValue + ' (TS: ' + sortedMdWImpTSLabels[idx] + ')';
                                if(label === 'MD_VA_IMP') return label + ': ' + context.formattedValue + ' (TS: ' + sortedMdVaImpTSLabels[idx] + ')';
                                return label + ': ' + context.formattedValue;
                            }
                        }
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
