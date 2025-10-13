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
           
								<c:choose>
									<c:when test='${not empty resList}'>
								 		<div class="tableResponsiveStyle">
								 		<table  style="overflow: unset;margin: 0 auto;" id="exportTable">
												<thead class="tbl-header">
													<tr>
														 <th style="width:0%;" rowspan="2">Sl. No.</th>
														
														<c:if test="${activeRadio eq 'circle' or activeRadio eq 'division' or activeRadio eq 'ero' }">
														   <th style="width:0%;" rowspan="2">Circle Name</th>
														</c:if>
														
													   <c:choose>
															<c:when test="${activeRadio eq 'division' or activeRadio eq 'subDivision'}">
															    <th style="width:0%;" rowspan="2">Division Name</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													   <c:choose>
															<c:when test="${activeRadio eq 'subDivision' or activeRadio eq 'section' }">
															      <th style="width:0%;" rowspan="2">Sub Division Name</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${activeRadio eq 'section'}">
															      <th style="width:0%;" rowspan="2">Section</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
													    
													    
                                                       	<c:choose>
															<c:when test="${activeRadio eq 'ero'}">
															      <th style="width:0%;" rowspan="2">Ero Name</th>
															</c:when>
															<c:otherwise>
															   
															</c:otherwise>
													    </c:choose>
														
														<th style="width:0%;" colspan="5"> Disconnection </th>
														<th style="width:0%;" colspan="5"> Reconnection </th>
														

													</tr>
													
													<tr>
                                                           <th style="width: 0%;">Triggered</th>
                                                           <th style="width: 0%;">Disconnected</th>
                                                           <th style="width: 0%;">Balance to <br>Disconnect</th>
                                                           <th style="width: 0%;">Complaints <br> Raised</th>
                                                           <th style="width: 0%;">Complaints <br> Closed</th>
            
                                                            <th style="width: 0%;">Triggered</th>
                                                            <th style="width: 0%;">Reconnected</th>
                                                            <th style="width: 0%;">Balance to <br>Reconnect</th>
                                                            <th style="width: 0%;">Complaints <br>Raised</th>
                                                            <th style="width: 0%;">Complaints <br>Closed</th>
													</tr>
	
												</thead>
												<c:set var="totServiceDisconnTriggered" value="0"></c:set>
												<c:set var="totServicesDisconnected" value="0"></c:set>
												<c:set var="totBalanceToDisconnect" value="0"></c:set>
												<c:set var="totDcComplaintsRaised" value="0"></c:set>
												<c:set var="totDcComplaintsClosed" value="0"></c:set>
												
												<c:set var="totReConnectionTriggered" value="0"></c:set>
												<c:set var="totReconnected" value="0"></c:set>
												<c:set var="totBalanceToReconnect" value="0"></c:set>
												
												<c:set var="totRcComplaintsRasied" value="0"></c:set>
												<c:set var="totRcComplaintsClosed" value="0"></c:set>
												
												<tbody>
													<c:forEach items="${resList}" var="element" varStatus="slNo">
												
                                                    
                                         <c:if test="${activeRadio eq 'circle'}">
                                                 
                                              <c:if test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
                                                   
													<tr>
														
														<td class="index" style="text-align: center;"></td>
														
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    

