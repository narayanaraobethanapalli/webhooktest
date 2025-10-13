<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<script>
     $(".dwnExcelCountRep").click(function () {
      var table = $("#exportTableCountRep");
      // console.log(table);
      debugger;
      TableToExcel.convert(table[0], {
          name: `Current Missing Services CT Report.xlsx`,
          sheet: {
              name: 'Current Missing Services CT Report'
          }
      });
   });

   function goBack(){
         //window.history.back();
		 // window.location.href="rcdcReport";
		 $("#tableDivSub").html("");
		 $("#tableDivNew").show();
     }
     
</script>
<script src="assets/js/tableToExcel.js"></script>


<div class="table-responsive">

<div class="tableResponsiveStyle">
    <c:choose>
        <c:when test="${not empty resList}">
            <table class="table table-bordered text-center" id="exportTableCountRep">
                <thead class="table-primary">
                    <tr>
                        <th>S.No</th>
                        <th>Circle</th>                        
                        <th>Division</th>
                        <th>Sub Division</th>
                        <th>Section</th>
                        <th>SC No</th>
                        <th>SC Name</th>
                        <th>Category</th>
                        <th>Contracted Load</th>
                        <th>Current Missing Slots</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${resList}" varStatus="loop">
                        <tr>
                            <td>${loop.index + 1}</td>
                            <td style="text-align: left;">${row.CIRCLE_NAME}</td>
                            <td style="text-align: left;">${row.DIVISION_NAME}</td>
                            <td style="text-align: left;">${row.SUBDIV_NAME}</td>
                            <td style="text-align: left;">${row.SECTION_NAME}</td>
                            <td style="text-align: center;">${row.SCNO}</td>
                            <td style="text-align: left;">${row.NAME}</td>
                            <td style="text-align: center;">${row.CATEGORY}</td>
                            <td style="text-align: center;">${row.CONTRACTED_LOAD}</td>
                            <td style="text-align: center;">
                                <a href= "#" onclick="getvoltageMissingCTSlots('${row.SCNO}','${month}')">
                                     ${row.NO_OF_SLOTS}
                                </a>
                            </td>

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
                                    <button class="dwnExcelCountRep" >Download EXCEL Report</button>
                                    <button onclick="goBack()" >Back</button>
                     </div>
			</div>

</div>
