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
tfoot {
 position: sticky;
 bottom:0; 
 z-index: 100; 
}
.element {
  margin-bottom: 4px;    /* mb-1 */
  margin-top: 4px;      /* mt-1 */
  border-radius: 4px;   /* w3-round */
  background-color: #f1f1f1;  /* ws-grey */
  border: 1px solid #ccc;     /* w3-border */
}
</style>
</head>
<body>
<div class="table-responsive" >
           
<!-- 							<div class="listDiv" style="overflow: auto;text-align: center;"> -->
								<c:choose>
									<c:when test='${not empty resList}'>
								 		<!-- <table id="meterIssueTbl" class="table table-striped table-bordered custom-Datatable" style="display: none;width: 100%;"> -->
								 		<div class="tableResponsiveStyle">
								 		<table  style="overflow: unset;margin: 0 auto;" id="exportTable">
												<thead class="tbl-header">
													<tr>
														 <th style="width:0%;" rowspan="1">Sl. No.</th>
														
														<c:if test="${activeRadio eq 'circle' or activeRadio eq 'division' or activeRadio eq 'ero' }">
														   <th style="width:0%;" rowspan="1">Circle Name</th>
														</c:if>
														
													   <c:choose>
															<c:when test="${activeRadio eq 'division' or activeRadio eq 'subDivision'}">
															    <th style="width:0%;" rowspan="1">Division Name</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													   <c:choose>
															<c:when test="${activeRadio eq 'subDivision' or activeRadio eq 'section' }">
															      <th style="width:0%;" rowspan="1">Sub Division Name</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${activeRadio eq 'section'}">
															      <th style="width:0%;" rowspan="1">Section</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													    
                                                       	<c:choose>
															<c:when test="${activeRadio eq 'ero'}">
															      <th style="width:0%;" rowspan="1">DTR LOCATION</th>
															</c:when>
															<c:otherwise>
															   
															</c:otherwise>
													    </c:choose>
														
														<th style="width:0%;" rowspan="1"> Total DTRs </th>
														<th style="width:0%;" rowspan="1"> Low Voltage DTRs </th>
														 <th style="width:0%;" rowspan="1"> Unbalanced DTRs </th>
														<th style="width:0%;" rowspan="1"> Overload DTRs </th>
														

													</tr>
													

	
												</thead>
												<c:set var="totTOT_DTR" value="0"></c:set>
												<c:set var="totLOW_VOLTAGE" value="0"></c:set>
												<c:set var="totUNBALANCED" value="0"></c:set>
												<c:set var="totOVERLOAD" value="0"></c:set>
												
												
												<tbody>
													<c:forEach items="${resList}" var="element" varStatus="slNo">
												
                                                    
                                         <c:if test="${activeRadio eq 'circle'}">
                                                 
                                              <c:if test="${element.CIRCLE_NAME ne 'ZAPEPDCL'}">
                                                   
													<tr>
														
														<td class="index" style="text-align: center;"></td>
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>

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
															<c:when test="${element.TOT_DTR eq null or element.TOT_DTR eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.TOT_DTR}','TOT_DTR'); return false;">${element.TOT_DTR}</a></td>
															</c:otherwise>
													    </c:choose>	
															
														
														<c:choose>
															<c:when test="${element.LOW_VOLTAGE eq null or element.LOW_VOLTAGE eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.LOW_VOLTAGE}','LOW_VOLTAGE'); return false;">${element.LOW_VOLTAGE}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.UNBALANCED eq null or element.UNBALANCED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.UNBALANCED}','UNBALANCED'); return false;">${element.UNBALANCED}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.OVERLOAD eq null or element.OVERLOAD eq 0 }">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.OVERLOAD}','OVERLOAD'); return false;">${element.OVERLOAD}</a></td>
															</c:otherwise>
													    </c:choose>	
													    

													    	
												  </tr>
												  
												   </c:if>
												   
                                         </c:if> <!-- CIRCLE -->
                                                 
                                                 
                                                 
                                                 
                                                    
                                        <c:if test="${activeRadio eq 'division'}" >
                                           <c:if test="${element.CIRCLE_NAME ne 'ZAPEPDCL'}">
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
															<c:when test="${element.TOT_DTR eq null or element.TOT_DTR eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.TOT_DTR}','TOT_DTR'); return false;">${element.TOT_DTR}</a></td>
															</c:otherwise>
													    </c:choose>	
															
														
														<c:choose>
															<c:when test="${element.LOW_VOLTAGE eq null or element.LOW_VOLTAGE eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.LOW_VOLTAGE}','LOW_VOLTAGE'); return false;">${element.LOW_VOLTAGE}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.UNBALANCED eq null or element.UNBALANCED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.UNBALANCED}','UNBALANCED'); return false;">${element.UNBALANCED}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.OVERLOAD eq null or element.OVERLOAD eq 0 }">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.OVERLOAD}','OVERLOAD'); return false;">${element.OVERLOAD}</a></td>
															</c:otherwise>
													    </c:choose>		
												  </tr>
										   </c:if>  
                                        </c:if>  <!-- DIVISON -->
												     
													   
													   
													   
													   
							            <!-- SUB DIVISION STARTS -->
									    <c:if test="${activeRadio eq 'subDivision'}">
                                            <c:if test="${element.CIRCLE_NAME ne 'ZAPEPDCL'}">
                                                       <c:choose>
                                                       
													       <c:when test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.CIRCLE_NAME} _ CIRCLE &nbsp; TOTAL</td>
															</c:when>
															
															<c:when test="${element.SUB_DIVISION_NAME eq 'zDIVISION_TOTAL'}">
															   <tr style="background-color:lightgray; color:black;">
															         <td colspan="3" style="text-align:left;font-weight:bold;">${element.DIVISION_NAME} _ DIVISION &nbsp; TOTAL</td>
															</c:when>
															
															<c:otherwise>
															         <tr>
															         <td class="index" style="text-align: center;"></td>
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
															<c:when test="${element.TOT_DTR eq null or element.TOT_DTR eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.TOT_DTR}','TOT_DTR'); return false;">${element.TOT_DTR}</a></td>
															</c:otherwise>
													    </c:choose>	
															
														
														<c:choose>
															<c:when test="${element.LOW_VOLTAGE eq null or element.LOW_VOLTAGE eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.LOW_VOLTAGE}','LOW_VOLTAGE'); return false;">${element.LOW_VOLTAGE}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.UNBALANCED eq null or element.UNBALANCED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.UNBALANCED}','UNBALANCED'); return false;">${element.UNBALANCED}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.OVERLOAD eq null or element.OVERLOAD eq 0 }">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.OVERLOAD}','OVERLOAD'); return false;">${element.OVERLOAD}</a></td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											 </c:if> 
                                        </c:if>  <!-- SUB DIVISION ENDS -->
                                        
                                        
                                        
                                        
                                        <!-- SECTION STARTS -->
									    <c:if test="${activeRadio eq 'section'}">
                                            <c:if test="${element.CIRCLE_NAME ne 'ZAPEPDCL'}">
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
															<c:when test="${element.TOT_DTR eq null or element.TOT_DTR eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.TOT_DTR}','TOT_DTR'); return false;">${element.TOT_DTR}</a></td>
															</c:otherwise>
													    </c:choose>	
															
														
														<c:choose>
															<c:when test="${element.LOW_VOLTAGE eq null or element.LOW_VOLTAGE eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.LOW_VOLTAGE}','LOW_VOLTAGE'); return false;">${element.LOW_VOLTAGE}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.UNBALANCED eq null or element.UNBALANCED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.UNBALANCED}','UNBALANCED'); return false;">${element.UNBALANCED}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.OVERLOAD eq null or element.OVERLOAD eq 0 }">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadDtrAnalysisReportDetails('${activeRadio}','${element.CIRCLE_ID}','${element.DIVISION_ID}','${element.SUBDIV_ID}','${element.SECTION_ID}','${element.OVERLOAD}','OVERLOAD'); return false;">${element.OVERLOAD}</a></td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											</c:if>  
                                        </c:if>  <!-- SECTION ENDS -->
                                        
                                        
                                        
                                        <!-- ERO STARTS -->
									    <c:if test="${activeRadio eq 'ero'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'ZAPEPDCL'}">
                                                       <c:choose>
                                                       
													       <c:when test="${element.DTR_LOCATION eq 'zCIRCLE_TOT'}">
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
															<c:when test="${element.DTR_LOCATION eq 'zCIRCLE_TOT'}">  
															      
															</c:when>
															<c:otherwise>
															     <td style="text-align: left;">${element.CIRCLE_NAME}</td>
															</c:otherwise>
													    </c:choose> 
													    
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    
<%-- 														<c:choose>
															<c:when test="${element.DTR_LOCATION eq 'zCIRCLE_TOT'}">
															    <td style="text-align: left;">${element.DTR_LOCATION}</td>
															</c:when>
															<c:otherwise>
															   <td style="text-align: left;">${element.DTR_LOCATION}</td>
															</c:otherwise>
													    </c:choose> --%>

														<c:choose>
															<c:when test="${element.TOT_DTR eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.TOT_DTR}</td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.DTR_ITRS eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DTR_ITRS}</td>
															</c:otherwise>
													    </c:choose>	
													       
															
														<c:choose>
															<c:when test="${element.ITR_SEC eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ITR_SEC}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.INTR_CONS eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.INTR_CONS}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.TOTAL_CONS eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.TOTAL_CONS}</td>
															</c:otherwise>
													    </c:choose>	
													    

													   	<c:choose>
															<c:when test="${element.SAIFI eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.SAIFI}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    
													   	<c:choose>
															<c:when test="${element.SAIDI eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.SAIDI}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
														<c:choose>
															<c:when test="${element.CAIDI eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.CAIDI}</td>
															</c:otherwise>
													    </c:choose>	
													    
													   <c:choose>
															<c:when test="${element.CAIFI eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.CAIFI}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    														<c:choose>
															<c:when test="${element.MAIFI eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MAIFI}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    														<c:choose>
															<c:when test="${element.SUPP_HRS eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.SUPP_HRS}</td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											</c:if> 
                                        </c:if>  <!-- DTR ENDS -->
                                        
                                               
                                        <c:if test="${element.CIRCLE_NAME ne 'ZAPEPDCL' }">
                                             
                                               	<c:set var="totTOT_DTR" value="${totTOT_DTR+element.TOT_DTR}"></c:set>
                                               	
												<c:set var="totLOW_VOLTAGE" value="${totLOW_VOLTAGE+element.LOW_VOLTAGE}"></c:set>
												
												<c:set var="totUNBALANCED" value="${totUNBALANCED+element.UNBALANCED}"></c:set>
												
												<c:set var="totOVERLOAD" value="${totOVERLOAD+element.OVERLOAD}"></c:set>
   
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
													    
