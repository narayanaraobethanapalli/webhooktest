<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<script>
     $(".dwnExcelCTSlots").click(function () {
        var table = $("#exportTableCTSlots");
        TableToExcel.convert(table[0], {
            name: `Current Missing Services CT Report.xlsx`,
            sheet: {
                name: 'Current Missing Services CT Report'
            }
        });
     });

     function goBackCountRep(){
         $("#tableDivSub").show();
         $("#tableVoltageMissingCTSlots").html('');
     }
</script>
<script src="assets/js/tableToExcel.js"></script>

<div class="table-responsive">

	<div class="tableResponsiveStyle"> 
    <c:choose>
        <c:when test="${not empty resList}">
            <table class="table table-bordered text-center" id="exportTableCTSlots">
                <thead class="table-primary">
                    <tr>
                        <th>SNo.</th>
                        <th>Time Slots</th>
                        <th>SC No</th>
                        <th>Voltage - R Ph</th>
                        <th>Voltage - Y Ph</th>
                        <th>Voltage - B Ph</th>
                        <th>Current - R Ph</th>
                        <th>Current - Y Ph</th>
                        <th>Current - B Ph</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${resList}" varStatus="loop">
                        <tr>
                            <td>${loop.index + 1}</td>
                            <td >${row.TS}</td>
                            <td >${row.SCNO}</td>
                            <td >${row.V_R}</td>
                            <td >${row.V_Y}</td>
                            <td >${row.V_B}</td>
                            <td><fmt:formatNumber value="${row.I_R}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                            <td><fmt:formatNumber value="${row.I_Y}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                            <td><fmt:formatNumber value="${row.I_B}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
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

    <div class="row element" style="display: block;">
        <div style="display: flex; justify-content: flex-end; gap: 10px;">
            <button class="dwnExcelCTSlots">Download EXCEL Report</button>
            <button onclick="goBackCountRep()">Back</button>
        </div>
    </div>
</div>
