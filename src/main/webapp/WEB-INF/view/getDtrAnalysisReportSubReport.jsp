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

.spanText{
           color: #031035;
    font-size: 17px;
    padding: 2px;
    font-weight: 700;
}

.spanBC{
            background-color:#e1dede;
}

</style>
</head>
<body>
<div class="table-responsive" >
  			

				<div class="row">
							<div class="col-md-12 listDiv" style="max-height:555px;overflow: auto;text-align: center;">
								<c:choose>
									<c:when test='${not empty resList}'>
								 		<div class="tableResponsiveStyle" style="display: inline-block; width: auto; margin: 0 auto;">
								 		<table  style="overflow: unset;" id="exportTableDtrAnalysisSub">
												<thead class="tbl-header">
													<tr>
														<th style="width: 0%;" rowspan="1">Sl. NO.</th>
													     <th style="width: 0%;" rowspan="1">CIRCLE </th>
													     <th style="width: 0%;" rowspan="1">DIVISION </th>
													       <th style="width: 0%;" rowspan="1">SUB DIVISION</th>
													        <th style="width: 0%;" rowspan="1">SECTION</th>
													          
													          
													    <c:choose> 
														    <c:when test="${category eq 'TOT_DTR'}"> 
 															      <th style="width: 0%;" rowspan="1">DTR Id</th>
													              <th style="width: 0%;" rowspan="1">DTR Location</th>
													              <th style="width: 0%;" rowspan="1">Capacity</th>
 															</c:when> 
 															
 															<c:when test="${category eq 'LOW_VOLTAGE'}"> 
 															      <th style="width: 0%;" rowspan="1">DTR Id</th>
													              <th style="width: 0%;" rowspan="1">DTR Location</th>
													              <th style="width: 0%;" rowspan="1">Capacity</th>
													              <th style="width: 0%;" rowspan="1">Total Slots</th>
 															</c:when> 
 															
 															<c:when test="${category eq 'UNBALANCED'}"> 
 															      <th style="width: 0%;" rowspan="1">DTR Structure Code</th>
													              <th style="width: 0%;" rowspan="1">DTR Location</th>
													              <th style="width: 0%;" rowspan="1">Capacity</th>
													              <th style="width: 0%;" rowspan="1">Unbalanced Slots</th>
 															</c:when> 
 															
 															<c:when test="${category eq 'OVERLOAD'}"> 
 															      <th style="width: 0%;" rowspan="1">DTR Structure Code</th>
													              <th style="width: 0%;" rowspan="1">DTR Location</th>
													              <th style="width: 0%;" rowspan="1">Capacity</th>
													              <th style="width: 0%;" rowspan="1">Overloaded Slots</th>
 															</c:when> 
 															
 															<c:otherwise>										              
 															</c:otherwise> 
 													    </c:choose>
 													    
													</tr>
												</thead>

									   <tbody>
										<c:forEach items="${resList}" var="element" varStatus="slNo">
												
                                                    
                                         <c:if test="${activeRadio eq 'circle'}">
                                                                                                   
												<tr>
													   <td class="" style="text-align: center;">${slNo.index+1}</td>
                                                       <td style="text-align: left;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: left;">${element.SECTION_NAME}</td>													   
												   		 <c:choose> 
												   		 
														    <c:when test="${category eq 'TOT_DTR' }"> 

													              <td style="text-align: center;">${element.DTR_ID}</td>
													              
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'LOW_VOLTAGE'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              <td style="text-align: center;">${element.SLOTS}</td>
													              
 															</c:when> 
 															
 															
 															<c:when test="${category eq 'UNBALANCED'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'OVERLOAD'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:otherwise>										              
 															</c:otherwise> 
 													    </c:choose>
 													    
												  </tr>
												  <%--  </c:if> --%>
												   
                                         </c:if> <!-- CIRCLE -->
            
                                        <c:if test="${activeRadio eq 'division'}">
                                           <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">

                                                     <td class="" style="text-align: center;">${slNo.index+1}</td>
                                                       <td style="text-align: center;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: center;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: center;">${element.SECTION_NAME}</td>	

												   	<c:choose> 
												   		 
														    <c:when test="${category eq 'TOT_DTR' }"> 

													              <td style="text-align: center;">${element.DTR_ID}</td>
													              
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'LOW_VOLTAGE'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              <td style="text-align: center;">${element.SLOTS}</td>
													              
 															</c:when> 
 															
 															
 															<c:when test="${category eq 'UNBALANCED'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'OVERLOAD'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:otherwise>										              

 															</c:otherwise> 
 													    </c:choose>

												  </tr>
										   </c:if>  
                                        </c:if>  <!-- DIVISON -->
												     
													   
													   
													   
													   
							            <!-- SUB DIVISION STARTS -->
									    <c:if test="${activeRadio eq 'subDivision'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">

													    
                                                 <tr>
													   <td class="" style="text-align: center;">${slNo.index+1}</td>
	                                                   <td style="text-align: center;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: center;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: center;">${element.SECTION_NAME}</td>	

												   		 <c:choose> 
												   		 
														    <c:when test="${category eq 'TOT_DTR' }"> 

													              <td style="text-align: center;">${element.DTR_ID}</td>
													              
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'LOW_VOLTAGE'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              <td style="text-align: center;">${element.SLOTS}</td>
													              
 															</c:when> 
 															
 															
 															<c:when test="${category eq 'UNBALANCED'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'OVERLOAD'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:otherwise>										              

 															</c:otherwise> 
 													    </c:choose>
	
												  </tr>
											 </c:if> 
                                        </c:if>  <!-- SUB DIVISION ENDS -->
                                        
                                        
                                        
                                        
                                        <!-- SECTION STARTS -->
									    <c:if test="${activeRadio eq 'section'}">
                                             <c:if test="${element.CIRCLE_NAME ne 'zGRAND_TOT'}">

													    
                                                <tr>
														<td class="" style="text-align: center;">${slNo.index+1}</td>
													    
                                                       <td style="text-align: center;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: center;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: center;">${element.SECTION_NAME}</td>	

												   		 <c:choose> 
												   		 
														    <c:when test="${category eq 'TOT_DTR' }"> 

													              <td style="text-align: center;">${element.DTR_ID}</td>
													              
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'LOW_VOLTAGE'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.CAPACITY}</td>
													              <td style="text-align: center;">${element.SLOTS}</td>
													              
 															</c:when> 
 															
 															
 															<c:when test="${category eq 'UNBALANCED'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:when test="${category eq 'OVERLOAD'}"> 

											                      <td style="text-align: center;">${element.DTR_ID}</td>
													              <td style="text-align: left;">
													                  <a href="gisMapAERdssLt?dtrcode=${element.DTR_ID}&feederId=0&feeder_name=0&dtrLocation=${element.DTR_LOCATION}&radioVal=JHC&type=lt" target="_blank">
                                                                             ${element.DTR_LOCATION}
                                                                      </a>
													              </td>
													              <td style="text-align: center;">${element.DTR_CAPACITY}</td>
													              <td style="text-align: center;">${element.NOOFSLOTS}</td>
													              
 															</c:when> 
 															
 															<c:otherwise>										              

 															</c:otherwise> 
 													    </c:choose>
													     
															

												  </tr>
											</c:if>  
                                        </c:if>  <!-- SECTION ENDS -->
                                        
													</c:forEach>
												</tbody>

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
                                    <button onclick="goBack()" >Back</button>
                     </div>
			</div>
	</div>
</body>
<script src="assets/js/tableToExcelCustom.js"></script> 
<script type="text/javascript">
	
$(document).ready(function() {
    $('table tr').each(function(index) {
        $(this).css('background-color', index % 2 ? '#f2f2f2' : '#ffffff');
    });
});

$(".dwnExcel").click(function () {
    var table = $("#exportTableDtrAnalysisSub");
   // console.log(table);
    debugger;
    TableToExcel.convert(table[0], {
        name: `DTR Analysis Sub Report.xlsx`,
        sheet: {
            name: 'DTR Analysis Sub Report'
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
			url: base_url+"getSmartMeterComplaintsReport",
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
	
	
	 function goBack(){
         //window.history.back();
		 // window.location.href="smMrtToAeslReport";
		 $("#tableDivSub").html("");
		 $("#tableDivNew").show();
     }

	</script>

</html>