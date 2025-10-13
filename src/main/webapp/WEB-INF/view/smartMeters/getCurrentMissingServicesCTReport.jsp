<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<script>
     $(".dwnExcelexportTable").click(function () {
      var table = $("#exportTable");
      TableToExcel.convert(table[0], {
          name: `Current Missing Services CT Report.xlsx`,
          sheet: {
              name: 'Current Missing Services CT Report'
          }
      });
   });
</script>
<script src="assets/js/tableToExcel.js"></script>

<div class="table-responsive">

<div class="tableResponsiveStyle"> 
    <c:choose>
        <c:when test="${not empty resList}">
            <table class="table table-bordered text-center" id="exportTable">
                <thead class="table-primary">
                    <tr>
                        <th>S.No</th>
                        <th>Circle Name</th>
                        <c:if test="${activeRadio eq 'division'}">
                            <th>Division Name</th>
                        </c:if>
                        <c:if test="${activeRadio eq 'subDivision'}">
                            <th>Division Name</th>
                            <th>Subdivision Name</th>
                        </c:if>
                        <c:if test="${activeRadio eq 'section'}">
                            <th>Division Name</th>
                            <th>Subdivision Name</th>
                            <th>Section Name</th>
                        </c:if>
                        <!-- <th>Voltage Missing Services</th> -->
                        <th>Current Missing Services</th>
                    </tr>
                </thead>
                <tbody>
                    <c:set var="totalVolt" value="0" />
                    <c:set var="totalCurr" value="0" />
                    <c:forEach var="row" items="${resList}" varStatus="loop">
                        <tr>
                            <td>${loop.index + 1}</td>
                            <td style="text-align: left;">${row.circle_name}</td>
                            <c:if test="${activeRadio eq 'division'}">
                                <td style="text-align: left;" >${row.division_name}</td>
                            </c:if>
                            <c:if test="${activeRadio eq 'subDivision'}">
                                <td style="text-align: left;" >${row.division_name}</td>
                                <td style="text-align: left;" >${row.subdiv_name}</td>
                            </c:if>
                            <c:if test="${activeRadio eq 'section'}">
                                <td style="text-align: left;" >${row.division_name}</td>
                                <td style="text-align: left;" >${row.subdiv_name}</td>
                                <td style="text-align: left;">${row.section_name}</td>
                            </c:if>
                            <%-- <td>
                                <a href= "#" onclick="loadVoltageMissingCTCountsReport('${row.circle_id}','${row.division_id}','${row.subdiv_id}','${row.section_id}','${month}')">
                                    ${row.volt_scs}
                                </a>
                            </td> --%>
                            <td>
                                <a href= "#" onclick="loadVoltageMissingCTCountsReport('${row.circle_id}','${row.division_id}','${row.subdiv_id}','${row.section_id}','${month}')">
                                    ${row.curr_scs}
                                </a>
                            </td>
                        </tr>
                        <c:set var="totalVolt" value="${totalVolt + row.volt_scs}" />
                        <c:set var="totalCurr" value="${totalCurr + row.curr_scs}" />
                    </c:forEach>
                    <tr class="table-primary fw-bold">
                        <c:choose>
                            <c:when test="${activeRadio eq 'division'}">
                                <td colspan="3" style="text-align:right;">Total</td>
                            </c:when>
                            <c:when test="${activeRadio eq 'subDivision'}">
                                <td colspan="4" style="text-align:right;">Total</td>
                            </c:when>
                            <c:when test="${activeRadio eq 'section'}">
                                <td colspan="5" style="text-align:right;">Total</td>
                            </c:when>
                            <c:otherwise>
                                <td colspan="2" style="text-align:right;">Total</td>
                            </c:otherwise>
                        </c:choose>
                        <%-- <td>${totalVolt}</td>--%>
                        <td>${totalCurr}</td> 
                    </tr>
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
            <a class="btn btn-info text-white" href="https://links.apepdcl.org/LTCTMeters_Current" target="_blank">View More Analysis</a>
            <button class="dwnExcelexportTable" >Download EXCEL Report</button>
        </div>
    </div>
</div>
