<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<%-- <jsp:include page="../pluginsForTemplate.jsp" />
<jsp:include page="../pluginsForCommon.jsp" />
<jsp:include page="../pluginsForDataTable.jsp" /> --%>
<%-- <jsp:include page="../pluginsForDatePicker.jsp" /> --%>
<style>
table {
	display: block;
	overflow-x: auto;
	white-space: nowrap;
}
th{
    outline: none;
    font-family: Book Antiqua !important;
    cursor: pointer;
    background-repeat: no-repeat;
    background-position: center right;
    border-bottom: none;
    text-align: center;
    background-color: rgba(72, 98, 168);
    color: #fff;
    padding-top: 15px;
    padding-bottom: 15px;
    position: sticky;
    padding: 10px 18px;
    font-weight: bold;
    border-bottom: 1px solid #ddd !important;
    box-sizing: content-box;
    border: 1px solid #dee2e6;
}
/* td{
border-color: #f6f6f6;
    position: sticky;
    padding: 8px 10px;
    box-sizing: content-box;
    vertical-align: middle;
        border-top: none;
    font-family: Book Antiqua !important;
        border: 1px solid #dee2e6;
} */

td {
    border-color: #f6f6f6;
    position: sticky;
    padding: 6px 10px;
    box-sizing: content-box;
    vertical-align: middle;
    border-top: none;
    font-family: system-ui;
    border: 1px solid #dee2e6;
    font-size: 13px;
    }
    
thead {
 position: sticky;
 top:0; 
 z-index: 100; 
 
}

.element {
  margin-bottom: 4px;    /* mb-1 */
  margin-top: 4px;      /* mt-1 */
  border-radius: 4px;   /* w3-round */
  background-color: #f1f1f1;  /* ws-grey */
  border: 1px solid #ccc;     /* w3-border */
}

.spanText{
    color: #031035;
    font-size: 17px;
    padding: 2px;
    font-weight: 700;
    margin-left: 4px;
}

</style>
</head>
<body>
<div class="table-responsive" >

           
<%--             <div class="row element" style="display: block;">
			         <div style="display: flex; justify-content:space-between; gap: 10px;">
			                        <span class="spanText">${reportType} Report</span>
                                    <button class="dwnExcel" >Download EXCEL Report</button>
                     </div>
			</div> --%>
           
<!-- 							<div id="tableContainer" class="listDiv" style="overflow: auto;text-align: center;"> -->
								<c:choose>
									<c:when test='${not empty resList}'>
								 		<!-- <table id="meterIssueTbl" class="table table-striped table-bordered custom-Datatable" style="display: none;width: 100%;"> -->
                                      <div class="tableResponsiveStyle"> 
								 		<table  style="overflow: unset;"  id="exportTable">
												<thead class="tbl-header">
													<tr>
														<th style="width: 5%;" rowspan="2">Sl. NO.</th>
														
														<c:if test="${activeRadio eq 'circle' or activeRadio eq 'division' or activeRadio eq 'ero' }">
														   <th style="width: 10%;" rowspan="2">CIRCLE </th>
														</c:if>
														
													   <c:choose>
															<c:when test="${activeRadio eq 'division' or activeRadio eq 'subDivision'}">
															    <th style="width: 10%;" rowspan="2">DIVISION </th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													   <c:choose>
															<c:when test="${activeRadio eq 'subDivision' or activeRadio eq 'section' }">
															      <th style="width: 10%;" rowspan="2">SUB DIVISION </th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${activeRadio eq 'section'}">
															      <th style="width: 10%;" rowspan="2">SECTION</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													    
                                                       	<c:choose>
															<c:when test="${activeRadio eq 'ero'}">
															      <th style="width: 10%;" rowspan="2">ERO </th>
															</c:when>
															<c:otherwise>
															   
															</c:otherwise>
													    </c:choose>
														
														<th style="width: 10%;" colspan="6"> ${reportType} &nbsp; PENDING </th>
														
													</tr>
													

													    <tr>
        <!-- These cells should only appear under the "RC PENDING" colspan=6 header -->
        <th style="width: 10%;">TOTAL</th>
        <th style="width: 10%;">TODAY</th>
        <th style="width: 5%;">1-2 &nbsp; DAYS</th>
        <th style="width: 5%;">3-5 &nbsp; DAYS</th>
        <th style="width: 5%;">6-10 &nbsp; DAYS</th>
        <th style="width: 5%;">> 10 &nbsp; DAYS</th>
    </tr>
	
												</thead>
												
												<c:set var="totTotal" value="0"></c:set>
												<c:set var="totToday" value="0"></c:set>
												<c:set var="tot1_2Days" value="0"></c:set>
												<c:set var="tot3_5Days" value="0"></c:set>
												<c:set var="tot6_10Days" value="0"></c:set>
												<c:set var="tot10DaysAbove" value="0"></c:set>

												
												<tbody>
													<c:forEach items="${resList}" var="element" varStatus="slNo">
												
                                                    
                                         <c:if test="${activeRadio eq 'circle'}">
                                                 
                                              <c:if test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
                                                   
													<tr>
														
														<%-- <td class="index" style="text-align: center;">${slNo.index+1}</td> --%>
														<td class="index" style="text-align: center;"></td>
														
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    
													    
														<c:choose>
															<c:when test="${element.TOT eq null or element.TOT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
