'<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<%-- <jsp:include page="../pluginsForTemplate.jsp" />
<jsp:include page="../pluginsForCommon.jsp" />
<jsp:include page="../pluginsForDataTable.jsp" /> --%>
<%-- <jsp:include page="../pluginsForDatePicker.jsp" /> --%>
<script src="assets/sm/js/jquery.table2excel.js"></script>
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


				<div class="row">
							<div class="col-md-12 listDiv" style="max-height: 555px;overflow: auto;text-align: center;">
								<c:choose>
									<c:when test='${not empty resList}'>
								 		<!-- <table id="meterIssueTbl" class="table table-striped table-bordered custom-Datatable" style="display: none;width: 100%;"> -->
								 	 <div class="tableResponsiveStyle" style="display: inline-block; width: auto; margin: 0 auto;">
								 		<table   id="exportTable">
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
																	
													    <th style="width: 5%;" rowspan="2">INSTALLED</th>	
													    				
														<th style="width: 10%;" colspan="3">APPROVALS</th>	
														<th style="width: 10%;" colspan="1">PENDING</th>	

														<th style="width: 5%;" rowspan="2">CHECK MEASURED</th>
													</tr>
													
													<tr>														
														<th style="width: 5%;" rowspan="1">L1 ( Contractor )</th>
														<th style="width: 5%;" rowspan="1">L2 ( Supervisor )</th>
														<th style="width: 5%;" rowspan="1">L3 ( Dy EE )</th>
														<th style="width: 5%;" rowspan="1">L3 ( Dy EE )</th>
													</tr>
	
												</thead>
												
												<c:set var="totTotal" value="0"></c:set>
												<c:set var="totL1" value="0"></c:set>
												<c:set var="totL2" value="0"></c:set>
												<c:set var="totL3" value="0"></c:set>
												<c:set var="totL3_BLC" value="0"></c:set>
												<c:set var="totCheckMeasured" value="0"></c:set>


												
							<tbody>
									    <c:forEach items="${resList}" var="element" varStatus="slNo">
												
                                                    
                                         <c:if test="${activeRadio eq 'circle'}">
                                                 
                                              <c:if test="${element.CIRCLE_NAME ne 'ZTOTAL'}">
                                                   
													<tr>
														
														<%-- <td class="index" style="text-align: center;">${slNo.index+1}</td> --%>
														<td class="index" style="text-align: center;"></td>
														
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													     <td style="text-align:center;">${element.TOTAL}</td>
													    
														<c:choose>
															<c:when test="${element.L1 eq null or element.L1 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L1}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L1'); return false;">${element.L1}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.L2 eq null or element.L2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L2}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L2'); return false;">${element.L2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.L3 eq null or element.L3 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3'); return false;">${element.L3}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.L3_BLC eq null or element.L3_BLC eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3_BLC}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3_BLC'); return false;">${element.L3_BLC}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.CHECK_MEASURED eq null or element.CHECK_MEASURED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.CHECK_MEASURED}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','CHECK_MEASURED'); return false;">${element.CHECK_MEASURED}</a></td>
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
													    
													    <td style="text-align:center;">${element.TOTAL}</td>
													    
														<c:choose>
															<c:when test="${element.L1 eq null or element.L1 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L1}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L1'); return false;">${element.L1}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.L2 eq null or element.L2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L2}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L2'); return false;">${element.L2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.L3 eq null or element.L3 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3'); return false;">${element.L3}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.L3_BLC eq null or element.L3_BLC eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3_BLC}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3_BLC'); return false;">${element.L3_BLC}</a></td>
															</c:otherwise>
													    </c:choose>
													    
														<c:choose>
															<c:when test="${element.CHECK_MEASURED eq null or element.CHECK_MEASURED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.CHECK_MEASURED}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','CHECK_MEASURED'); return false;">${element.CHECK_MEASURED}</a></td>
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

                                                        <td style="text-align:center;">${element.TOTAL}</td>
                                                        
														<c:choose>
															<c:when test="${element.L1 eq null or element.L1 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L1}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L1'); return false;">${element.L1}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.L2 eq null or element.L2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L2}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L2'); return false;">${element.L2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.L3 eq null or element.L3 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3'); return false;">${element.L3}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
														
														<c:choose>
															<c:when test="${element.L3_BLC eq null or element.L3_BLC eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3_BLC}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3_BLC'); return false;">${element.L3_BLC}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
														<c:choose>
															<c:when test="${element.CHECK_MEASURED eq null or element.CHECK_MEASURED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.CHECK_MEASURED}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','CHECK_MEASURED'); return false;">${element.CHECK_MEASURED}</a></td>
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
															     <td style="text-align:left;">${element.SUBDIV_NAME}</td>
															</c:otherwise>
													    </c:choose> 
													    
													    
														<c:choose>
															<c:when test="${element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.SECTION_NAME eq 'zSubdivi_total' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															    
															</c:when>
															<c:otherwise>
															   <td style="text-align:left;">${element.SECTION_NAME}</td>
															</c:otherwise>
													    </c:choose>
															
													    <td style="text-align:center;">${element.TOTAL}</td>
													    
														<c:choose>
															<c:when test="${element.L1 eq null or element.L1 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L1}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L1'); return false;">${element.L1}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.L2 eq null or element.L2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L2}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L2'); return false;">${element.L2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.L3 eq null or element.L3 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3'); return false;">${element.L3}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.L3_BLC eq null or element.L3_BLC eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3_BLC}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3_BLC'); return false;">${element.L3_BLC}</a></td>
															</c:otherwise>
													    </c:choose>	
															
														<c:choose>
															<c:when test="${element.CHECK_MEASURED eq null or element.CHECK_MEASURED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.CHECK_MEASURED}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','CHECK_MEASURED'); return false;">${element.CHECK_MEASURED}</a></td>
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
															<c:when test="${element.L1 eq null or element.L1 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L1}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L1'); return false;">${element.L1}</a></td>
															</c:otherwise>
													    </c:choose>	
															
															
														<c:choose>
															<c:when test="${element.L2 eq null or element.L2 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L2}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L2'); return false;">${element.L2}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													   <c:choose>
															<c:when test="${element.L3 eq null or element.L3 eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.L3}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','L3'); return false;">${element.L3}</a></td>
															</c:otherwise>
													    </c:choose>	
													    
															
														<c:choose>
															<c:when test="${element.CHECK_MEASURED eq null or element.CHECK_MEASURED eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:when test="${element.SECTION_NAME eq 'zSubdivi_total' or element.SUBDIV_NAME eq 'zDIVISION_TOTAL' or element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
															      <td style="text-align: center;">${element.CHECK_MEASURED}</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" onclick="loadFdrDtrNewChargeDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','CHECK_MEASURED'); return false;">${element.CHECK_MEASURED}</a></td>
															</c:otherwise>
													    </c:choose>	
	
												  </tr>
											</c:if> 
                                        </c:if>  <!-- ERO ENDS -->
                                        
                                        

											<c:if test="${ (element.CIRCLE_NAME ne 'ZTOTAL' and element.CIRCLE_NAME ne 'zGRAND_TOT' )}">
												<c:if test="${ (element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-' )}">
												    
												    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totTotal" value="${totTotal+element.TOTAL}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
 
                                               </c:if>		
                                            </c:if>
                                            
											
											<c:if test="${ (element.CIRCLE_NAME ne 'ZTOTAL' and element.CIRCLE_NAME ne 'zGRAND_TOT' )}">
												<c:if test="${ (element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-' )}">
												    
												    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totL1" value="${totL1+element.L1}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
 
                                               </c:if>		
                                            </c:if>
												
											<c:if test="${ (element.CIRCLE_NAME ne 'ZTOTAL' and element.CIRCLE_NAME ne 'zGRAND_TOT' )}">
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                                         
                                                   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totL2" value="${totL2+element.L2}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                         
                                               </c:if>	
                                            </c:if>	
                                               
												
										   <c:if test="${ (element.CIRCLE_NAME ne 'ZTOTAL' and element.CIRCLE_NAME ne 'zGRAND_TOT' )}">
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
												
												   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totL3" value="${totL3+element.L3}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>	
										</c:if>
										
										
										
										<c:if test="${ (element.CIRCLE_NAME ne 'ZTOTAL' and element.CIRCLE_NAME ne 'zGRAND_TOT' )}">
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
												
												   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totL3_BLC" value="${totL3_BLC+element.L3_BLC}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>	
										</c:if>
												
												
									    <c:if test="${ (element.CIRCLE_NAME ne 'ZTOTAL' and element.CIRCLE_NAME ne 'zGRAND_TOT' )}">
											   <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											   
											        <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totCheckMeasured" value="${totCheckMeasured+element.CHECK_MEASURED}"></c:set>
												              </c:if>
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
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totL1}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totL2}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totL3}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totL3_BLC}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totCheckMeasured}</th>


												</tr>		
												</tfoot>
											</table>
											</div>
									</c:when>
									<c:otherwise>
										<div class="header-text errorMsg">No Details Found.</div>
									</c:otherwise>
								</c:choose>
							</div>
						</div>
						
			 <div class="row element" style="display: block;">
			         <div style="display: flex; justify-content: flex-end; gap: 10px;">
                                    <button class="dwnExcel" >Download EXCEL Report</button>
                     </div>
			</div> 
	</div>
	<%-- <script src="${pageContext.request.contextPath}/assets/js/tablesort.js"></script> --%>
