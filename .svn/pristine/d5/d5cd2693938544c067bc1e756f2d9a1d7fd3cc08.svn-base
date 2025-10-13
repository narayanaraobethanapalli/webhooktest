<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Smart Meters - Govt Services</title>
     <jsp:include page="plugins.jsp" />
</head>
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
              text-align: center;
  }
/*   .ui-datepicker .ui-datepicker-title { */
/* display: -webkit-box; */
/*     margin: 0 2.3em; */
/*     line-height: 1.8em; */
/*     text-align: center; */
/* } */
/* .ui-datepicker-month, .ui-datepicker-year{ */
/* background-color: #fff; */
/*     height: 34px; */
/*     padding: 2px; */
/* } */
/* /* This css is for normalizing styles. You can skip this. */ */
/* *, *:before, *:after { */
/*   -webkit-box-sizing: border-box; */
/*   -moz-box-sizing: border-box; */
/*   box-sizing: border-box; */
/*   margin: 0; */
/*   padding: 0; */
/* } */
#ui-datepicker-div{
z-index:5!important;
width: auto;
}
.ui-datepicker-calendar {
    display: none;
    }
</style>
<body>
    <div class=" position-relative bg-white d-flex p-0">
            <!-- Sidebar Start -->
        <div class="sidebar pe-4 pb-3">
            <jsp:include page="sideMenu.jsp" />
        </div>
        <!-- Sidebar End -->


        <!-- Content Start -->
        <div class="content">
            <jsp:include page="header.jsp" />
           
           <!-- Main Div Start -->
           <div class="content-main" style="min-height: 100%;">
			<div class="card">
				<div class="card-body">
					<!-- <h4 style=" border-bottom:solid 2px #415AA2; font-weight:900;">SMART METERS DC RC DETAILS REPORT	</h4> -->
					<h4 class="pageHeading">Smart Meters Govt Services</h4>
		
		<div id="borderId">
		
					<div class="row">
					     <div class="container" style="margin-top: 25px;margin-bottom: 25px;">
  <form>
    <label class="radio-inline" >
      <input class="radioClass" type="radio" name="optradio" value="circle"  checked><span>CIRCLE</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="division" ><span>DIVISON</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="subDivision"><span>SUB DIVISION</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="section"><span>SECTION</span>
    </label>
    <label class="radio-inline">
      <input  class="radioClass" type="radio" name="optradio" value="ero" onclick="getDropDownSelectionsData('ERO')" ><span>ERO</span>
    </label>
  </form>
</div>
					</div>
					
				    <div class="row">
				    		<div class="col-md-2">
								<label class="labelFonts"><b >Month-Year</b></label><br>
								<input style="width: -webkit-fill-available;" name="monYear" id="monYear" class="date-picker" readonly="readonly" value="" required="required" placeholder="MM/YYYY"/>
							</div>
				    	
				    		<div class="col-md-2">
								<label class="labelFonts"><b >Dept.Name</b></label><br>
								<select id="cat" name="cat" style="width: 100%;" onchange="getClear()">
								<option value="ALL">ALL</option>
								<c:forEach items="${catList}" var="element">
								<option value="${element.CAT}">${element.CAT}</option>
								</c:forEach>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b >Circle</b></label><br>
								<select id="circle" name="circle" style="width: 100%;" onchange="getDropDownSelectionsData('DIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							
							
							<div class="col-md-2">
								<label class="labelFonts"><b >Division</b></label><br>
								<select id="division" name="division" style="width: 100%;" onchange="getDropDownSelectionsData('SUBDIVISIONS')">
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							<div class="col-md-2">
								<label class="labelFonts"><b >Sub Division</b></label><br>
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
														
							<div class="col-md-2">
								<label class="labelFonts"><b >ERO</b></label><br>
								<select id="ero" name="ero" style="width: 100%;"  >
								<option value="ALL">ALL</option>
								</select>
							</div>
							
							
							
							<div class="col-md-2">
								<button class="btn btn-primary mr-1 cls-submit" onclick="getSearch()">Submit</button>
							</div>
							
				    </div>
				    	
			</div>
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
           <!-- Main Div End -->
           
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

   
</body>
<script type="text/javascript">
$(function () {
	getDropDownSelectionsData('CIRCLES');
	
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
	$('.date-picker').datepicker('option', 'minDate', new Date(2024, 7, 1));
	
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
	$("#tableDivNew").html("");
	$("#tableDivSub").html("");
}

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
		$.ajax({
			type: "POST",
			url: "getOfficeDropDownSelectionsData",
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
		var monYear=$('#monYear').val();
		if(monYear ==''){
			displayCustomAlert("Please Select Month-Year...");
			return false;
		}
		
		var cat=$('#cat').val();
		if(cat ==''){
			displayCustomAlert("Please Select Dept.Name...");
			return false;
		}
		
		myMap["circle"]=circle;
		myMap["division"]=division;
		myMap["subdivision"]=subdivision;
		myMap["section"]=section;
		myMap["ero"]=ero;
		myMap["activeRadio"]=activeRadio;
		myMap["monYear"]=monYear;
		 
		myMap["circleTxt"]=$("#circle option:selected").text();
		myMap["divisionTxt"]=$("#division option:selected").text();
		myMap["subdivisionTxt"]=$("#subdivision option:selected").text();
		myMap["sectionTxt"]=$("#section option:selected").text();
		myMap["eroTxt"]=$("#ero option:selected").text();
		myMap["type"]="G";
		myMap["cat"]=$("#cat option:selected").text();
		
		$.ajax({
			type: "POST",
			url: "getSmartMeterSteertLightsOrGovtReportAbs",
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
</script>	
<script type="text/javascript" src="new/assets/js/jquery-ui/jquery-ui.min.js"></script>
 <link rel="stylesheet" href="new/assets/css/jquery-ui.css" />
</html>