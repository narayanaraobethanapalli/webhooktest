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
    
    <div class="table-responsive" style="max-height: none;">
  			

				<div class="row">
							<div class="col-md-12 listDiv" style="max-height:655px;overflow: auto;text-align: center;">
								<c:choose>
									<c:when test='${not empty resList}'>
								 		<!-- <table id="meterIssueTbl" class="table table-striped table-bordered custom-Datatable" style="display: none;width: 100%;"> -->
								 		<div style="display: inline-block; width: auto; margin: 0 auto;">
								 		<table  style="overflow: unset;" id="exportTable">
												<thead class="tbl-header">
													<tr>
														<th style="width: 0%;" rowspan="1">S.NO.</th>
													     <th style="width: 0%;" rowspan="1">Circle </th>
													     <th style="width: 0%;" rowspan="1">Division </th>
													     <th style="width: 0%;" rowspan="1">Sub Division</th>  
													     <th style="width: 0%;" rowspan="1">Section</th>  
													     <th style="width: 0%;" rowspan="1"> SCNO</th>
 													     <th style="width: 0%;" rowspan="1">Name</th>      
													     <!-- <th style="width: 0%;" rowspan="1">OFFICE ID</th> -->
													     <th style="width: 0%;" rowspan="1">Meter No</th>
													     <th style="width: 0%;" rowspan="1">Phase</th>      
													     <th style="width: 0%;" rowspan="1">Install Date</th>
													     <th style="width: 0%;" rowspan="1">L3_Approval_Date</th>
													     <!-- <th style="width: 0%;" rowspan="1">PREV MTH DT</th>  -->
													      <!-- <th style="width: 0%;" rowspan="1">PRES MTH DT</th>  -->
													       <th style="width: 0%;" rowspan="1">Total Negative Servics</th> 
													        <th style="width: 0%;" rowspan="1">Negative Consumption</th> 
													         <th style="width: 0%;" rowspan="1">Positive Consumption</th> 
													          <th style="width: 0%;" rowspan="1">Cumulative Consumption</th>
													</tr>
												</thead>
												
												<tbody>
													<c:forEach items="${resList}" var="element" varStatus="slNo">
													  <tr>
													    <td class="" style="text-align: center;">${slNo.index+1}</td>													    			
                                                        <td style="text-align: left;">${element.CIRCLE_NAME}</td>
                                                        <td style="text-align: left;">${element.DIVISION_NAME}</td>
													    <td style="text-align: left;">${element.SUBDIV_NAME}</td>
													    <td style="text-align: left;">${element.SECTION_NAME}</td>	 
													    <td style="text-align: center;">${element.SCNO}</td>
												        <td style="text-align: center;">${element.NAME}</td>
													   <%--  <td style="text-align: left;">${element.OFFICE_ID}</td> --%>
													    <td style="text-align: center;">${element.MSN}</td>
													    <td style="text-align: left;">${element.PHASE}</td>
													    <td style="text-align: center;">${element.INST_DT}</td>
													     <td style="text-align: center;">${element.L3_APPROVE_DT}</td>
													      <%-- <td style="text-align: left;">${element.PREV_MTH_DT}</td>  --%>
                                                           <%--  <td style="text-align: left;">${element.PRES_MTH_DT}</td>  --%>
                                                             <td style="text-align: left;">${element.TOT_NEGTIVE}</td> 
                                                              <td style="text-align: left;">${element.NEG_CONS}</td> 
                                                               <td style="text-align: left;">${element.POST_CONS}</td> 
                                                                <td style="text-align: left;">${element.TOT_CONS}</td> 													    
												      </tr>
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
                     </div>
			</div>
	</div>
    
</body>
<!-- <script src="assets/js/tableToExcelCustom.js"></script>  -->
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
        name: 'SM - Daily Consumption Negative.xlsx',
        sheet: {
            name: 'SM - Daily Consumption Negative'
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