<%-- 															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.TOT}</td>
															</c:when> --%>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TOT',this); return false;">${element.TOT}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.TO_DAY eq null or element.TO_DAY eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
<%-- 															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.TO_DAY}</td>
															</c:when> --%>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TO_DAY',this); return false;">${element.TO_DAY}</a></td>
															</c:otherwise>
													    </c:choose>	
													    	
													    
													   <c:choose>
															<c:when test="${element.DAYS_1_2 eq null or element.DAYS_1_2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
<%-- 															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_1_2}</td>
															</c:when> --%>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_1_2',this); return false;">${element.DAYS_1_2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_3_5 eq null or element.DAYS_3_5 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
<%-- 															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_3_5}</td>
															</c:when> --%>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_3_5',this); return false;">${element.DAYS_3_5}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_6_10 eq null or element.DAYS_6_10 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
<%-- 															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_6_10}</td>
															</c:when> --%>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_6_10',this); return false;">${element.DAYS_6_10}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.ABOVE_10DAYS eq null or element.ABOVE_10DAYS eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
<%-- 															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.ABOVE_10DAYS}</td>
															</c:when> --%>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','ABOVE_10DAYS',this); return false;">${element.ABOVE_10DAYS}</a></td>
															</c:otherwise>
													    </c:choose>	
													  
													    
													    	
												  </tr>
												  
												   </c:if>
												   
                                         </c:if> <!-- CIRCLE -->
                                                 
                                                 
                                                 
                                                 
                                                    
                                        <c:if test="${activeRadio eq 'division'}">
                                           <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                                       <c:choose>
													       <c:when test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:900;color:black;">${element.CIRCLE_NAME} _ CIRCLE &nbsp; TOTAL</td>
															</c:when>
															<c:otherwise>
															         <tr>
															         <td class="index" style="text-align: center;"></td>
															         <td style="text-align: left;">${element.CIRCLE_NAME}</td>
															</c:otherwise>
													    </c:choose>
													    

													    <c:choose>
															<c:when test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															</c:when>
															<c:otherwise>
															     <td style="text-align: left;">${element.DIVISION_NAME}</td>
															</c:otherwise>
													    </c:choose>
													    
														<c:choose>
															<c:when test="${activeColumn eq 'subdivision'}">
															      <td style="text-align: left;">${element.SUBDIV_NAME}</td>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
															
													    <c:choose>
															<c:when test="${activeColumn eq 'section'}">
															      <td style="text-align: left;">${element.SECTION_NAME}</td>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
														<c:choose>
															<c:when test="${element.TOT eq null or element.TOT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.TOT}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TOT',this); return false;">${element.TOT}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.TO_DAY eq null or element.TO_DAY eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.TO_DAY}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TO_DAY',this); return false;">${element.TO_DAY}</a></td>
															</c:otherwise>
													    </c:choose>	
													    	
													    
													   <c:choose>
															<c:when test="${element.DAYS_1_2 eq null or element.DAYS_1_2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_1_2}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_1_2',this); return false;">${element.DAYS_1_2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_3_5 eq null or element.DAYS_3_5 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_3_5}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_3_5',this); return false;">${element.DAYS_3_5}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_6_10 eq null or element.DAYS_6_10 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_6_10}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_6_10',this); return false;">${element.DAYS_6_10}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.ABOVE_10DAYS eq null or element.ABOVE_10DAYS eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.ABOVE_10DAYS}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','ABOVE_10DAYS',this); return false;">${element.ABOVE_10DAYS}</a></td>
															</c:otherwise>
													    </c:choose>	

	
												  </tr>
										   </c:if>  
                                        </c:if>  <!-- DIVISON -->
												     
													   
													   
													   
													   
							            <!-- SUB DIVISION STARTS -->
									    <c:if test="${activeRadio eq 'subDivision'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                                       <c:choose>
                                                       
													       <c:when test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.CIRCLE_NAME} _ CIRCLE &nbsp; TOTAL</td>
															</c:when>
															
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.DIVISION_NAME} _ DIVISION &nbsp; TOTAL</td>
															</c:when>
															
															<c:otherwise>
															         <tr>
															         <td class="index" style="text-align: center;"></td>
															         <%-- <td style="text-align: left;">${element.CIRCLE_NAME}</td> --%>
															</c:otherwise>
													    </c:choose>
													    
                                                         
													    <c:choose>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															      
															</c:when>
															<c:otherwise>
															     <td style="text-align: left;">${element.DIVISION_NAME}</td>
															</c:otherwise>
													    </c:choose> 
													    
													    
														<c:choose>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															    
															</c:when>
															<c:otherwise>
															   <td style="text-align: left;">${element.SUBDIV_NAME}</td>
															</c:otherwise>
													    </c:choose>

																												<c:choose>
															<c:when test="${element.TOT eq null or element.TOT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															      <td style="text-align: center;">${element.TOT}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TOT',this); return false;">${element.TOT}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.TO_DAY eq null or element.TO_DAY eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															      <td style="text-align: center;">${element.TO_DAY}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TO_DAY',this); return false;">${element.TO_DAY}</a></td>
															</c:otherwise>
													    </c:choose>	
													    	
													    
													   <c:choose>
															<c:when test="${element.DAYS_1_2 eq null or element.DAYS_1_2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															      <td style="text-align: center;">${element.DAYS_1_2}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_1_2',this); return false;">${element.DAYS_1_2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_3_5 eq null or element.DAYS_3_5 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															      <td style="text-align: center;">${element.DAYS_3_5}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_3_5',this); return false;">${element.DAYS_3_5}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_6_10 eq null or element.DAYS_6_10 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															      <td style="text-align: center;">${element.DAYS_6_10}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_6_10',this); return false;">${element.DAYS_6_10}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.ABOVE_10DAYS eq null or element.ABOVE_10DAYS eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															      <td style="text-align: center;">${element.ABOVE_10DAYS}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','ABOVE_10DAYS',this); return false;">${element.ABOVE_10DAYS}</a></td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											 </c:if> 
                                        </c:if>  <!-- SUB DIVISION ENDS -->
                                        
                                        
                                        
                                        
                                        <!-- SECTION STARTS -->
									    <c:if test="${activeRadio eq 'section'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                                       <c:choose>
                                                       
													       <c:when test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.CIRCLE_NAME} _ CIRCLE &nbsp; TOTAL</td>
															</c:when>
															
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.DIVISION_NAME} _ DIVISION &nbsp; TOTAL</td>
															</c:when>
															
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.SUBDIV_NAME} _ SUB DIVISION &nbsp; TOTAL</td>
															</c:when>
															
															<c:otherwise>
															         <tr>
															         <td class="index" style="text-align: center;"></td>
															         <%-- <td style="text-align: left;">${element.CIRCLE_NAME}</td> --%>
															</c:otherwise>
													    </c:choose>
													    
                                                         
													    <c:choose>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															      
															</c:when>
															<c:otherwise>
															     <td style="text-align: left;">${element.SUBDIV_NAME}</td>
															</c:otherwise>
													    </c:choose> 
													    
													    
														<c:choose>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															    
															</c:when>
															<c:otherwise>
															   <td style="text-align: left;">${element.SECTION_NAME}</td>
															</c:otherwise>
													    </c:choose>
															
														<c:choose>
															<c:when test="${element.TOT eq null or element.TOT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total'}">
															      <td style="text-align: center;">${element.TOT}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TOT',this); return false;">${element.TOT}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.TO_DAY eq null or element.TO_DAY eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total'}">
															      <td style="text-align: center;">${element.TO_DAY}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TO_DAY',this); return false;">${element.TO_DAY}</a></td>
															</c:otherwise>
													    </c:choose>	
													    	
													    
													   <c:choose>
															<c:when test="${element.DAYS_1_2 eq null or element.DAYS_1_2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total'}">
															      <td style="text-align: center;">${element.DAYS_1_2}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_1_2',this); return false;">${element.DAYS_1_2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_3_5 eq null or element.DAYS_3_5 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total'}">
															      <td style="text-align: center;">${element.DAYS_3_5}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_3_5',this); return false;">${element.DAYS_3_5}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_6_10 eq null or element.DAYS_6_10 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total'}">
															      <td style="text-align: center;">${element.DAYS_6_10}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_6_10',this); return false;">${element.DAYS_6_10}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.ABOVE_10DAYS eq null or element.ABOVE_10DAYS eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.DIVISION_NAME eq 'zCIRCLE_TOT' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total'}">
															      <td style="text-align: center;">${element.ABOVE_10DAYS}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','ABOVE_10DAYS',this); return false;">${element.ABOVE_10DAYS}</a></td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											</c:if>  
                                        </c:if>  <!-- SECTION ENDS -->
                                        
                                        
                                        
                                        <!-- ERO STARTS -->
									    <c:if test="${activeRadio eq 'ero'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                                       <c:choose>
                                                       
													       <c:when test="${element.ERO_NAME eq 'zCIRCLE_TOT'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.CIRCLE_NAME} _ CIRCLE &nbsp; TOTAL</td>
															</c:when>
															
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
															   <tr style="background-color:lightgray; color:ORGANGE;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.DIVISION_NAME} _ DIVISION &nbsp; TOTAL</td>
															</c:when>
															
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total'}">
															   <tr style="background-color:lightgray; color:red;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.SUBDIV_NAME} _ SUB DIVISION &nbsp; TOTAL</td>
															</c:when>
															
															<c:otherwise>
															         <tr>
															         <td class="index" style="text-align: center;"></td>
															         <%-- <td style="text-align: left;">${element.CIRCLE_NAME}</td> --%>
															</c:otherwise>
													    </c:choose>
													    
                                                         
													    <c:choose>
															<c:when test="${element.ERO_NAME eq 'zCIRCLE_TOT'}">  
															      
															</c:when>
															<c:otherwise>
															     <td style="text-align: left;">${element.CIRCLE_NAME}</td>
															</c:otherwise>
													    </c:choose> 
													    
														<c:choose>
															<c:when test="${element.ERO_NAME eq 'zCIRCLE_TOT'}">
															    
															</c:when>
															<c:otherwise>
															   <td style="text-align: left;">${element.ERO_NAME}</td>
															</c:otherwise>
													    </c:choose>

																												<c:choose>
															<c:when test="${element.TOT eq null or element.TOT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.ERO_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.TOT}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TOT',this); return false;">${element.TOT}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.TO_DAY eq null or element.TO_DAY eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.ERO_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.TO_DAY}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','TO_DAY',this); return false;">${element.TO_DAY}</a></td>
															</c:otherwise>
													    </c:choose>	
													    	
													    
													   <c:choose>
															<c:when test="${element.DAYS_1_2 eq null or element.DAYS_1_2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.ERO_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_1_2}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_1_2',this); return false;">${element.DAYS_1_2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_3_5 eq null or element.DAYS_3_5 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.ERO_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_3_5}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_3_5',this); return false;">${element.DAYS_3_5}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DAYS_6_10 eq null or element.DAYS_6_10 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
 															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.ERO_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.DAYS_6_10}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','DAYS_6_10',this); return false;">${element.DAYS_6_10}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.ABOVE_10DAYS eq null or element.ABOVE_10DAYS eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.CIRCLE_NAME eq 'zGRAND_TOT' or element.ERO_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.ABOVE_10DAYS}</td>
															</c:when> 
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterReconnectionDaysDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','ABOVE_10DAYS',this); return false;">${element.ABOVE_10DAYS}</a></td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											</c:if> 
                                        </c:if>  <!-- ERO ENDS -->
                                        
                                        

												
												<c:if test="${ (element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-' )}">
												    
												    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totTotal" value="${totTotal+element.TOT}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
 
                                               </c:if>		
												
												
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                                         
                                                   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totToday" value="${totToday+element.TO_DAY}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                         
                                               </c:if>		
                                               
												
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
												
												   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="tot1_2Days" value="${tot1_2Days+element.DAYS_1_2}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>	
												
												
											   <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											   
											        <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="tot3_5Days" value="${tot3_5Days+element.DAYS_3_5}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                               
                                                <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                                
                                                   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="tot6_10Days" value="${tot6_10Days+element.DAYS_6_10}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
												
											   <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											   
											       <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="tot10DaysAbove" value="${tot10DaysAbove+element.ABOVE_10DAYS}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                               
												
													</c:forEach>
												</tbody>
												<tfoot>
												<tr>
												
													    <c:choose>
													    
													    	<c:when test="${activeRadio eq 'circle'}">
															    <th colspan="2" style="text-align:left;background-color: rgba(72, 98, 168);color: #fff;">Grand Total</th>
															</c:when>
															
															<c:when test="${activeRadio eq 'division'}">
															    <th colspan="3" style="text-align:left;background-color: rgba(72, 98, 168);color: #fff;">Grand Total</th>
															</c:when>
															
															<c:when test="${activeRadio eq 'subDivision'}">
															    <th colspan="3" style="text-align:left;background-color: rgba(72, 98, 168);color: #fff;">Grand Total</th>
															</c:when>
															<c:when test="${activeRadio eq 'section'}">
															    <th colspan="3" style="text-align:left;background-color: rgba(72, 98, 168);color: #fff;">Grand Total</th>
															</c:when>

															<c:otherwise>
																<th colspan="3" style="text-align:left;background-color: rgba(72, 98, 168);color: #fff;">Grand Total</th>
															</c:otherwise>
															
													    </c:choose>
													    

													    

														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totTotal}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totToday}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${tot1_2Days}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${tot3_5Days}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${tot6_10Days}</th>
														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${tot10DaysAbove}</th>

												</tr>		
												</tfoot>
											</table>
									</div>
									</c:when>
									<c:otherwise>
										<div class="header-text errorMsg">No Details Found.</div>
									</c:otherwise>
								</c:choose>
