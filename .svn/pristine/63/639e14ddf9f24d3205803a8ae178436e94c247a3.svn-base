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
    
    <div class="table-responsive" style="max-height: none;overflow-x:unset !important;">
  			

				<div class="row">
							<div class="col-md-12 listDiv" style="max-height:655px;overflow: auto;text-align: center;">
								<c:choose>
									<c:when test='${not empty resList}'>
								 		<!-- <table id="meterIssueTbl" class="table table-striped table-bordered custom-Datatable" style="display: none;width: 100%;"> -->
								 		<div style="display: inline-block; width: auto; margin: 0 auto;">
								 		<table  style="overflow: unset;" id="exportTableTotalPrepaidService">
												<thead class="tbl-header">
													<tr>
														<th style="width: 0%;" rowspan="1">S.NO.</th>
													     <th style="width: 0%;" rowspan="1">Circle </th>
													     <th style="width: 0%;" rowspan="1">Division </th>
													     <th style="width: 0%;" rowspan="1">Sub Division</th>  
													     <th style="width: 0%;" rowspan="1">Section</th>  
													      <th style="width: 0%;" rowspan="1"> UKSCNO</th>
													     <th style="width: 0%;" rowspan="1"> SCNO</th>
													      <th style="width: 0%;" rowspan="1">SCCAT</th>
<!--  													     <th style="width: 0%;" rowspan="1">SCDESC</th> -->
 													     <th style="width: 0%;" rowspan="1">Billing Status</th> 					           
													     <th style="width: 0%;" rowspan="1">Premises</th>
													     <th style="width: 0%;" rowspan="1">Ledger Date</th>      
													     <th style="width: 0%;" rowspan="1">KWH RDG</th>
													     <th style="width: 0%;" rowspan="1">KVAH RDG</th>
													      <th style="width: 0%;" rowspan="1">OB</th> 
													      
													       <th style="width: 0%;" rowspan="1">Daily Demand</th> 
													        <th style="width: 0%;" rowspan="1">Monthly Demand</th> 
													         <th style="width: 0%;" rowspan="1">Topup Amount</th> 
													          <th style="width: 0%;" rowspan="1">CB</th> 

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
													     <td style="text-align: center;">${element.UKSCNO}</td> 
													    <td style="text-align: center;">${element.SCNO}</td>
													     <td style="text-align: center;">${element.SCCAT}</td>
<%-- 												        <td style="text-align: left;">${element.SCDESC}</td> --%>
												        <td style="text-align: center;">${element.BILLING_STATUS}</td> 
													    <td style="text-align: center;">${element.PREMISES}</td>
													    <td style="text-align: center;">${element.LEDGER_DATE}</td>
													    <td style="text-align: left;">${element.KWH_RDG}</td>
                                                        <td style="text-align: center;">${element.KVAH_RDG}</td> 
                                                         <td style="text-align: center;">${element.OB}</td> 
                                                         
                                                         <td style="text-align: center;">${element.DAILY_DEMAND}</td> 
                                                         <td style="text-align: center;">${element.MONTHLY_DEMAND}</td> 
                                                         <td style="text-align: center;">${element.TOPUP_AMOUNT}</td> 
                                                         <td style="text-align: center;">${element.CB}</td> 
												    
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
    var table = $("#exportTableTotalPrepaidService");
   // console.log(table);
    debugger;
    TableToExcel.convert(table[0], {
        name: 'Prepaid Daily Ledger Report.xlsx',
        sheet: {
            name: 'Prepaid Daily Ledger Report'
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