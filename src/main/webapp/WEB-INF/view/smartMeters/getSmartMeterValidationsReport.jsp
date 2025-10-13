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
														<!-- <th style="width: 5%;" rowspan="2">Sl. No.</th> -->
														 <th style="width:0%;" rowspan="2">Sl. No.</th>
														
														<c:if test="${activeRadio eq 'circle' or activeRadio eq 'division' or activeRadio eq 'ero' }">
														   <!-- <th style="width: 10%;" rowspan="2">Circle Name</th> -->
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
														
														<th style="width:0%;" colspan="2"> Improper MD </th>
														<th style="width:0%;" colspan="2"> Abnormal <br>Consumption </th>
														<th style="width:0%;" colspan="2"> Zero Consumption </th>
														<th style="width:0%;" colspan="3"> MD > SL </th>
														
														 <th style="width:0%;" rowspan="2">Zero <br> Net Meter <br> Export Reading</th> 
                                                         <th style="width:0%;" rowspan="2">KWH <br>Unmatched <br>with<br>TOD KWH</th>
                                                         <th style="width:0%;" rowspan="2">KVAH <br>Unmatched <br>with<br>TOD kVAH</th>
                                                         <th style="width:0%;" rowspan="2">Wrong<br> PF ( -0.8 to 0.8 )</th>
                                                         <th style="width:0%;" rowspan="2">PF > 1</th>
                                                         <th style="width:0%;" rowspan="2">Negative <br>Consumption</th>
                                                         
													</tr>
													
													<tr>
                                                           <th style="width: 0%;">KW</th>
                                                           <th style="width: 0%;">KVA</th>
                                                           
                                                           <th style="width: 0%;">LOW</th>
                                                           <th style="width: 0%;">HIGH (EXCLUDING GBs & LBs)</th>
                                                           
                                                           <th style="width: 0%;">Curr Month</th>
                                                           <th style="width: 0%;">Last 3 Months</th>
                                                           
                                                           <th style="width: 0%;">Curr Month</th>
                                                           <th style="width: 0%;">Last 6 Months</th>
                                                           <th style="width: 0%;">Last 9 Months</th>
            
													</tr>
	
												</thead>
												

													    
												<c:set var="totIMPROPER_MD_KW" value="0"></c:set>
												<c:set var="totIMPROPER_MD_KVA" value="0"></c:set>
												<c:set var="totABNORMAL_LOW_CONSUMPTION" value="0"></c:set>
												<c:set var="totABNORMAL_HIGH_CONSUMPTION" value="0"></c:set>
												<c:set var="totZERO_CONSUMPTION" value="0"></c:set>
												
												<c:set var="totZERO_CONSUMPTION3" value="0"></c:set>
												<c:set var="totMD_GT_SL" value="0"></c:set>
												<c:set var="totMD_GT_SL_LAST6" value="0"></c:set>
												
												<c:set var="totMD_GT_SL_LAST9" value="0"></c:set>
												<c:set var="totNET_METER_EXPORT_READING" value="0"></c:set>
												
												<c:set var="totWH_UNMATCHED_TOD_KWH" value="0"></c:set>
												<c:set var="totKVAH_UNMATCHED_TOD" value="0"></c:set>
												<c:set var="totPF_WRONG" value="0"></c:set>
												<c:set var="totPFGT1" value="0"></c:set>
												<c:set var="totNEG_CONSU" value="0"></c:set>
												
												<tbody>
													<c:forEach items="${resList}" var="element" varStatus="slNo">
												
                                                    
                                         <c:if test="${activeRadio eq 'circle'}">

                                             <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">     
													<tr>
														
														<%-- <td class="index" style="text-align: center;">${slNo.index+1}</td> --%>
														<td class="index" style="text-align: center;"></td>
														
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    
													    <c:choose>
															<c:when test="${element.IMPROPER_MD_KW eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KW}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.IMPROPER_MD_KVA eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KVA}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ABNORMAL_LOW_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_LOW_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.ABNORMAL_HIGH_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_HIGH_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION3 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION3}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST6 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST6}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST9 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST9}</td>
															</c:otherwise>
													    </c:choose>	
													     
													    
													    <c:choose>
															<c:when test="${element.NET_METER_EXPORT_READING eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NET_METER_EXPORT_READING}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.WH_UNMATCHED_TOD_KWH eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.WH_UNMATCHED_TOD_KWH}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.KVAH_UNMATCHED_TOD eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.KVAH_UNMATCHED_TOD}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.PF_WRONG eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PF_WRONG}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.PFGT1 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PFGT1}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.NEG_CONSU eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NEG_CONSU}</td>
															</c:otherwise>
													    </c:choose>