<!-- 							</div> -->
						
						            <div class="row element" style="display: block;">
			         <div style="display: flex; justify-content:space-between; gap: 10px; align-items: center; margin: 10px;">
			                        <span class="spanText">${reportType} Report</span>
                                    <button class="dwnExcel" >Download EXCEL Report</button>
                     </div>
			</div>
	</div>
	<%-- <script src="${pageContext.request.contextPath}/assets/js/tablesort.js"></script> --%>
</body>
<script src="assets/js/tableToExcel.js"></script>
<script type="text/javascript">
	
$(document).ready(function() {
    $('table tr').each(function(index) {
        $(this).css('background-color', index % 2 ? '#f2f2f2' : '#ffffff');
    });
});


$(".dwnExcel").click(function () {
    var table = $("#exportTable");
   // console.log(table);
    debugger;
    TableToExcel.convert(table[0], {
        name: `Smart Meters Reconnection/Disconnection Report.xlsx`,
        sheet: {
            name: 'Smart Meters Reconnection/Disconnection Report'
        }
    });
});

	function getInnerReport(keyType,selId,selVal){
		var myMap = {};
		myMap["keyType"]=keyType;
		myMap["selId"]=selId;
		myMap["selVal"]=selVal;
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getSmartMeterDcRcReport",
			data : JSON.stringify(myMap),
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType: "application/json",
		    processData : false,
			async : true,
			beforeSend: function () {
				$("#loaderDiv").css("display", "block");
				$("#tableDivNew").html("");
			}
			}).done(function (response) {
				$("#loaderDiv").css("display", "none");
				$("#tableDivNew").html(response);
			});
		
	}
	
	$(function(){

		var activeRadio = "${activeRadio}";
		//alert("# activeRadio:"+activeRadio);
		
	    let index = 1;
	    
	    $('table td').each(function() {
	        const $cell = $(this);
	        
	        // Only process cells with index class and without noindex class
	        if ($cell.hasClass('index') && !$cell.hasClass('noindex')) {
	            $cell.text(index++);
	        }
	    });
	    
	});
	
	
	function loadSmartMeterReconnectionDaysDetails(activeRadio,circleName,divisionName,subDivisionName,sectionName,eroName,category,clickedElement){

	    const row = $(clickedElement).closest('tr');
	    var indexValue = row.find('td:eq(0)').text();
	    
		//alert("#setting indexValue:"+indexValue);
        //$(document).data("indexValueStored",indexValue);
        var reportType = "${reportType}";
        
		$(document).data("activeRadio",activeRadio);
		
		
		var myMap = {};
		myMap["activeRadio"]=activeRadio;
		myMap["circleName"]=circleName;
		myMap["divisionName"]=divisionName;
		myMap["subDivisionName"]=subDivisionName;
		myMap["sectionName"]=sectionName;
		myMap["eroName"]=eroName;
		
		myMap["category"]=category;
		myMap["rowIndex"]=indexValue;
		myMap["reportType"]=reportType;
		
		
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getSmartMeterReconnectionDaysSubReport",
			data : JSON.stringify(myMap),
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType: "application/json",
		    processData : false,
			async : true,
			beforeSend: function () {
				$("#loaderDiv").css("display", "block");
				//$("#tableDivSub").html("");
				$("#tableDivNew").hide();
			}
			}).done(function (response) {
				$("#loaderDiv").css("display", "none");
				$("#tableDivNew").hide();
				$("#tableDivSub").html(response);
			});
	}
	

	</script>

</html>