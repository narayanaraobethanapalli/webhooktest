<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="table-responsive">
    <div style="text-align: right; margin-bottom: 10px;">
        <button class="btn btn-primary" onclick="showChartModal('chartModalAllCols','lineChartAllCols')">Show Graph</button>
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
                        <th>PF</th>
                        <th>PF_R</th>
                        <th>PF_Y</th>
                        <th>PF_B</th>
                        <th>FREQ</th>
                        <th>W_IMP</th>
                        <th>VA_IMP</th>
                        <th>WH_IMP</th>
                        <th>VAH_IMP</th>
                        <th>VAR_IMP</th>
                        <th>MD_W_IMP</th>
                        <th>MD_VA_IMP</th>
                        <th>WH_EXP</th>
                        <th>VAH_EXP</th>
                        <th>MD_W_EXP</th>
                        <th>MD_W_EXP_TS</th>
                        <th>MD_VA_EXP</th>
                        <th>MD_VA_EXP_TS</th>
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
                            <td>${row['PF']}</td>
                            <td>${row['PF_R']}</td>
                            <td>${row['PF_Y']}</td>
                            <td>${row['PF_B']}</td>
                            <td>${row['FREQ']}</td>
                            <td>${row['W_IMP']}</td>
                            <td>${row['VA_IMP']}</td>
                            <td>${row['WH_IMP']}</td>
                            <td>${row['VAH_IMP']}</td>
                            <td>${row['VAR_IMP']}</td>
                            <td>${row['MD_W_IMP']}</td>
                            <td>${row['MD_VA_IMP']}</td>
                            <td>${row['WH_EXP']}</td>
                            <td>${row['VAH_EXP']}</td>
                            <td>${row['MD_W_EXP']}</td>
                            <td>${row['MD_W_EXP_TS']}</td>
                            <td>${row['MD_VA_EXP']}</td>
                            <td>${row['MD_VA_EXP_TS']}</td>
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
            <div class="alert alert-dark text-center">No data found</div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Chart Modal -->
