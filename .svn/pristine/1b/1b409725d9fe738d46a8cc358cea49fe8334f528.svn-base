<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<%-- <jsp:include page="../pluginsForTemplate.jsp" />
<jsp:include page="../pluginsForCommon.jsp" />
<jsp:include page="../pluginsForDataTable.jsp" />
<jsp:include page="../pluginsForDatePicker.jsp" /> --%>

 <jsp:include page="plugins.jsp" />
<style>

table {
	display: block;
	overflow-x: auto;
	white-space: nowrap;
}

form div {
  display: inline !important;
  margin-left: 50px !important; /* Optional: Add spacing between buttons */
}

form label {
  display: inline; /* Or inline-block */
}


.radioClass{
     height:16px; width:16px; 
     vertical-align: middle;
     cursor:pointer;
}

label span{
                margin-left: 10px;
                font-weight: 900;
}

.labelFonts b{
                   /* font-size:12px; */
 }

#borderId{
              background-color: #E7E9EB;
              border-radius: 5px;
              padding: 0.01em 16px;
              margin: 20px 0;
              box-shadow: 0 2px 4px 0 rgba(0, 0, 0, 0.16), 0 2px 10px 0 rgba(0, 0, 0, 0.12) !important;
              text-align:center;
  }
  
</style>
<script>
$(function () {
	getDropDownSelectionsData('CIRCLES');
});
</script>
</head>
<body>

 <div class="position-relative bg-white d-flex p-0">
      
        <!-- Sidebar Start -->
        <div class="sidebar pe-4 pb-3">
            <jsp:include page="sideMenu.jsp" />
        </div>
        <!-- Sidebar End -->


        <!-- Content Start -->
        <div class="content">
            <jsp:include page="header.jsp" />
           
			<div class="card">
				<div class="card-body">
					<h4 class="pageHeading">Prepaid Daily Ledger Report</h4>
		
		<div id="borderId">
		
					<div class="row">
					     <div class="container" style="margin-top: 25px;margin-bottom: 25px;">
  <form>
    <label class="radio-inline">
      <input class="radioClass" type="radio" name="optradio" value="circle"  checked><span>CIRCLE</span>
    </label>
    <label class="radio-inline" style="cursor: pointer;">
      <input  class="radioClass" type="radio" name="optradio" value="division" ><span>DIVISON</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="subDivision" disabled><span>SUB DIVISION</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="section" disabled><span>SECTION</span>
    </label>
    <label class="radio-inline" hidden>
      <input  class="radioClass" type="radio" name="optradio" value="ero" onclick="getDropDownSelectionsData('ERO')" ><span>ERO</span>
    </label>
  </form>
</div>
					</div>
					
				    <div class="row">
							<div class="col-md-2">
								<label class="labelFonts"><b  >Circle</b></label><br>
								<select id="circle" name="circle" style="width: 100%;" onchange="getDropDownSelectionsData('DIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b  >Division</b></label><br>
								<select id="division" name="division" style="width: 100%;" onchange="getDropDownSelectionsData('SUBDIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b  >Sub Division</b></label><br>
								<select id="subdivision" name="subdivision" style="width: 100%;" onchange="getDropDownSelectionsData('SECTIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b >Section</b></label><br>
								<select id="section" name="section" style="width: 100%;" onchange="getDropDownSelectionsData('ERO')">
								<option value="ALL">ALL</option>
								</select>
							</div>
														
							<div class="col-md-2" hidden>
								<label class="labelFonts"><b >ERO</b></label><br>
								<select id="ero" name="ero" style="width: 100%;"  >
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b >Service Number</b></label><br>
								<select id="scnoIds" name="scnoIds" style="width: 100%;"  >
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2 submitBtn">
								<button type="submit" class="btn btn-primary mr-1 cls-submit" onclick="getSearch()">Submit</button>
							</div>
							
				    </div>
			</div>
