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
														<th style="width:0%;" rowspan="1"> No. Of DTR Interruptions </th>
														<th style="width:0%;" rowspan="1"> Interruption Duration </th>
														<th style="width:0%;" rowspan="1"> Interruption Consumers </th>
														<th style="width:0%;" rowspan="1"> Total Consumers </th>
														<th style="width:0%;" rowspan="1"> SAIFI (Nos.) </th>
														<th style="width:0%;" rowspan="1"> SAIDI (HH:MM:SS) </th>
														<th style="width:0%;" rowspan="1"> CAIDI (HH:MM:SS) </th>
														<th style="width:0%;" rowspan="1"> CAIFI (Nos.) </th>
														<th style="width:0%;" rowspan="1"> MAIFI (Nos.) </th>
														<th style="width:0%;" rowspan="1"> Avg. Supply Hours (HH:MM:SS) </th>

													</tr>
													

	
												</thead>
												<c:set var="totTOT_DTR" value="0"></c:set>
												<c:set var="totDTR_ITRS" value="0"></c:set>
												<c:set var="totITR_SEC" value="0"></c:set>
												<c:set var="totINTR_CONS" value="0"></c:set>
												<c:set var="totTOTAL_CONS" value="0"></c:set>
												
												<c:set var="totSAIFI" value="0"></c:set>
												<c:set var="totSAIDI" value="0"></c:set>
												<c:set var="totCAIDI" value="0"></c:set>
												
												<c:set var="totCAIFI" value="0"></c:set>
												<c:set var="totMAIFI" value="0"></c:set>
												<c:set var="totMAIFI" value="0"></c:set> 
												<c:set var="totSUPP_HRS" value="0"></c:set>
												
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
															<c:when test="${element.SUB_DIVISION_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															    
															</c:when>
															<c:otherwise>
															   <td style="text-align: left;">${element.SUB_DIVISION_NAME}</td>
															</c:otherwise>
													    </c:choose>

													    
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
															<c:when test="${element.SUB_DIVISION_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">  
															      
															</c:when>
															<c:otherwise>
															     <td style="text-align: left;">${element.SUB_DIVISION_NAME}</td>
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
                                        
                                        
                                        	
<%-- 												<c:if test="${ (element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-' )}">
												    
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
                                                      
                                               </c:if> --%>
                                               
                                        <c:if test="${element.CIRCLE_NAME ne 'ZAPEPDCL' }">
                                             
                                               	<c:set var="totTOT_DTR" value="${totTOT_DTR+element.TOT_DTR}"></c:set>
                                               	
												<c:set var="totDTR_ITRS" value="${totDTR_ITRS+element.DTR_ITRS}"></c:set>
												
												<c:set var="totITR_SEC" value="${totITR_SEC+element.ITR_SEC}"></c:set>
												
												<c:set var="totINTR_CONS" value="${totINTR_CONS+element.INTR_CONS}"></c:set>
												
												<c:set var="totTOTAL_CONS" value="${totTOTAL_CONS+element.TOTAL_CONS}"></c:set>
												
												<c:set var="totSAIFI" value="${totSAIFI+element.SAIFI}"></c:set>
												
												<%-- <c:set var="totSAIDI" value="${totSAIDI+element.SAIDI}"></c:set>
												
												<c:set var="totCAIDI" value="${totCAIDI+element.CAIDI}"></c:set> --%>
												
												<c:set var="totCAIFI" value="${totCAIFI+element.CAIFI}"></c:set>
												
												<c:set var="totMAIFI" value="${totMAIFI+element.MAIFI}"></c:set>
												
												<%-- <c:set var="totSUPP_HRS" value="${totSUPP_HRS+element.SUPP_HRS}"></c:set> --%>
                                               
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
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totDTR_ITRS}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totITR_SEC}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totINTR_CONS}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totTOTAL_CONS}</th>
														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totSAIFI}</th>
														<th id="thSaidiId" style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totSAIDI}</th>
														<th id="thCaidiId" style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totCAIDI}</th>
														<th  style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totCAIFI}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totMAIFI}</th>
														<th id="thAshId" style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totSUPP_HRS}</th>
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
          name: `DTR SAIDI SAIFI REPORT.xlsx`,
          sheet: {
              name: 'DTR SAIDI SAIFI REPORT'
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
	
	<script>
	
   $(function(){

    var totalSeconds = 0;
    var totalSaidiSeconds = 0;
    var totalCaidiSeconds = 0;
    var totalCaifiSeconds = 0;
    var totalAshSeconds = 0;
    
    var dataArray = [{"col":"8","colName":"SAIDI","colTotId":"thSaidiId"},{"col":"9","colName":"CAIDI","colTotId":"thCaidiId"},{"col":"12","colName":"ASH","colTotId":"thAshId"}];
    for(var i=0; i<dataArray.length; i++){
    	var colIndex = dataArray[i].col;
        $("#exportTable tr").each(function(){
            //let timeStr = $(this).find("td:eq(8)").text().trim(); // 5th column (index starts at 0)
            var timeStr = $(this).find("td").eq(colIndex).text().trim();
            //console.log("@ timeStr :"+timeStr);
            if(timeStr){
                var parts = timeStr.split(":"); // [hh, mm, ss]
                var h = parseInt(parts[0], 10);
                var m = parseInt(parts[1], 10);
                var s = parseInt(parts[2], 10);
                totalSeconds += (h * 3600) + (m * 60) + s;
            }
        });
        //console.log("@ totalSeconds :"+totalSeconds);
        
        // Convert back to HH:mm:ss
        var hours = Math.floor(totalSeconds / 3600);
        var minutes = Math.floor((totalSeconds % 3600) / 60);
        var seconds = totalSeconds % 60;

        // Format with leading zeros
        function pad(n){ return n < 10 ? "0" + n : n; }
        var totalTime = pad(hours) + ":" + pad(minutes) + ":" + pad(seconds);
        
        if(colIndex == "8"){
        	totalSaidiSeconds = totalTime;
        	totalTime = 0;
        	//console.log("@ totalSaidiSeconds :"+totalSaidiSeconds);
        	
        }else if(colIndex == "9"){
        	totalCaidiSeconds = totalTime;
        	totalTime = 0;
        	//console.log("@ totalCaidiSeconds :"+totalCaidiSeconds);
        	
        }else if(colIndex == "10"){
        	totalCaifiSeconds = totalTime;
        	totalTime = 0;
        	//console.log("@ totalCaifiSeconds :"+totalCaifiSeconds);

        }else if(colIndex == "12"){
        	totalAshSeconds = totalTime;
        	totalTime = 0;
        	//console.log("@ totalAshSeconds :"+totalAshSeconds);
        }
 
    }//loop
    
    $("#thSaidiId").text(totalSaidiSeconds);
    $("#thCaidiId").text(totalCaidiSeconds);
    //$("#thCaifiId").text(totalCaifiSeconds);
    $("#thAshId").text(totalAshSeconds);

});
</script>

</html>