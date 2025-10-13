<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="table-responsive">
    <div style="text-align: right; margin-bottom: 10px;">
        <button class="btn btn-primary" onclick="showChartModal('chartModalBLP','lineChartBLP')">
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
                        <th>V_AVE</th>
                        <th>I_AVE</th>
                        <th>I_N</th>
                        <th>WH_IMP</th>
                        <th>VAH_IMP</th>
                        <th>WH_EXP</th>
                        <th>VAH_EXP</th>
                        <!-- <th>LSFREQUENCY</th> -->
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${finalDataList}" varStatus="loop">
                        <tr class="text-center">
                            <td>${loop.index + 1}</td>
                            <td>${row['MSN']}</td>
                            <td>${row['TS']}</td>
                            <td>${row['V_AVE']}</td>
                            <td>${row['I_AVE']}</td>
                            <td>${row['I_N']}</td>
                            <td>${row['WH_IMP']}</td>
                            <td>${row['VAH_IMP']}</td>
                            <td>${row['WH_EXP']}</td>
                            <td>${row['VAH_EXP']}</td>
                            <!-- <td>${row['LSFREQUENCY']}</td> -->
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
<div id="chartModalBLP" style="display:none; position:fixed; z-index:1200; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.5);">
    <div style="background:#fff; margin:20px auto; padding:20px; border-radius:8px; width:95%; height:90%; max-width:1800px; position:relative; display:flex; flex-direction:column;">
        <button onclick="closeChartModal('chartModalBLP')" 
                style="position:absolute; top:10px; right:15px; font-size:24px; border:none; background:none;">&times;</button>
        <h3 style="text-align:center;">BLP_SP Graph - Timestamp Wise</h3>
        <div style="flex:1; display:flex; align-items:center; justify-content:center;">
            <canvas id="lineChartBLP" class="CanvasGraphLoad" style="width:100% !important; height:100% !important; max-width:1700px; max-height:750px; background-color: #fff;"></canvas>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    function showChartModal(modalId, canvasId) {
        document.getElementById(modalId).style.display = 'block';
        renderChartBLP(canvasId);
    }

    function closeChartModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
    }

    var labels = [];
    var vAveData = [];
    var iAveData = [];
    var iNData = [];
    var whImpData = [];
    var vahImpData = [];
    var whExpData = [];
    var vahExpData = [];
    var lsfreqData = [];

    <c:forEach var="item" items="${finalDataList}">
        labels.push("${item['TS']}");   // full timestamp
        vAveData.push(parseFloat("${item['V_AVE']}") || 0);
        iAveData.push(parseFloat("${item['I_AVE']}") || 0);
        iNData.push(parseFloat("${item['I_N']}") || 0);
        whImpData.push(parseFloat("${item['WH_IMP']}") || 0);
        vahImpData.push(parseFloat("${item['VAH_IMP']}") || 0);
        whExpData.push(parseFloat("${item['WH_EXP']}") || 0);
        vahExpData.push(parseFloat("${item['VAH_EXP']}") || 0);
        lsfreqData.push(parseFloat("${item['LSFREQUENCY']}") || 0);
    </c:forEach>

    var datesSet = new Set();
    labels.forEach(function(label) {
        var datePart = label.split(' ')[0];
        datesSet.add(datePart);
    });

    // Extract single date label if only one date exists
    var singleDateLabel = null;
    if (datesSet.size === 1) {
        singleDateLabel = Array.from(datesSet)[0];  // single date string "dd-MM-yyyy"
        labels = labels.map(function(label) {
            return label.split(' ')[1];  // only the time part "HH:mm:ss"
        });
    }

    function renderChartBLP(canvasId){
        var ctx = document.getElementById(canvasId).getContext('2d');
        if(window[canvasId + '_chart']) {
            window[canvasId + '_chart'].destroy();
        }

        window[canvasId + '_chart'] = new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [
                    { label: 'V_AVE', data: vAveData, borderColor: 'rgba(255,0,0,0.8)', backgroundColor: 'rgba(255,0,0,0.3)', fill: false },
                    { label: 'I_AVE', data: iAveData, borderColor: '#0266B4', backgroundColor: '#0266B4', fill: false },
                    { label: 'I_N', data: iNData, borderColor: 'rgba(255,206,86,0.8)', backgroundColor: 'rgba(255,206,86,0.3)', fill: false },
                    { label: 'WH_IMP', data: whImpData, borderColor: 'rgba(75,192,192,0.8)', backgroundColor: 'rgba(75,192,192,0.3)', fill: false },
                    { label: 'VAH_IMP', data: vahImpData, borderColor: 'rgba(153,102,255,0.8)', backgroundColor: 'rgba(153,102,255,0.3)', fill: false },
                    { label: 'WH_EXP', data: whExpData, borderColor: 'rgba(255,159,64,0.8)', backgroundColor: 'rgba(255,159,64,0.3)', fill: false },
                    { label: 'VAH_EXP', data: vahExpData, borderColor: 'rgba(199,199,199,0.8)', backgroundColor: 'rgba(199,199,199,0.3)', fill: false },
                    { label: 'LSFREQUENCY', data: lsfreqData, borderColor: 'rgba(100,149,237,0.8)', backgroundColor: 'rgba(100,149,237,0.3)', fill: false }
                ]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'top' },
                    title: {
                        display: singleDateLabel !== null,
                        text: singleDateLabel !== null ? 'Date: ' + singleDateLabel : ''
                    }
                },
                scales: {
                    x: {
                        stacked: false,
                        title: {
                            display: true,
                            text: datesSet.size === 1 ? 'Time (HH:mm:ss)' : 'Timestamp (dd-MM-yyyy HH:mm:ss)'
                        }
                    },
                    y: {
                        stacked: false,
                        title: {
                            display: true,
                            text: 'Values'
                        }
                    }
                }
            }
        });
    }
</script>