<%-- 					
													    <c:choose>
															<c:when test="${element.BAL_TO_RECONNECT eq null or element.BAL_TO_RECONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_RECONNECT'); return false;">${element.BAL_TO_RECONNECT}</a></td>	
															</c:otherwise>
													    </c:choose>	
													    

													    
													     --%>
													    	
												  </tr>
												  
												    </c:if> 
												   
                                         </c:if> <!-- CIRCLE -->
                                                 
                                                 
                                                 
                                                 
                                                    
                                        <c:if test="${activeRadio eq 'division'}" >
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
															<c:when test="${element.IMPROPER_MD_KW eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KW}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.IMPROPER_MD_KVA eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KVA}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ABNORMAL_LOW_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_LOW_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.ABNORMAL_HIGH_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_HIGH_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION3 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION3}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST6 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST6}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST9 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST9}</td>
															</c:otherwise>
													    </c:choose>	
													     
													    
													    <c:choose>
															<c:when test="${element.NET_METER_EXPORT_READING eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NET_METER_EXPORT_READING}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.WH_UNMATCHED_TOD_KWH eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.WH_UNMATCHED_TOD_KWH}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.KVAH_UNMATCHED_TOD eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.KVAH_UNMATCHED_TOD}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.PF_WRONG eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PF_WRONG}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.PFGT1 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PFGT1}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.NEG_CONSU eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NEG_CONSU}</td>
															</c:otherwise>
													    </c:choose>

													    
															
