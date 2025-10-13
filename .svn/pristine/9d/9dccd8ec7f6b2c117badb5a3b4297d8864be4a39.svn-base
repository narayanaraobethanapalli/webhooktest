<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<%-- <jsp:include page="../pluginsForTemplate.jsp" />
<jsp:include page="../pluginsForCommon.jsp" />
<jsp:include page="../pluginsForDataTable.jsp" />
<jsp:include page="../pluginsForDatePicker.jsp" /> --%>
<script src="assets/sm/js/jquery.table2excel.js"></script>
 <jsp:include page="../plugins.jsp" />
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
                height:20px; width:20px; vertical-align: middle;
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
            <jsp:include page="../sideMenu.jsp" />
        </div>
        <!-- Sidebar End -->


        <!-- Content Start -->
        <div class="content" style="min-height: 100%;">
            <jsp:include page="../header.jsp" />
           
	<div class="row">
		<div class="col-md-12 col-lg-12 col-xl-12">
			<div class="card">
				<div class="card-body">
<!-- 					<h4 style=" border-bottom:solid 2px #415AA2; font-weight:900;">SM - HANDING OVER FROM MRT TO AESL	</h4> -->
					<h4 class="pageHeading">SM - HANDING OVER FROM MRT TO AESL</h4>
					<!-- <h4 style=" border-bottom:solid 2px #415AA2; font-weight:900;">SM - HANDING OVER FROM MRT TO AESL <span style="margin:0px 5px 5px 5px;">MRT</span> 	</h4> -->
					
 <div id="borderId">
					<div class="row">
					     <div class="container" style="margin-top: 25px;margin-bottom: 40px;">
  <form>
    <label class="radio-inline">
      <input class="radioClass" type="radio" name="optradio" value="circle"  checked><span>CIRCLE</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="division" disabled><span>DIVISON</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="subDivision" disabled><span>SUB DIVISION</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="section" disabled><span>SECTION</span>
    </label>
<!--     <label class="radio-inline" style="margin-left:25px;cursor: pointer;">
      <input  class="radioClass" type="radio" name="optradio" value="ero" onclick="getDropDownSelectionsData('ERO')" ><span>ERO</span>
    </label> -->
  </form>
</div>
					</div>
					
				    <div class="row">
				           
							<div class="col-md-2">
								<label class="labelFonts"><b style="color: #2e2e12;">Circle</b></label><br>
								<select id="circle" name="circle" style="width: 100%;" onchange="getDropDownSelectionsData('DIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b style="color: #2e2e12;">Division</b></label><br>
								<select id="division" name="division" style="width: 100%;" onchange="getDropDownSelectionsData('SUBDIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b style="color: #2e2e12;">Sub Division</b></label><br>
								<select id="subdivision" name="subdivision" style="width: 100%;" onchange="getDropDownSelectionsData('SECTIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b style="color: #2e2e12;">Section</b></label><br>
								<select id="section" name="section" style="width: 100%;" onchange="getDropDownSelectionsData('ERO')">
								<option value="ALL">ALL</option>
								</select>
							</div>
														
							<div class="col-md-2" hidden>
								<label class="labelFonts"><b style="color: #2e2e12;">ERO</b></label><br>
								<select id="ero" name="ero" style="width: 100%;"  >
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<button class="btn btn-primary mr-1 cls-submit" onclick="getSearch()">Submit</button>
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
		</div>
	</div>
           
            <!-- Footer Start -->
            <div class="container-fluid pt-4 px-4">
             <jsp:include page="../footer.jsp" />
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
					/* htmlText += '<option value="'+obj.SEL_ID+'">'+obj.SEL_NAME+'</option>'; */
					htmlText += '<option value="'+obj.SEL_NAME+'">'+obj.SEL_NAME+'</option>';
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
		
		myMap["circle"]=circle;
		myMap["division"]=division;
		myMap["subdivision"]=subdivision;
		myMap["section"]=section;
		//myMap["substation"]=substation;
		//myMap["feeder"]=feeder;
		 myMap["ero"]=ero;
		myMap["activeRadio"]=activeRadio;
		
		var base_url = "";    
		$.ajax({
			type: "POST",
			url: base_url+"getSmartMetersMrtReport",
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
	function displayCustomAlert(errorCustomMsg) {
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