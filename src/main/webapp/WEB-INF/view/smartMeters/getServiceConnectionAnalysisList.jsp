<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <style>

    </style>	
    <script src="assets/js/tableToExcel.js"></script>
    
    <script>
    	
    $(function () {
    	$(".dwnExcel").click(function () {
    	      var table = $("#exportTable");
    	      // console.log(table);
    	      debugger;
    	      TableToExcel.convert(table[0], {
    	          name: `Service Connection Analysis ${voltageType} Voltage ${phase} Phase SCs.xlsx`,
    	          sheet: {
    	              name: 'Service Connection Analysis'
    	          }
    	      });
    	   });

    	});
    	
        function goBack() {
            window.history.back();
        }
        

    </script>
</head>
<body>
<div class="container-fluid mt-3">

    <div class="d-flex justify-content-between mb-2">         
        
         <c:choose>
             <c:when test="${not empty subdivision}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}&division=${division}"> Back</a>
             </c:when>
             <c:when test="${not empty division}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}"> Back</a>
             </c:when>
             <c:when test="${not empty circle}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}"> Back</a>
             </c:when>
         </c:choose>
       
    </div>

<%--
    <h3 class="text-center text-success mb-3"> 
         Service Connection Analysis ${voltageType} Voltage (${phase} Phase SCs) 
    </h3>
--%>
    <div class="table-responsive">
        <table class="table table-bordered" id="exportTable">
            <thead class="table-primary">
                <tr class="table-primary text-center">
                    <th>SNo.</th>
                    <c:choose>
                        <c:when test="${not empty subdivision}"><th>Section</th></c:when>
                        <c:when test="${not empty division}"><th>Sub Division</th></c:when>
                        <c:when test="${not empty circle}"><th>Division</th></c:when>
                        <c:otherwise>
                        	<th>Circle</th>
                        </c:otherwise>
                    </c:choose>
                    <th>Up to 25% Slots</th>
                    <th>26% - 50% Slots</th>
                    <th>51% - 75% Slots</th>
                    <th>Above 75% Slots</th>
                    <th>Total SCs</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty list}">
                        <tr><td colspan="7" class="text-center text-danger">No data found</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:set var="k" value="1"/>
                        <c:set var="scs25" value="0"/>
                        <c:set var="scs50" value="0"/>
                        <c:set var="scs75" value="0"/>
                        <c:set var="scsAbove75" value="0"/>
                        <c:set var="totScs" value="0"/>
                        <c:forEach var="item" items="${list}">
                            <tr class="text-center">
                                <td>${k}</td>
                                <td style="text-align:left;">
                                
                                
                                
                                <c:choose>
			                        <c:when test="${not empty subdivision}">
			                        	${item.CIR_NAME}
			                        </c:when>
			                        <c:when test="${not empty division}">
			                        	<a href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}&division=${division}&subdivision=${item.CIR_ID}">${item.CIR_NAME}</a>
			                        </c:when>
			                        <c:when test="${not empty circle}">
			                        	<a href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}&division=${item.CIR_ID}">${item.CIR_NAME}</a>
			                        </c:when>
			                        <c:otherwise>
			                        	<a href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${item.CIR_ID}">${item.CIR_NAME}</a>
			                        </c:otherwise>
			                    </c:choose>
                                
                                </td>
                                
                                
<%--                                 <td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}&viewType=SCS_UPTO_25">${item.SCS_UPTO_25}</a></td> --%>
<%--                                 <td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}&viewType=SCS_50">${item.SCS_50}</a></td> --%>
<%--                                 <td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}&viewType=SCS_75">${item.SCS_75}</a></td> --%>
<%--                                 <td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}&viewType=SCS_ABOVE75">${item.SCS_ABOVE75}</a></td> --%>
<%--                                 <td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}&viewType=TOT_SCS">${item.TOT_SCS}</a></td> --%>
                                
                                <c:choose>
								    <c:when test="${not empty subdivision}">
								        <c:set var="extraParam" value="&circle=${circle}&division=${division}&subdivision=${subdivision}&section=${item.CIR_ID}" />
								    </c:when>
								    <c:when test="${not empty division}">
								        <c:set var="extraParam" value="&circle=${circle}&division=${division}&subdivision=${item.CIR_ID}" />
								    </c:when>
								    <c:when test="${not empty circle}">
								        <c:set var="extraParam" value="&circle=${circle}&division=${item.CIR_ID}" />
								    </c:when>
								    <c:otherwise>
								        <c:set var="extraParam" value="&circle=${item.CIR_ID}" />
								    </c:otherwise>
								</c:choose>
								
								<td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}${extraParam}&viewType=SCS_UPTO_25">${item.SCS_UPTO_25}</a></td>
								<td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}${extraParam}&viewType=SCS_50">${item.SCS_50}</a></td>
								<td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}${extraParam}&viewType=SCS_75">${item.SCS_75}</a></td>
								<td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}${extraParam}&viewType=SCS_ABOVE75">${item.SCS_ABOVE75}</a></td>
								<td><a href="getServiceConnectionAnalysisSlotsList?voltageType=${voltageType}&phase=${phase}&month=${month}${extraParam}&viewType=TOT_SCS">${item.TOT_SCS}</a></td>
		
                            </tr>
                            <c:set var="scs25" value="${scs25 + item.SCS_UPTO_25}" />
                            <c:set var="scs50" value="${scs50 + item.SCS_50}" />
                            <c:set var="scs75" value="${scs75 + item.SCS_75}" />
                            <c:set var="scsAbove75" value="${scsAbove75 + item.SCS_ABOVE75}" />
                            <c:set var="totScs" value="${totScs + item.TOT_SCS}" />
                            <c:set var="k" value="${k + 1}"/>
                        </c:forEach>
                        <tr class="table-primary text-center">
                            <td colspan="2" class="text-center">APEPDCL</td>
                            <td class="text-center">${scs25}</td>
                            <td class="text-center">${scs50}</td>
                            <td class="text-center">${scs75}</td>
                            <td class="text-center">${scsAbove75}</td>
                            <td class="text-center">${totScs}</td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
    <div class="row element" style="display: block;">
			         <div style="display: flex; justify-content: flex-end; gap: 10px;">
                                    <button class="dwnExcel" >Download EXCEL Report</button>
                     </div>
			</div>

    <div class="d-flex justify-content-center mt-3">

		 <c:choose>
             <c:when test="${not empty subdivision}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}&division=${division}"> Back</a>
             </c:when>
             <c:when test="${not empty division}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}&circle=${circle}"> Back</a>
             </c:when>
             <c:when test="${not empty circle}">
             	<a class="btn btn-secondary" href="serviceConnectionAnalysis?voltageType=${voltageType}&phase=${phase}&month=${month}"> Back</a>
             </c:when>
         </c:choose>
        
    </div>
</div>
</body>
</html>
