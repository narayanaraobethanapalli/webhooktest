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
								 		<!-- <table id="meterIssueTbl" class="table table-striped table-bordered custom-Datatable" style="display: none;width: 100%;"> -->
								 		<div class="tableResponsiveStyle" style="display: inline-block; width: auto; margin: 0 auto;">
								 		<table  style="overflow: unset;" id="exportTableSR1">
												<thead class="tbl-header">
													<tr>
														<th style="width: 0%;" rowspan="1">Sl. NO.</th>
														

													    
													     <th style="width: 0%;" rowspan="1">CIRCLE </th>
													     <th style="width: 0%;" rowspan="1">DIVISION </th>
													       <th style="width: 0%;" rowspan="1">SUB DIVISION</th>
													        <th style="width: 0%;" rowspan="1">SECTION</th>
													        <th style="width: 10%;" rowspan="1">ERO </th>  
													             <th style="width: 0%;" rowspan="1"> SC NO</th>
													              <th style="width: 0%;" rowspan="1">SC CAT</th>
													              <th style="width: 0%;" rowspan="1">CAT</th>
													               <th style="width: 0%;" rowspan="1">CONTRACTED LOAD</th>
													               <th style="width: 0%;" rowspan="1">LOAD_TYPE</th>
													               <th style="width: 0%;" rowspan="1">PHASE</th>
													               <th style="width: 0%;" rowspan="1">MSN</th>
													                 <th style="width: 0%;" rowspan="1">ORG NAME</th>
													                   <th style="width: 0%;" rowspan="1">DEPT NAME </th>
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
                                                        <td style="text-align: left;">${element.ERO_NAME}</td> 					
													    <td style="text-align: center;">${element.SCNO}</td>
													    <td style="text-align: center;">${element.SCCAT}</td>
													     <td style="text-align: left;">${element.CAT}</td>
													    <td style="text-align: center;">${element.CONTRACTED_LOAD}</td>
													    <td style="text-align: center;">${element.LOAD_TYPE}</td>
													    <td style="text-align: center;">${element.PHASE}</td>
													     <td style="text-align: center;">${element.MSN}</td>
													      <td style="text-align: left;">${element.ORG_NAME}</td>
													       <td style="text-align: left;">${element.DEPT_NAME}</td>
													    
 	
												  </tr>
												  												   
                                         </c:if> <!-- CIRCLE -->
                                         
                                         <c:if test="${activeRadio eq 'division'}">
                                                <tr>
													    
													    <td class="" style="text-align: center;">${slNo.index+1}</td>													    			

                                                       <td style="text-align: left;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: left;">${element.SECTION_NAME}</td>	
                                                       <td style="text-align: left;">${element.ERO_NAME}</td> 					
												   
													    <td style="text-align: center;">${element.SCNO}</td>
													    <td style="text-align: center;">${element.SCCAT}</td>
													     <td style="text-align: left;">${element.CAT}</td>
													    <td style="text-align: center;">${element.CONTRACTED_LOAD}</td>
													    <td style="text-align: center;">${element.LOAD_TYPE}</td>
													    <td style="text-align: center;">${element.PHASE}</td>
													     <td style="text-align: center;">${element.MSN}</td>
													      <td style="text-align: left;">${element.ORG_NAME}</td>
													       <td style="text-align: left;">${element.DEPT_NAME}</td>
													    
 	
												  </tr>
												  												   
                                         </c:if> <!-- DIVISION -->
                                         
                                         <c:if test="${activeRadio eq 'subDivision'}">

												 <tr>	    
													    <td class="" style="text-align: center;">${slNo.index+1}</td>													    			
                                                       <td style="text-align: left;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: left;">${element.SECTION_NAME}</td>	
                                                       <td style="text-align: left;">${element.ERO_NAME}</td> 					
												   
													    <td style="text-align: center;">${element.SCNO}</td>
													    <td style="text-align: center;">${element.SCCAT}</td>
													     <td style="text-align: left;">${element.CAT}</td>
													    <td style="text-align: center;">${element.CONTRACTED_LOAD}</td>
													    <td style="text-align: center;">${element.LOAD_TYPE}</td>
													    <td style="text-align: center;">${element.PHASE}</td>
													     <td style="text-align: center;">${element.MSN}</td>
													      <td style="text-align: left;">${element.ORG_NAME}</td>
													       <td style="text-align: left;">${element.DEPT_NAME}</td>
													    
 	
												  </tr>
												  
												  <%--  </c:if> --%>
												   
                                         </c:if> <!-- SUBDIVISION -->
                                         
                                         <c:if test="${activeRadio eq 'section'}">
                                                <tr>  
													    <td class="" style="text-align: center;">${slNo.index+1}</td>													    			
                                                       <td style="text-align: left;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: left;">${element.SECTION_NAME}</td>	
                                                       <td style="text-align: left;">${element.ERO_NAME}</td> 					
													    <td style="text-align: center;">${element.SCNO}</td>
													    <td style="text-align: center;">${element.SCCAT}</td>
													     <td style="text-align: left;">${element.CAT}</td>
													    <td style="text-align: center;">${element.CONTRACTED_LOAD}</td>
													    <td style="text-align: center;">${element.LOAD_TYPE}</td>
													    <td style="text-align: center;">${element.PHASE}</td>
													     <td style="text-align: center;">${element.MSN}</td>
													      <td style="text-align: left;">${element.ORG_NAME}</td>
													       <td style="text-align: left;">${element.DEPT_NAME}</td>
												  </tr>
												  
												  <%--  </c:if> --%>
												   
                                         </c:if> <!-- SECTION -->
                                         
                                         <c:if test="${activeRadio eq 'ero'}">
                                                 <tr>
													    <td class="" style="text-align: center;">${slNo.index+1}</td>
                                                       <td style="text-align: left;">${element.CIRCLE_NAME}</td>
                                                       <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: left;">${element.SECTION_NAME}</td>	
                                                       <td style="text-align: left;">${element.ERO_NAME}</td> 					
													    <td style="text-align: center;">${element.SCNO}</td>
													    <td style="text-align: center;">${element.SCCAT}</td>
													     <td style="text-align: left;">${element.CAT}</td>
													    <td style="text-align: center;">${element.CONTRACTED_LOAD}</td>
													    <td style="text-align: center;">${element.LOAD_TYPE}</td>
													    <td style="text-align: center;">${element.PHASE}</td>
													     <td style="text-align: center;">${element.MSN}</td>
													      <td style="text-align: left;">${element.ORG_NAME}</td>
													       <td style="text-align: left;">${element.DEPT_NAME}</td>
												  </tr>
												  												   
                                         </c:if> <!-- ERO -->
                                         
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
	<%-- <script src="${pageContext.request.contextPath}/assets/js/tablesort.js"></script> --%>
</body>
<script src="assets/js/tableToExcelCustom.js"></script> 
<script type="text/javascript">
	
$(document).ready(function() {
    $('table tr').each(function(index) {
        $(this).css('background-color', index % 2 ? '#f2f2f2' : '#ffffff');
    });
});

$(".dwnExcel").click(function () {
    var table = $("#exportTableSR1");
   // console.log(table);
    debugger;
    TableToExcel.convert(table[0], {
        name: `Smart Meters Govt Services Sub Report.xlsx`,
        sheet: {
            name: 'Smart Meters Govt Services Sub Report'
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