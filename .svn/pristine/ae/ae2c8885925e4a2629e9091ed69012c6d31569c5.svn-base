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
  
  #ui-datepicker-div{
       z-index:5!important;
       width: auto;
}
.ui-datepicker-calendar {
    display: none;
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
					<h4 class="pageHeading">DTR Analysis</h4>
		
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
      <input  class="radioClass" type="radio" name="optradio" value="subDivision"><span>SUB DIVISION</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="section"><span>SECTION</span>
    </label>
     <label class="radio-inline" hidden>
      <input  class="radioClass" type="radio" name="optradio" value="ero" onclick="getDropDownSelectionsData('ERO')" ><span>DTR</span>
    </label>
    
     <label class="radio-inline">
      <input  class="radioClass" type="radio" name="radioMonthDuration" value="month" checked onclick="getDropDownSelectionsData('ERO')" ><span>MONTH</span>
    </label>
    
     <label class="radio-inline">
      <input  class="radioClass" type="radio" name="radioMonthDuration" value="duration" onclick="getDropDownSelectionsData('ERO')" ><span>DURATION</span>
    </label>
  </form>
</div>
					</div>
					
				    <div class="row">
				    
				    		<div id="monthDivId" class="col-md-2">
								<label class="labelFonts"><b >Month-Year</b></label><br>
								<input style="width:-webkit-fill-available;height:30px;" name="monYear" id="monYear" class="date-picker" readonly="readonly" value="" required="required" placeholder="MM/YYYY"/>
							</div>
							
							<div id="fromDateDivId" class="col-md-2">
								<label class="labelFonts"><b>From Date</b></label><br>
								<input id="fromDate" type="date" value="01-01-2025" style="width:100%;height:30px;">
							</div>
							
							<div id="toDateDivId" class="col-md-2">
								<label class="labelFonts"><b>To Date</b></label><br>
								<input id="toDate" type="date" style="width:100%;height:30px;">
							</div>
							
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
								<label class="labelFonts"><b >DTR</b></label><br>
								<select id="ero" name="ero" style="width: 100%;"  >
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b >Slot Duration</b></label><br>
								<select id="slotType" name="slotType" style="width: 100%;">
                             <option value="ALL">All Slots</option>
                             <option value="SLOTS_UP_TO25">Up to 25% Slots</option>
                             <option value="SLOTS_26_TO_50">26% - 50% Slots</option>
                             <option value="SLOTS_51_TO_75">51% - 75% Slots</option>
                             <option value="SLOTS_ABOVE_75">Above 75% Slots</option>   
								</select>
							</div>
							
							 <div class="col-md-2" align="center">
								<button type="submit" class="btn btn-primary mr-1 cls-submit" onclick="getSearch()">Submit</button>
							</div>
							
				    </div>
				    	
                  <!--<div class="row" style="margin-bottom:10px;">
						<label><b >&nbsp;</b></label><br>

					</div> -->
					
			</div>
                    <%-- <div id='loaderDiv' style="display: block; float: center" align="center">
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
	
	$(function(){

		 $("#fromDateDivId").hide();
		 $("#toDateDivId").hide();
		 
		 $("input[type='radio'][name='radioMonthDuration']").on("click",function(){
               
			 var selectedVal = $(this).val();
			 //alert("#selectedVal:"+selectedVal);
			 
			 if(selectedVal == "month"){

				 $("#fromDateDivId").hide();
				 $("#toDateDivId").hide();
				 $("#monthDivId").show();
				 
			 }else if(selectedVal == "duration"){

				 $("#fromDateDivId").show();
				 $("#toDateDivId").show();
				 $("#monthDivId").hide();
			 }
			 
		 });
		 
			$('.date-picker').datepicker(
					{
						changeMonth : true,
						changeYear : true,
						showButtonPanel : true,
						dateFormat : 'mm/yy',
						maxDate:0,
						//yearRange: '2024:c',
						onClose: function(dateText, inst) { 
				            $(this).datepicker('setDate', new Date(inst.selectedYear, inst.selectedMonth, 1));
				        }
			});
	});
	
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
		
		
		if(selVal!=''){
		myMap["keyType"]=keyType;
		myMap["selVal"]=selVal;
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getOfficeDropDownSelectionsData",
			data : JSON.stringify(myMap),
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType: "application/json",
		    processData : false,
			async : true,
			beforeSend: function () {
				
			}
			}).done(function (response) {
				if (response == null || response === ''|| response === 'fail'|| response === 'error') {
					return;
				}var jsonArr = $.parseJSON(response);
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
		
		var ero=$('#ero').val();
		if(ero ==''){
			displayCustomAlert("Please Select ERO...");
			return false;
		}
		
		var slotType=$('#slotType').val();
/* 		if(slotType=="ALL"){
			displayCustomAlert("Please Select Slot...");
			return false;
		} */
		
		var activeRadio2 = $('input[name="radioMonthDuration"]:checked').val();
		//alert("#activeRadio:"+activeRadio);
		
	    var fromDate = $("#fromDate").val();
		var toDate = $("#toDate").val();
		var monYear = $("#monYear").val();
		
		if(activeRadio2 == "month"){

			if(monYear==''){
				displayCustomAlert("Please Select Month Year.");
				return false;
			}
			
		}else if(activeRadio2 == "duration"){

			if(fromDate==''){
				displayCustomAlert("Please Select from Date.");
				return false;
			}
			
			if(toDate==''){
				displayCustomAlert("Please Select To Date.");
				return false;
			}
		}

		myMap["circle"]=circle;
		myMap["division"]=division;
		myMap["subdivision"]=subdivision;
		myMap["section"]=section;
		myMap["ero"]=ero;
		myMap["activeRadio"]=activeRadio;
		myMap["activeRadio2"]=activeRadio2;
		
		if(activeRadio2 == "month"){
			myMap["monYear"]=monYear;
			
		}else if(activeRadio2 == "duration"){
			myMap["fromDate"]=fromDate;
			myMap["toDate"]=toDate;
		}
		
		myMap["slotType"]=slotType;

		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getDtrAnalysisReport",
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
	
/* 	function displayCustomAlert(errorCustomMsg) {
		swal({
	 		title: "Warning",
	 		text: errorCustomMsg,
	 		type: "warning",
	 		showCancelButton: false,
	 		confirmButtonColor: '#6777ef',
	 		cancelButtonColor: '#DD6B55',
	 		confirmButtonText: 'OK',
	 		closeOnConfirm: true,
	 		closeOnCancel: true
	 	},
	 	function(isConfirm){
	 		if(isConfirm){ return false; }
	 	});
	} */
	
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
				 //$("#division").prop("disabled",false);
				 
				 //$("#subdivision").prop("disabled",true);
				 //$("#section").prop("disabled",true);
				 //$("#ero").prop("disabled",true);
				 
				 $("#circle").removeAttr("onchange");
			     $("#circle").attr("onchange", "getDropDownSelectionsData('DIVISIONS')");
				 
			 }else if(selectedVal == "subDivision"){

				 //$("#circle option[value='ALL']").remove();
				// $("#division").prop("disabled",false);
				// $("#subdivision").prop("disabled",false);
				 //$("#section").prop("disabled",true);
				 //$("#ero").prop("disabled",true);
				 $("#circle").attr("onchange", "getDropDownSelectionsData('DIVISIONS')");
				 
			 }else if(selectedVal == "section"){

				 //$("#circle option[value='ALL']").remove();
				 
				// $("#section").prop("disabled",false);
				 //$("#division").prop("disabled",false);
			     //$("#subdivision").prop("disabled",false);
			    // $("#ero").prop("disabled",true);
			     $("#circle").attr("onchange", "getDropDownSelectionsData('DIVISIONS')");
				 
			 }else if(selectedVal == "ero"){

				 //$("#circle option[value='ALL']").remove();
				 //$("#ero").prop("disabled",false);
				 
				 //$("#division").prop("disabled",true);    
			     //$("#subdivision").prop("disabled",true); 
			     //$("#section").prop("disabled",true);     
				 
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

<script type="text/javascript" src="new/assets/js/jquery-ui/jquery-ui.min.js"></script>
 <link rel="stylesheet" href="new/assets/css/jquery-ui.css" />
</html>