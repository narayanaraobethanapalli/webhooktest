<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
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
    background-color:#b7e1fb;
    color: #000000;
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
														 <th style="width:0%;">Sl. No.</th>
														<c:choose>
															<c:when test="${activeRadio eq 'section'}">
															     <th style="width:0%;">Circle Name</th>
															    	<th style="width:0%;">Division Name</th>
															      <th style="width:0%;">Sub Division Name</th>
															      <th style="width:0%;">Section</th>
															</c:when>
															<c:when test="${activeRadio eq 'subDivision'}">
															     <th style="width:0%;">Circle Name</th>
															    	<th style="width:0%;">Division Name</th>
															      <th style="width:0%;">Sub Division Name</th>
															</c:when>
															<c:when test="${activeRadio eq 'division'}">
															     <th style="width:0%;">Circle Name</th>
															    	<th style="width:0%;">Division Name</th>
															</c:when>
															<c:when test="${activeRadio eq 'ero'}">
															     <th style="width:0%;">Circle Name</th>
															    	<th style="width:0%;">ERO Name</th>
															</c:when>
															<c:when test="${activeRadio eq 'circle'}">
															     <th style="width:0%;">Circle Name</th>
															</c:when>
															<c:otherwise>
															</c:otherwise>
													    </c:choose>
														
														<th style="width:0%;"> No.of Services </th>
														<th style="width:0%;"> Total Consumption </th>
														<th style="width:0%;"> Day Consumption<br>(00:00 - 08:00) & (20:00 - 24:00) </th>
														<th style="width:0%;"> Total Demand </th>
														<th style="width:0%;"> Revenue Impact <br> Against Day Consumption</th>
														<th style="width:0%;"> (%) Revenue Impact </th>

													</tr>
											
												</thead>
												<tbody>
													<c:forEach items="${resList}" var="element" varStatus="slNo">
												
                                          <!--START CIRCLE -->     
                                         <c:if test="${activeRadio eq 'circle'}">
                                         	<c:choose>
                                         	<c:when test="${element.CIRCLE_NAME ne 'ZTOTAL'}">
                                             		<tr>
														<td class="index" style="text-align: center;"></td>
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    <%-- <td style="text-align: center;">${element.TOT_SERVICES}</td> --%>
													    <td style="text-align: center;"><a onclick="loadSmGovtBodiesDataOnClickSCNO('${activeRadio}','${element.CIRCLE_NAME}','','','','')" style="cursor: pointer;color: blue;" >${element.TOT_SERVICES}</a></td>
													    <td style="text-align: center;">${element.TOTAL_CONSUMPTION}</td>
													    <td style="text-align: center;">${element.CONSUMPTION}</td>
													    <td style="text-align: center;">${element.TOTAL_DEMAND}</td>
													    <td style="text-align: center;">${element.REVENUE_IMPACT}</td>
													    <td style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</td>
													 </tr>
											  </c:when>
											  <c:otherwise>
											  <tr>
											  	<th colspan="2" style="text-align:left;">Grand Total</th>
											  	<th style="text-align: center;">${element.TOT_SERVICES}</th>
											  	<th style="text-align: center;">${element.TOTAL_CONSUMPTION}</th>
											    <th style="text-align: center;">${element.CONSUMPTION}</th>
												<th style="text-align: center;">${element.TOTAL_DEMAND}</th>
												<th style="text-align: center;">${element.REVENUE_IMPACT}</th>
												<th style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</th>
											  </tr>
											  </c:otherwise>
											  </c:choose>
									     </c:if> 
                                         <!-- END CIRCLE -->
                                                 
                                          <!-- START DIVISION -->         
                                         <c:if test="${activeRadio eq 'division'}">
                                         	<c:choose>
                                         	<c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.DIVISION_NAME ne '-'}">
                                             		<tr>
														<td class="index" style="text-align: center;"></td>
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <%-- <td style="text-align: center;">${element.TOT_SERVICES}</td> --%>
													    <td style="text-align: center;"><a onclick="loadSmGovtBodiesDataOnClickSCNO('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','','','')" style="cursor: pointer;color: blue;" >${element.TOT_SERVICES}</a></td>
													    <td style="text-align: center;">${element.TOTAL_CONSUMPTION}</td>
													    <td style="text-align: center;">${element.CONSUMPTION}</td>
													    <td style="text-align: center;">${element.TOTAL_DEMAND}</td>
													    <td style="text-align: center;">${element.REVENUE_IMPACT}</td>
													    <td style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</td>
													 </tr>
											  </c:when>
											  <c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
											  <tr style="background-color:lightgray; color:black;">
													<td colspan="3" style="text-align:left;font-weight:900;color:black;">${element.CIRCLE_NAME} - CIRCLE &nbsp; TOTAL</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOT_SERVICES}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_DEMAND}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REVENUE_IMPACT}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REV_IMPACT_PERCENTAGE}</td>
											  </tr>			         
                                              </c:when>
											  <c:otherwise>
											  <tr>
											  	<th colspan="3" style="text-align:left;">Grand Total</th>
											  	<th style="text-align: center;">${element.TOT_SERVICES}</th>
											  	<th style="text-align: center;">${element.TOTAL_CONSUMPTION}</th>
											    <th style="text-align: center;">${element.CONSUMPTION}</th>
												<th style="text-align: center;">${element.TOTAL_DEMAND}</th>
												<th style="text-align: center;">${element.REVENUE_IMPACT}</th>
												<th style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</th>
											  </tr>
											  </c:otherwise>
											  </c:choose>
									     </c:if> 
                                        <!-- END DIVISION -->   
                                        
                                          <!-- START ERO -->         
                                         <c:if test="${activeRadio eq 'ero'}">
                                         	<c:choose>
                                         	<c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.ERO_NAME ne 'zCIRCLE_TOT' and element.ERO_NAME ne '-'}">
                                             		<tr>
														<td class="index" style="text-align: center;"></td>
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    <td style="text-align: left;">${element.ERO_NAME}</td>
													    <%-- <td style="text-align: center;">${element.TOT_SERVICES}</td> --%>
													    <td style="text-align: center;"><a onclick="loadSmGovtBodiesDataOnClickSCNO('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','${element.ERO_NAME}')" style="cursor: pointer;color: blue;" >${element.TOT_SERVICES}</a></td>
													    <td style="text-align: center;">${element.TOTAL_CONSUMPTION}</td>
													    <td style="text-align: center;">${element.CONSUMPTION}</td>
													    <td style="text-align: center;">${element.TOTAL_DEMAND}</td>
													    <td style="text-align: center;">${element.REVENUE_IMPACT}</td>
													    <td style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</td>
													 </tr>
											  </c:when>
											  <c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.ERO_NAME eq 'zCIRCLE_TOT'}">
											  <tr style="background-color:lightgray; color:black;">
													<td colspan="3" style="text-align:left;font-weight:900;color:black;">${element.CIRCLE_NAME} - CIRCLE &nbsp; TOTAL</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOT_SERVICES}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_DEMAND}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REVENUE_IMPACT}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REV_IMPACT_PERCENTAGE}</td>
											  </tr>			         
                                              </c:when>
											  <c:otherwise>
											  <tr>
											  	<th colspan="3" style="text-align:left;">Grand Total</th>
											  	<th style="text-align: center;">${element.TOT_SERVICES}</th>
											  	<th style="text-align: center;">${element.TOTAL_CONSUMPTION}</th>
											    <th style="text-align: center;">${element.CONSUMPTION}</th>
												<th style="text-align: center;">${element.TOTAL_DEMAND}</th>
												<th style="text-align: center;">${element.REVENUE_IMPACT}</th>
												<th style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</th>
											  </tr>
											  </c:otherwise>
											  </c:choose>
									     </c:if> 
                                        <!-- END ERO -->    
                                        
                                         <!-- START SUB DIVISION -->         
                                         <c:if test="${activeRadio eq 'subDivision'}">
                                         	<c:choose>
                                         	<c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.SUBDIV_NAME ne 'zDIVISION_TOTAL' and element.SUBDIV_NAME ne '-' and element.DIVISION_NAME ne '-'}">
                                             		<tr>
														<td class="index" style="text-align: center;"></td>
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <%-- <td style="text-align: center;">${element.TOT_SERVICES}</td> --%>
													    <td style="text-align: center;"><a onclick="loadSmGovtBodiesDataOnClickSCNO('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','','')" style="cursor: pointer;color: blue;" >${element.TOT_SERVICES}</a></td>
													    <td style="text-align: center;">${element.TOTAL_CONSUMPTION}</td>
													    <td style="text-align: center;">${element.CONSUMPTION}</td>
													    <td style="text-align: center;">${element.TOTAL_DEMAND}</td>
													    <td style="text-align: center;">${element.REVENUE_IMPACT}</td>
													    <td style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</td>
													 </tr>
											  </c:when>
											  <c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
											  <tr style="background-color:lightgray; color:black;">
													<td colspan="4" style="text-align:left;font-weight:900;color:black;">${element.DIVISION_NAME} - DIVISION &nbsp; TOTAL</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOT_SERVICES}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_DEMAND}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REVENUE_IMPACT}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REV_IMPACT_PERCENTAGE}</td>
											  </tr>			         
                                              </c:when>
											  <c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
											  <tr style="background-color:lightgray; color:black;">
													<td colspan="4" style="text-align:left;font-weight:900;color:black;">${element.CIRCLE_NAME} - CIRCLE &nbsp; TOTAL</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOT_SERVICES}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_DEMAND}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REVENUE_IMPACT}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REV_IMPACT_PERCENTAGE}</td>
											  </tr>			         
                                              </c:when>
											  <c:otherwise>
											  <tr>
											  	<th colspan="4" style="text-align:left;">Grand Total</th>
											  	<th style="text-align: center;">${element.TOT_SERVICES}</th>
											  	<th style="text-align: center;">${element.TOTAL_CONSUMPTION}</th>
											    <th style="text-align: center;">${element.CONSUMPTION}</th>
												<th style="text-align: center;">${element.TOTAL_DEMAND}</th>
												<th style="text-align: center;">${element.REVENUE_IMPACT}</th>
												<th style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</th>
											  </tr>
											  </c:otherwise>
											  </c:choose>
									     </c:if> 
                                        <!-- END SUB DIVISION -->    
                                        
                                        
                                         <!-- START SECTION -->         
                                         <c:if test="${activeRadio eq 'section'}">
                                         	<c:choose>
                                         	<c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.DIVISION_NAME ne 'zCIRCLE_TOT' and element.SUBDIV_NAME ne 'zDIVISION_TOTAL' and element.SECTION_NAME ne 'zSubdivi_total' and element.SECTION_NAME ne '-' and element.SUBDIV_NAME ne '-' and element.DIVISION_NAME ne '-'}">
                                             		<tr>
														<td class="index" style="text-align: center;"></td>
													    <td style="text-align: left;">${element.CIRCLE_NAME}</td>
													    <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: left;">${element.SECTION_NAME}</td>
													   <td style="text-align: center;"><a onclick="loadSmGovtBodiesDataOnClickSCNO('${activeRadio}','${element.CIRCLE_NAME}','${element.DIVISION_NAME}','${element.SUBDIV_NAME}','${element.SECTION_NAME}','')" style="cursor: pointer;color: blue;" >${element.TOT_SERVICES}</a></td>
													    <td style="text-align: center;">${element.TOTAL_CONSUMPTION}</td>
													    <%-- <td style="text-align: center;">${element.CONSUMPTION}</td> --%>
													     <td style="text-align: center;"><a onclick="getSmStreetLightsOrGovtDetails('${type}','${activeRadio}','${monYear}','${element.SECTION_NAME}','${cat}')" style="cursor: pointer;color: blue;" >${element.CONSUMPTION}</a></td>
													    <td style="text-align: center;">${element.TOTAL_DEMAND}</td>
													    <td style="text-align: center;">${element.REVENUE_IMPACT}</td>
													    <td style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</td>
													 </tr>
											  </c:when>
											  <c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.SECTION_NAME eq 'zSubdivi_total'}">
											  <tr style="background-color:lightgray; color:black;">
													<td colspan="5" style="text-align:left;font-weight:900;color:black;">${element.SUBDIV_NAME} - SUB DIVISION &nbsp; TOTAL</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOT_SERVICES}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_DEMAND}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REVENUE_IMPACT}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REV_IMPACT_PERCENTAGE}</td>
											  </tr>			         
                                              </c:when>
											  <c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.SUBDIV_NAME eq 'zDIVISION_TOTAL'}">
											  <tr style="background-color:lightgray; color:black;">
													<td colspan="5" style="text-align:left;font-weight:900;color:black;">${element.DIVISION_NAME} - DIVISION &nbsp; TOTAL</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOT_SERVICES}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_DEMAND}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REVENUE_IMPACT}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REV_IMPACT_PERCENTAGE}</td>
											  </tr>			         
                                              </c:when>
											  <c:when test="${element.CIRCLE_NAME ne 'ZTOTAL' and element.DIVISION_NAME eq 'zCIRCLE_TOT'}">
											  <tr style="background-color:lightgray; color:black;">
													<td colspan="5" style="text-align:left;font-weight:900;color:black;">${element.CIRCLE_NAME} - CIRCLE &nbsp; TOTAL</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOT_SERVICES}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.CONSUMPTION}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.TOTAL_DEMAND}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REVENUE_IMPACT}</td>
													<td style="text-align:center;font-weight:900;color:black;">${element.REV_IMPACT_PERCENTAGE}</td>
											  </tr>			         
                                              </c:when>
											  <c:otherwise>
											  <tr>
											  	<th colspan="5" style="text-align:left;">Grand Total</th>
											  	<th style="text-align: center;">${element.TOT_SERVICES}</th>
											  	<th style="text-align: center;">${element.TOTAL_CONSUMPTION}</th>
											    <th style="text-align: center;">${element.CONSUMPTION}</th>
												<th style="text-align: center;">${element.TOTAL_DEMAND}</th>
												<th style="text-align: center;">${element.REVENUE_IMPACT}</th>
												<th style="text-align: center;">${element.REV_IMPACT_PERCENTAGE}</th>
											  </tr>
											  </c:otherwise>
											  </c:choose>
									     </c:if> 
                                        <!-- END SECTION-->    
                                        
                                        </c:forEach>
                                        </tbody>
                                        	</table>
                                     </div>
									</c:when>
									<c:otherwise>
										<div class="header-text errorMsg">No Details Found.</div>
									</c:otherwise>
								</c:choose>
						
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
        name: 'Smart Meters Govt Services ABS.xlsx',
        sheet: {
            name: 'Smart Meters Govt Services ABS'
        }
    });
 });
	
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
	
	

	function getSmStreetLightsOrGovtDetails(type,activeRadio,monYear,sectionName,cat){
		var myMap = {};
		myMap["activeRadio"]=activeRadio;
		myMap["monYear"]=monYear;
		myMap["circleTxt"]='';
		myMap["divisionTxt"]='';
		myMap["subdivisionTxt"]='';
		myMap["sectionTxt"]=sectionName;
		myMap["eroTxt"]='';
		myMap["type"]=type;
		myMap["cat"]=cat;
		$.ajax({
			type: "POST",
			url: "getSmStreetLightsOrGovtDetails",
			data : JSON.stringify(myMap),
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType: "application/json",
		    processData : false,
			async : true,
			beforeSend: function () {
				$("#loaderDiv").css("display", "block");
				$("#tableDivNew").hide();
			}
			}).done(function (response) {
				$("#loaderDiv").css("display", "none");
				$("#tableDivNew").hide();
				$("#tableDivSub").html(response);
			});
	}
	
	
	function loadSmGovtBodiesDataOnClickSCNO(activeRadio,circleName,divisionName,subDivisionName,sectionName,eroName){

		//	alert("# activeRadio:"+activeRadio+" # circleName:"+circleName+" # divisionName:"+divisionName+"#SubDivisionName:"+subDivisionName +" #SectionName:"+sectionName);
		//alert("# fromDate:"+fromDate+" ---- # toDate:"+toDate);
		
		var monthYear = "${monYear}";
		var myMap = {};
		myMap["activeRadio"]=activeRadio;
		myMap["circleName"]=circleName;
		myMap["divisionName"]=divisionName;
		myMap["subDivisionName"]=subDivisionName;
		myMap["sectionName"]=sectionName;
		myMap["eroName"]=eroName;
		myMap["category"]='G';
		myMap["monthYear"]=monthYear;
		myMap["cat"]="${cat}";
		
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getSmStreetLightsOrGovtDetailsOnClickServiceNo",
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
	
	function getBack(){
		$("#tableDivNew").show();
		$("#tableDivSub").html('');
	}
	

	</script>

</html>