<%-- 													   <c:choose>
													        <c:when test="${activeColumn eq 'section'}">
															    <th colspan="4" style="text-align: right;background-color: rgba(72, 98, 168);color: #fff;">Total</th>
															</c:when>
															<c:otherwise>
																<th colspan="3" style="text-align: right;background-color: rgba(72, 98, 168);color: #fff;">Total</th>
															</c:otherwise>
													    </c:choose> --%>
													    
<%-- 													    <c:choose>
															<c:when test="${activeColumn eq 'section'}">
															    <th colspan="5" style="text-align: right;background-color: rgba(72, 98, 168);color: #fff;">Total</th>
															</c:when>
															<c:otherwise>
															   <th colspan="3" style="text-align: right;background-color: rgba(72, 98, 168);color: #fff;">Total</th>
															</c:otherwise>
													    </c:choose> --%>
													    

														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totTOT_DTR}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totLOW_VOLTAGE}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totUNBALANCED}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totOVERLOAD}</th>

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
			         <div style="display: flex; justify-content: flex-end; gap: 10px;">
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
          name: `DTR Analysis Report.xlsx`,
          sheet: {
              name: 'DTR Analysis Report'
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
	
	
	function loadDtrAnalysisReportDetails(activeRadio,circleName,divisionName,subDivisionName,sectionName,value,category){

		//alert("# activeRadio:"+activeRadio+" # circleName:"+circleName+" # divisionName:"+divisionName+"#SubDivisionName:"+subDivisionName +" #SectionName:"+sectionName+" #category:"+category);
	      //alert("# circleName:"+circleName+" ---- # divisionName:"+divisionName+" #SUBDIV:"+subDivisionName+" # sectionName:"+sectionName);
	      var myMap = {};
	      
	        var activeRadio = "${activeRadio}";
			var activeRadio2 = "${activeRadio2}";
			
			//alert("#activeRadio:"+activeRadio);
			//alert("#activeRadio2:"+activeRadio2);
			
		    var fromDate = "${fromDate}";//$("#fromDate").val();
			var toDate = "${toDate}";//$("#toDate").val();
			var monYear = "${monYear}";//$("#monYear").val();
			var slotType = "${slotType}";//$("#monYear").val();
			
			//alert("#monYear:"+monYear);
			
			
			if(activeRadio2 == "month"){
               
				//alert("#monYear:");
				myMap["monYear"]=monYear;
				
				
			}else if(activeRadio2 == "duration"){

				//alert("#duration:");

				myMap["fromDate"]=fromDate;
				myMap["toDate"]=toDate;
			} 
			
			
		myMap["circleName"]=circleName;
		myMap["divisionName"]=divisionName;
		myMap["subDivisionName"]=subDivisionName;
		myMap["sectionName"]=sectionName;
		myMap["value"]=value;
		myMap["category"]=category;
		myMap["slotType"]=slotType;
		myMap["activeRadio"]=activeRadio;
		myMap["activeRadio2"]=activeRadio2;
		
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getDtrAnalysisReportSubReport",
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