<%-- 													    <c:choose>
															<c:when test="${element.BAL_TO_RECONNECT eq null or element.BAL_TO_RECONNECT eq 0}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;"><a href="#" style="font-weight: bold;" onclick="loadSmartMeterDcRcDetails('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}','BAL_TO_RECONNECT'); return false;">${element.BAL_TO_RECONNECT}</a></td>	
															</c:otherwise>
													    </c:choose>	> --%>	
													    

	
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
															<c:when test="${element.IMPROPER_MD_KW eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KW}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.IMPROPER_MD_KVA eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KVA}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ABNORMAL_LOW_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_LOW_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.ABNORMAL_HIGH_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_HIGH_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION3 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION3}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST6 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST6}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST9 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST9}</td>
															</c:otherwise>
													    </c:choose>	
													     
													    
													    <c:choose>
															<c:when test="${element.NET_METER_EXPORT_READING eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NET_METER_EXPORT_READING}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.WH_UNMATCHED_TOD_KWH eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.WH_UNMATCHED_TOD_KWH}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.KVAH_UNMATCHED_TOD eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.KVAH_UNMATCHED_TOD}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.PF_WRONG eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PF_WRONG}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.PFGT1 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PFGT1}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.NEG_CONSU eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NEG_CONSU}</td>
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
															<c:when test="${element.IMPROPER_MD_KW eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KW}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.IMPROPER_MD_KVA eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.IMPROPER_MD_KVA}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ABNORMAL_LOW_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_LOW_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.ABNORMAL_HIGH_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ABNORMAL_HIGH_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													     <c:choose>
															<c:when test="${element.ZERO_CONSUMPTION3 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.ZERO_CONSUMPTION3}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST6 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST6}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.MD_GT_SL_LAST9 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.MD_GT_SL_LAST9}</td>
															</c:otherwise>
													    </c:choose>	
													     
													    
													    <c:choose>
															<c:when test="${element.NET_METER_EXPORT_READING eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NET_METER_EXPORT_READING}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.WH_UNMATCHED_TOD_KWH eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.WH_UNMATCHED_TOD_KWH}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    
													    <c:choose>
															<c:when test="${element.KVAH_UNMATCHED_TOD eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.KVAH_UNMATCHED_TOD}</td>
															</c:otherwise>
													    </c:choose>	
													    
													    <c:choose>
															<c:when test="${element.PF_WRONG eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PF_WRONG}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.PFGT1 eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.PFGT1}</td>
															</c:otherwise>
													    </c:choose>
													    
													    <c:choose>
															<c:when test="${element.NEG_CONSU eq null}">
															      <td style="text-align: center;">0</td>
															</c:when>
															<c:otherwise>
																	<td style="text-align: center;">${element.NEG_CONSU}</td>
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
													    </c:choose>	>	
													    
													    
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
                                        
                                        
                                        	<c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
												<c:if test="${ (element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-' )}">

												    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totIMPROPER_MD_KW" value="${totIMPROPER_MD_KW+element.IMPROPER_MD_KW}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
 
                                               </c:if>		
										   </c:if>
												
												
										   <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                                         
                                                   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totIMPROPER_MD_KVA" value="${totIMPROPER_MD_KVA+element.IMPROPER_MD_KVA}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                         
                                               </c:if>		
                                           </c:if>
												
										
										  <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
												
												   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                 <c:set var="totABNORMAL_LOW_CONSUMPTION" value="${totABNORMAL_LOW_CONSUMPTION+element.ABNORMAL_LOW_CONSUMPTION}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>	
										  </c:if>
												
												
										  <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
											   <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											   
											        <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totABNORMAL_HIGH_CONSUMPTION" value="${totABNORMAL_HIGH_CONSUMPTION+element.ABNORMAL_HIGH_CONSUMPTION}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                           </c:if>
                                           
                                           
                                           <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
                                                <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                                
                                                   <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totZERO_CONSUMPTION" value="${totZERO_CONSUMPTION+element.ZERO_CONSUMPTION}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
										   </c:if>
										   
										   
										   <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
											   <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											   
											       <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totZERO_CONSUMPTION3" value="${totZERO_CONSUMPTION3+element.ZERO_CONSUMPTION3}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                            </c:if> 
												
												
											<c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
											    <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
											    
											        <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												               <c:set var="totMD_GT_SL" value="${totMD_GT_SL+element.MD_GT_SL}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                             </c:if>
                                             
                                             
                                             <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
                                               	<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                               	
                                               	    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totMD_GT_SL_LAST6" value="${totMD_GT_SL_LAST6+element.MD_GT_SL_LAST6}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                      
                                               </c:if>
											</c:if>
											
											
											<c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
												<c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
												
												     <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												               <c:set var="totMD_GT_SL_LAST9" value="${totMD_GT_SL_LAST9+element.MD_GT_SL_LAST9}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                                       
                                               </c:if>
                                             </c:if>
                                             
                                             
                                             <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
                                              <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                              
                                                    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totNET_METER_EXPORT_READING" value="${totNET_METER_EXPORT_READING+element.NET_METER_EXPORT_READING}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>   
                                               </c:if>
                                             </c:if>
                                               
                                               
                                             <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
                                               <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                              
                                                    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totWH_UNMATCHED_TOD_KWH" value="${totWH_UNMATCHED_TOD_KWH+element.WH_UNMATCHED_TOD_KWH}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if> 
                                               </c:if>
                                             </c:if>
                                             
                                             
                                             <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
                                              <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                              
                                                    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totKVAH_UNMATCHED_TOD" value="${totKVAH_UNMATCHED_TOD+element.KVAH_UNMATCHED_TOD}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if> 
                                               </c:if>
                                             </c:if>
                                             
                                             
                                             <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
                                               <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                              
                                                    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totPF_WRONG" value="${totPF_WRONG+element.PF_WRONG}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                               </c:if>
                                              </c:if>
                                               
                                               
                                              <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">    
                                               <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                              
                                                    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totPFGT1" value="${totPFGT1+element.PFGT1}"></c:set>
												              </c:if>
												         </c:if>
												    </c:if>
                                               </c:if>
                                             </c:if>
                                             
                                             
                                             <c:if test="${element.CIRCLE_NAME != 'zGRAND_TOT'}">   
                                               <c:if test="${element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                              
                                                    <c:if test="${element.SUBDIV_NAME ne 'zDIVISION_TOTAL'}">
												        <c:if test="${element.SECTION_NAME ne 'zSubdivi_total'}">
												              <c:if test="${element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-' }">
												                <c:set var="totNEG_CONSU" value="${totNEG_CONSU+element.NEG_CONSU}"></c:set>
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
													    
												
														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totIMPROPER_MD_KW}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totIMPROPER_MD_KVA}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totABNORMAL_LOW_CONSUMPTION}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totABNORMAL_HIGH_CONSUMPTION}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totZERO_CONSUMPTION}</th>
														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totZERO_CONSUMPTION3}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totMD_GT_SL}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totMD_GT_SL_LAST6}</th>
													    <th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totMD_GT_SL_LAST9}</th>

													    
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totNET_METER_EXPORT_READING}</th>
														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totWH_UNMATCHED_TOD_KWH}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totKVAH_UNMATCHED_TOD}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totPF_WRONG}</th>
														
														
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totPFGT1}</th>
														<th style="text-align: center;background-color: rgba(72, 98, 168);color: #fff;">${totNEG_CONSU}</th>
													    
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
			}
			}).done(function (response) {
				$("#loaderDiv").css("display", "none");
				$("#tableDivNew").hide();
				$("#tableDivSub").html(response);
			});
	}
	

	</script>

</html>