<%-- 													    <c:choose>
															<c:when test="${activeRadio eq 'division'}">
															      <td style="text-align: left;">${element.DIVISION_NAME}</td>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose> --%>
													    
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
															<c:when test="${element.DISCONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.DISCONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.BAL_TO_DISCONNECT eq null or element.BAL_TO_DISCONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_DISCONNECT'); return false;">${element.BAL_TO_DISCONNECT}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.RECONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
													    

													   	<c:choose>
															<c:when test="${element.RECONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
													    <c:choose>
															<c:when test="${element.BAL_TO_RECONNECT eq null or element.BAL_TO_RECONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_RECONNECT'); return false;">${element.BAL_TO_RECONNECT}</a></td>	
															</c:otherwise>
													    </c:choose>	
													    
													    
													   	<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
														<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
													    	
												  </tr>
												  
												   </c:if>
												   
                                         </c:if> <!-- CIRCLE -->
                                                 
                                                 
                                                 
                                                 
                                                    
                                        <c:if test="${activeRadio eq 'division'}" >
                                           <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                                <tr>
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
															<c:when test="${element.DISCONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.DISCONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.BAL_TO_DISCONNECT eq null or element.BAL_TO_DISCONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}"> 
                                                               <td style="text-align: center;">${element.BAL_TO_DISCONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_DISCONNECT'); return false;">${element.BAL_TO_DISCONNECT}</a></td> 
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.RECONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
													    

													   	<c:choose>
															<c:when test="${element.RECONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
													    <c:choose>
															<c:when test="${element.BAL_TO_RECONNECT eq null or element.BAL_TO_RECONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.DIVISION_NAME eq 'zCIRCLE_TOT'}"> 
                                                               <td style="text-align: center;">${element.BAL_TO_RECONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_RECONNECT'); return false;">${element.BAL_TO_RECONNECT}</a></td>	
															</c:otherwise>
													    </c:choose>		
													    
													    
													   	<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
														<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
										   </c:if>  
                                        </c:if>  <!-- DIVISON -->
												     
													   
													   
													   
													   
							            <!-- SUB DIVISION STARTS -->
									    <c:if test="${activeRadio eq 'subDivision'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                             <tr>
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
															
<%-- 													    <c:choose>
															<c:when test="${activeColumn eq 'section'}">
															      <td style="text-align: left;">${element.SECTION_NAME}</td>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose> --%>
													    
<%-- 													   <c:choose>
													    <c:when test="${activeColumn eq 'ero'}">
															      <td style="text-align: left;">${element.ERO_NAME}</td>
															</c:when>
															<c:otherwise>
															       
															</c:otherwise>
													    </c:choose> --%>
													    
														<c:choose>
															<c:when test="${element.DISCONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.DISCONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.BAL_TO_DISCONNECT eq null or element.BAL_TO_DISCONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															      <td style="text-align: center;">${element.BAL_TO_DISCONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_DISCONNECT'); return false;">${element.BAL_TO_DISCONNECT}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.RECONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
													    

													   	<c:choose>
															<c:when test="${element.RECONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
													    <c:choose>
															<c:when test="${element.BAL_TO_RECONNECT eq null or element.BAL_TO_RECONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															      <td style="text-align: center;">${element.BAL_TO_RECONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_RECONNECT'); return false;">${element.BAL_TO_RECONNECT}</a></td>	
															</c:otherwise>
													    </c:choose>	
													    
													    
													   	<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
														<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											 </c:if> 
                                        </c:if>  <!-- SUB DIVISION ENDS -->
                                        
                                        
                                        
                                        
                                        <!-- SECTION STARTS -->
									    <c:if test="${activeRadio eq 'section'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                             <tr>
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
															
<%-- 													    <c:choose>
															<c:when test="${activeColumn eq 'section'}">
															      <td style="text-align: left;">${element.SECTION_NAME}</td>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose> --%>
													    
<%-- 													   <c:choose>
													    <c:when test="${activeColumn eq 'ero'}">
															      <td style="text-align: left;">${element.ERO_NAME}</td>
															</c:when>
															<c:otherwise>
															       
															</c:otherwise>
													    </c:choose> --%>
													    
														<c:choose>
															<c:when test="${element.DISCONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.DISCONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.BAL_TO_DISCONNECT eq null or element.BAL_TO_DISCONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															      <td style="text-align: center;">${element.BAL_TO_DISCONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_DISCONNECT'); return false;">${element.BAL_TO_DISCONNECT}</a></td>
															</c:otherwise>
													    </c:choose>		
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.RECONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
													    

													   	<c:choose>
															<c:when test="${element.RECONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
													    <c:choose>
															<c:when test="${element.BAL_TO_RECONNECT eq null or element.BAL_TO_RECONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															      <td style="text-align: center;">${element.BAL_TO_RECONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_RECONNECT'); return false;">${element.BAL_TO_RECONNECT}</a></td>	
															</c:otherwise>
													    </c:choose>		
													    
													    
													   	<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
														<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											</c:if>  
                                        </c:if>  <!-- SECTION ENDS -->
                                        
                                        
                                        
                                        <!-- ERO STARTS -->
									    <c:if test="${activeRadio eq 'ero'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">
                                                <tr>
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

<%-- 													   <c:choose>
													    <c:when test="${activeColumn eq 'ero'}">
															      <td style="text-align: left;">${element.ERO_NAME}</td>
															</c:when>
															<c:otherwise>
															       
															</c:otherwise>
													    </c:choose> --%>
													    
														<c:choose>
															<c:when test="${element.DISCONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.DISCONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.BAL_TO_DISCONNECT eq null or element.BAL_TO_DISCONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.ERO_NAME eq 'zCIRCLE_TOT'}">  
															       <td style="text-align: center;">${element.BAL_TO_DISCONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_DISCONNECT'); return false;">${element.BAL_TO_DISCONNECT}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.DISCONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.DISCONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
															
													   	<c:choose>
															<c:when test="${element.RECONNECTION_TRIGGERED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTION_TRIGGERED}</td>
															</c:otherwise>
													    </c:choose>	
													    

													   	<c:choose>
															<c:when test="${element.RECONNECTED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECTED}</td>
															</c:otherwise>
													    </c:choose>	
													    
															
													    <c:choose>
															<c:when test="${element.BAL_TO_RECONNECT eq null or element.BAL_TO_RECONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.ERO_NAME eq 'zCIRCLE_TOT'}">  
															       <td style="text-align: center;">${element.BAL_TO_RECONNECT}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_RECONNECT'); return false;">${element.BAL_TO_RECONNECT}</a></td>	
															</c:otherwise>
													    </c:choose>	
													    
													    
													   	<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_RAISED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_RAISED}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
														<c:choose>
															<c:when test="${element.RECONNECT_COMPLAINT_CLOSED eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.RECONNECT_COMPLAINT_CLOSED}</td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											</c:if> 
                                        </c:if>  <!-- ERO ENDS -->
                                        
                                        
                                        	
												<c:if test="${ (element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-' )}">
												    
												    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totServiceDisconnTriggered" value="${totServiceDisconnTriggered+element.DISCONNECTION_TRIGGERED}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
 
                                               </c:if>		
												
												
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                                         
                                                   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totServicesDisconnected" value="${totServicesDisconnected+element.DISCONNECTED}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                         
                                               </c:if>		
                                               
												
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
												
												   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totBalanceToDisconnect" value="${totBalanceToDisconnect+element.BAL_TO_DISCONNECT}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>	
												
												
											   <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											   
											        <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totDcComplaintsRaised" value="${totDcComplaintsRaised+element.DISCONNECT_COMPLAINT_RAISED}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                               
                                                <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                                
                                                   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totDcComplaintsClosed" value="${totDcComplaintsClosed+element.DISCONNECT_COMPLAINT_CLOSED}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
												
											   <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											   
											       <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totReConnectionTriggered" value="${totReConnectionTriggered+element.RECONNECTION_TRIGGERED}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                               
												
											    <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											    
											        <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												               <c:set var="totReconnected" value="${totReconnected+element.RECONNECTED}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                               
                                               	<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                               	
                                               	    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totBalanceToReconnect" value="${totBalanceToReconnect+element.BAL_TO_RECONNECT}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                      
                                               </c:if>
												
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
												
												     <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												               <c:set var="totRcComplaintsRasied" value="${totRcComplaintsRasied+element.RECONNECT_COMPLAINT_RAISED}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                               
                                              <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                              
                                                    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totRcComplaintsClosed" value="${totRcComplaintsClosed+element.RECONNECT_COMPLAINT_CLOSED}"></c:set>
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
													    

														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totServiceDisconnTriggered}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totServicesDisconnected}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totBalanceToDisconnect}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totDcComplaintsRaised}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totDcComplaintsClosed}</th>
														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totReConnectionTriggered}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totReconnected}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totBalanceToReconnect}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totRcComplaintsRasied}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totRcComplaintsClosed}</th>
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
          name: `Smart Meters DC RC Details Report.xlsx`,
          sheet: {
              name: 'Smart Meters DC RC Details Report'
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
	
	
	function loadSmartMeterDcRcDetails(activeRadio,circleName,divisionName,subDivisionName,sectionName,eroName,category){

		//alert("# activeRadio:"+activeRadio+" # circleName:"+circleName+" # divisionName:"+divisionName+"#SubDivisionName:"+subDivisionName +" #SectionName:"+sectionName+" #category:"+category);
		//alert("# fromDate:"+fromDate+" ---- # toDate:"+toDate);
		
		var myMap = {};
		myMap["activeRadio"]=activeRadio;
		myMap["circleName"]=circleName;
		myMap["divisionName"]=divisionName;
		myMap["subDivisionName"]=subDivisionName;
		myMap["sectionName"]=sectionName;
		myMap["eroName"]=eroName;
		myMap["category"]=category;
		
		
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getSmartMeterDcRcSubReport",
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