</body>

<!-- <script src="assets/sm/js/jquery.table2excel.js"></script> -->
<script src="assets/js/tableToExcel.js"></script>
<!-- <script src="https://cdn.jsdelivr.net/npm/table-to-excel@1.1.5/dist/tableToExcel.min.js"></script> -->

<script type="text/javascript">

$(document).ready(function() {
    $('table tr').each(function(index) {
        $(this).css('background-color', index % 2 ? '#f2f2f2' : '#ffffff');
    });
});
	
function downloadXlCirDiv(){
	/* var url='data:application/vnd.ms-excel,' + encodeURIComponent($('#excelTableIdCir').html()) 
    location.href=url
    location.download = 'CGRF_'+selVal+'_Report_'+ Math.floor((Math.random() * 2) + 1) + '.xls';
    return false; */
	// code to generate the Xls report for large no. of records ( more than 500 )	
	 $("#exportTable").table2excel({
	    name:"Worksheet Name",
	    filename:"CSM - HANDING OVER FROM MRT TO AESL"+Math.floor((Math.random() * 2) + 1),//do not include extension
	    fileext:".xls" // file extension
	  });
}

	$(".dwnExcel").click(function () {
	    var table = $("#exportTable");
	   // console.log(table);
	    debugger;
	    TableToExcel.convert(table[0], {
	        name: `DTR INSTALLATION REPORT.xlsx`,
	        sheet: {
	            name: 'DTR INSTALLATION REPORT'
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
	
	
	function loadFdrDtrNewChargeDetails(activeRadio,circleName,divisionName,subDivisionName,sectionName,eroName,category){

		//alert("# activeRadio:"+activeRadio+" # circleName:"+circleName+" # divisionName:"+divisionName+"#SubDivisionName:"+subDivisionName +" #SectionName:"+sectionName+" #category:"+category);
		//alert("# fromDate:"+fromDate+" ---- # toDate:"+toDate);
		
		var myMap = {};
		myMap["activeRadio"]=activeRadio;
		myMap["circleName"]=circleName;
		myMap["divisionName"]=divisionName;
		myMap["subDivisionName"]=subDivisionName;
		myMap["sectionName"]=sectionName;
		myMap["category"]=category;
		myMap["ero"]=eroName;
		
		
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getFdrDtrNewChargeSubReport",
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