<div id="chartModalAllCols" style="display:none; position:fixed; z-index:1200; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.5);">
    <div style="background:#fff; margin:20px auto; padding:20px; border-radius:8px; width:95%; height:90%; max-width:1800px; position:relative; display:flex; flex-direction:column; overflow:auto;">
        <button onclick="closeChartModal('chartModalAllCols')" style="position:absolute; top:10px; right:15px; font-size:24px; border:none; background:none;">&times;</button>
        <h3 style="text-align:center;">IP_TP Graph - Time Wise</h3>
        <div style="flex:1; min-height:0; display:flex; align-items:center; justify-content:center;">
            <canvas id="lineChartAllCols" style="width:100% !important; height:100% !important; max-width:1800px; max-height:900px; background-color: #fff;"></canvas>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    function showChartModal(modalId, canvasId) {
        document.getElementById(modalId).style.display = 'block';
        renderChartAllCols(canvasId);
    }

    function closeChartModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
    }

    var labels = [];
    var dataMap = {
        'V_R': [],
        'V_Y': [],
        'V_B': [],
        'I_R': [],
        'I_Y': [],
        'I_B': [],
        'PF': [],
        'PF_R': [],
        'PF_Y': [],
        'PF_B': [],
        'FREQ': [],
        'W_IMP': [],
        'VA_IMP': [],
        'WH_IMP': [],
        'VAH_IMP': [],
        'VAR_IMP': [],
        'MD_W_IMP': [],
        'MD_VA_IMP': [],
        'WH_EXP': [],
        'VAH_EXP': [],
        'MD_W_EXP': [],
        'VARH_Q1': [],
        'VARH_Q2': [],
        'VARH_Q3': [],
        'VARH_Q4': []
    };

    <c:forEach var="item" items="${finalDataList}">
        labels.push("${item['TS']}");

        dataMap['V_R'].push(parseFloat("${item['V_R']}") || 0);
        dataMap['V_Y'].push(parseFloat("${item['V_Y']}") || 0);
        dataMap['V_B'].push(parseFloat("${item['V_B']}") || 0);

        dataMap['I_R'].push(parseFloat("${item['I_R']}") || 0);
        dataMap['I_Y'].push(parseFloat("${item['I_Y']}") || 0);
        dataMap['I_B'].push(parseFloat("${item['I_B']}") || 0);

        dataMap['PF'].push(parseFloat("${item['PF']}") || 0);
        dataMap['PF_R'].push(parseFloat("${item['PF_R']}") || 0);
        dataMap['PF_Y'].push(parseFloat("${item['PF_Y']}") || 0);
        dataMap['PF_B'].push(parseFloat("${item['PF_B']}") || 0);

        dataMap['FREQ'].push(parseFloat("${item['FREQ']}") || 0);

        dataMap['W_IMP'].push(parseFloat("${item['W_IMP']}") || 0);
        dataMap['VA_IMP'].push(parseFloat("${item['VA_IMP']}") || 0);
        dataMap['WH_IMP'].push(parseFloat("${item['WH_IMP']}") || 0);
        dataMap['VAH_IMP'].push(parseFloat("${item['VAH_IMP']}") || 0);
        dataMap['VAR_IMP'].push(parseFloat("${item['VAR_IMP']}") || 0);

        dataMap['MD_W_IMP'].push(parseFloat("${item['MD_W_IMP']}") || 0);
        dataMap['MD_VA_IMP'].push(parseFloat("${item['MD_VA_IMP']}") || 0);

        dataMap['WH_EXP'].push(parseFloat("${item['WH_EXP']}") || 0);
        dataMap['VAH_EXP'].push(parseFloat("${item['VAH_EXP']}") || 0);

        dataMap['MD_W_EXP'].push(parseFloat("${item['MD_W_EXP']}") || 0);

        dataMap['VARH_Q1'].push(parseFloat("${item['VARH_Q1']}") || 0);
        dataMap['VARH_Q2'].push(parseFloat("${item['VARH_Q2']}") || 0);
        dataMap['VARH_Q3'].push(parseFloat("${item['VARH_Q3']}") || 0);
        dataMap['VARH_Q4'].push(parseFloat("${item['VARH_Q4']}") || 0);
    </c:forEach>

    var sortedIndices = labels
        .map((label, idx) => ({
            date: new Date(label.split(' ')[0].split('-').reverse().join('-') + ' ' + label.split(' ')[1]),
            idx
        }))
        .sort((a, b) => a.date - b.date)
        .map(obj => obj.idx);

    var sortedLabels = sortedIndices.map(i => labels[i]);
    var datesSet = new Set(sortedLabels.map(label => label.split(' ')[0]));
    var singleDateLabel = null;

    if (datesSet.size === 1) {
        singleDateLabel = Array.from(datesSet)[0];
        sortedLabels = sortedLabels.map(label => label.split(' ')[1]);
    }

    // Sort each dataset array according to sortedIndices
    for (var key in dataMap) {
        dataMap[key] = sortedIndices.map(i => dataMap[key][i]);
    }

    var colors = [
        '#FF6384', '#36A2EB', '#FFCE56', '#4BC0C0', '#9966FF',
        '#FF9F40', '#C9CBCF', '#FF638460', '#36A2EB60', '#FFCE5660',
        '#4BC0C060', '#9966FF60', '#FF9F4060', '#C9CBCF60', '#6B8E23',
        '#4682B4', '#D2691E', '#9ACD32', '#FF4500', '#2E8B57'
    ];

    var datasetKeys = Object.keys(dataMap);
    var datasets = datasetKeys.map(function(key, index) {
        return {
            label: key,
            data: dataMap[key],
            borderColor: colors[index % colors.length],
            backgroundColor: colors[index % colors.length] + '40',
            fill: false,
            tension: 0.1
        };
    });

    function renderChartAllCols(canvasId) {
        var ctx = document.getElementById(canvasId).getContext('2d');
        if (window[canvasId + '_chart']) {
            window[canvasId + '_chart'].destroy();
        }

        window[canvasId + '_chart'] = new Chart(ctx, {
            type: 'line',
            data: {
                labels: sortedLabels,
                datasets: datasets
            },
            options: {
                responsive: true,
                interaction: {
                    mode: 'nearest',
                    intersect: false
                },
                plugins: {
                    legend: { position: 'top', labels: { boxWidth: 12, padding: 10 } },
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