<%-- 					<div id='loaderDiv' style="display: block; float: center" align="center">
						<img src="${pageContext.request.contextPath}/assets/loaders/ajaxLoaderSmall.gif" />
					</div> --%>
					
					<div id='loaderDiv' style="display: none; float: center;" align="center"><img src="assets/new/img/lg.dual-ring-loader.gif" style="width:150px;"></div>
					
					<div id="tableDivNew">
						<!-- response from ajax -->
					</div>
					
					<div id="tableDivSub">
						<!-- response from ajax -->
					</div>
					
				</div>
			</div>
           
            <!-- Footer Start -->
            <div class="container-fluid pt-4 px-4">
             <jsp:include page="footer.jsp" />
            </div>
            <!-- Footer End -->
        </div>
        <!-- Content End -->


        <!-- Back to Top -->
        <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
    </div>
    
	<script type="text/javascript">
	
	function getDropDownSelectionsData(keyType){
		
		$("#tableDivNew").html("");
		var selVal="";
		var myMap = {};
		if(keyType=='CIRCLES'){
			$('#circle').html('<option value="ALL">ALL</option>');
			$('#division').html('<option value="ALL">ALL</option>');
			$('#subdivision').html('<option value="ALL">ALL</option>');
			$('#section').html('<option value="ALL">ALL</option>');
			$('#ero').html('<option value="ALL">ALL</option>');
			//$('#feeder').html('<option value="ALL">ALL</option>');
			selVal='ALL';
			
		}else if(keyType=='DIVISIONS'){
			$('#division').html('<option value="ALL">ALL</option>');
			$('#subdivision').html('<option value="ALL">ALL</option>');
			$('#section').html('<option value="ALL">ALL</option>');
			$('#substation').html('<option value="ALL">ALL</option>');
			$('#feeder').html('<option value="ALL">ALL</option>');
			selVal=$('#circle').val();
			
		}else if(keyType=='SUBDIVISIONS'){
			$('#subdivision').html('<option value="ALL">ALL</option>');
			$('#section').html('<option value="ALL">ALL</option>');
			$('#substation').html('<option value="ALL">ALL</option>');
			$('#feeder').html('<option value="ALL">ALL</option>');
			selVal=$('#division').val();
		}else if(keyType=='SECTIONS'){
			$('#section').html('<option value="ALL">ALL</option>');
			$('#substation').html('<option value="ALL">ALL</option>');
			$('#feeder').html('<option value="ALL">ALL</option>');
			selVal=$('#subdivision').val();
			
		}else if(keyType=='ERO'){
			$('#ero').html('<option value="ALL">ALL</option>');
			selVal=$('#circle').val();
		}
		
		 var activeRadio = $('input[name="optradio"]:checked').val();
		//alert("@keyType:"+keyType);
		//alert("@selVal:"+selVal);
		//alert("@activeRadio:"+activeRadio);
		
		if(selVal!=''){
		myMap["keyType"]=keyType;
		myMap["selVal"]=selVal;
		myMap["activeRadio"]=activeRadio;
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getOfficeDropDownSelectionsDataWithPrepaidLedgetSCNO",
			data : JSON.stringify(myMap),
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType: "application/json",
		    processData : false,
			async : true,
			beforeSend: function () {
				$("#loaderDiv").css("display", "block");
			}
			}).done(function (response) {
				$("#loaderDiv").css("display", "none");
				if (response == null || response === ''|| response === 'fail'|| response === 'error') {
					return;
				}
				
				var parsed = JSON.parse(response);
				//alert("#parsed:"+parsed.length);
				var jsonArr = parsed[0];
				var jsonArr1 = parsed[1];
				
				//var jsonArr = $.parseJSON(response[0]);
 				//var jsonArr1 = $.parseJSON(response[1]);
				//var jsonArr = response[0];
				//var jsonArr1 = response[1];
				
				console.log("#jsonArr:"+jsonArr);
				console.log("#jsonArr1:"+jsonArr1);
				
				//console.log("#jsonArr1:"+jsonArr1);
				
				var htmlText = '<option value="ALL">ALL</option>';
				$.each(jsonArr, function(i, obj) {
					htmlText += '<option value="'+obj.SEL_ID+'">'+obj.SEL_NAME+'</option>';
				});
				
				$('#divisionId').html(htmlText);
				if(keyType=='CIRCLES'){
					$('#circle').html(htmlText);
				}else if(keyType=='DIVISIONS'){
					$('#division').html(htmlText);
				}else if(keyType=='SUBDIVISIONS'){
					$('#subdivision').html(htmlText);
				}else if(keyType=='SECTIONS'){
					$('#section').html(htmlText);
				}else if(keyType=='ERO'){
					$('#ero').html(htmlText);
				}
				
				var scnoText = '';
				$('#scnoIds').html(scnoText);
				
				var jsonArr1Length = jsonArr1.length;
				//alert("@jsonArr1Length :"+jsonArr1Length);
				
				if(jsonArr1Length == 0){
					scnoText += '<option value="">N/A</option>';
				}else{
					scnoText = '<option value="ALL">ALL</option>';
					$.each(jsonArr1, function(i, obj) {
						scnoText += '<option value="'+obj.SCNO+'">'+obj.SCNO+'</option>';
					});
				}

				$('#scnoIds').html(scnoText);
				
			});
		}
	}
	
	var activeRadio = "circle";
	
	function getSearch(){

		getClear();
		
		var myMap = {};
		
		var circle=$('#circle').val();
		if(circle==''){
			displayCustomAlert("Please Select Circle...");
			return false;
		}
		var division=$('#division').val();
		if(division==''){
			displayCustomAlert("Please Select Division...");
			return false;
		}
		var subdivision=$('#subdivision').val();
		if(subdivision==''){
			displayCustomAlert("Please Select Sub Division...");
			return false;
		}
		var section=$('#section').val();
		if(section==''){
			displayCustomAlert("Please Select Section...");
			return false;
		}
		
        var activeRadio = $('input[name="optradio"]:checked').val();
		var scno=$('#scnoIds').val();
		
 		if(scno ==''){
 			displayCustomAlert("Please Select SCNO...");
 			return false;
 		}else if(scno =='ALL'){
 			scno = $("#scnoIds option:gt(0)").map(function() {
 				 return "'" + $(this).val() + "'";
 			}).get();
 			
 		}		
		myMap["circle"]=circle;
		myMap["division"]=division;
		myMap["subdivision"]=subdivision;
		myMap["section"]=section;
		myMap["activeRadio"]=activeRadio;
		myMap["scno"]=scno;
		
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getPrepaidDailyLedgerReportByScNo",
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

	function getBack(){
		getSearch();
	}
	
	
	$(function(){

		$("#division").prop("disabled",true);
		$("#subdivision").prop("disabled",true);
		$("#section").prop("disabled",true);
		$("#ero").prop("disabled",true);
		
		$("input[type='radio'][name='optradio']").on("click",function(){

			 var selectedVal = $(this).val();
			 
			 if(selectedVal == "circle"){

				   //$('#circle').prepend('<option value="ALL">ALL</option>');
				   
					$("#division").prop("disabled",true);
					$("#subdivision").prop("disabled",true);
					$("#section").prop("disabled",true);
					$("#ero").prop("disabled",true);
					
			 }else if(selectedVal == "division"){

				 //$("#circle option[value='ALL']").remove();
				 $("#division").prop("disabled",false);
				 
				 $("#subdivision").prop("disabled",true);
				 $("#section").prop("disabled",true);
				 $("#ero").prop("disabled",true);
				 
				 $("#circle").removeAttr("onchange");
			     $("#circle").attr("onchange", "getDropDownSelectionsData('DIVISIONS')");
				 
			 }else if(selectedVal == "subDivision"){

				 //$("#circle option[value='ALL']").remove();
				 $("#division").prop("disabled",false);
				 $("#subdivision").prop("disabled",false);
				 $("#section").prop("disabled",true);
				 $("#ero").prop("disabled",true);
				 $("#circle").attr("onchange", "getDropDownSelectionsData('DIVISIONS')");
				 
			 }else if(selectedVal == "section"){

				 //$("#circle option[value='ALL']").remove();
				 
				 $("#section").prop("disabled",false);
				 $("#division").prop("disabled",false);
			     $("#subdivision").prop("disabled",false);
			     $("#ero").prop("disabled",true);
			     $("#circle").attr("onchange", "getDropDownSelectionsData('DIVISIONS')");
				 
			 }else if(selectedVal == "ero"){

				 //$("#circle option[value='ALL']").remove();
				 $("#ero").prop("disabled",false);
				 
				 $("#division").prop("disabled",true);    
			     $("#subdivision").prop("disabled",true); 
			     $("#section").prop("disabled",true);     
				 
			     $("#circle").removeAttr("onchange");
			     $("#circle").attr("onchange", "getDropDownSelectionsData('ERO')");
			 }
			 
			 
		});
	});
	
	function getClear(){

		$("#tableDivNew").show();
		$("#tableDivSub").html("");
	}
	
	</script>

</body>


</html>