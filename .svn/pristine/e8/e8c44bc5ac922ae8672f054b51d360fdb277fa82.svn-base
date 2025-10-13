function getClearInc(){
	$('#failMsg').html('');
	$('#failMsg').hide();
	$('#circlein').val('');
	$('#sectionin').val('');
	$('#compType').val('');
	$('#compDet').val('');
	$('#complainant').val('');
	$('#chanelSrc').val('');
	
}

function getSections(){
	 var circle=$('#circlein').val().trim();
//	 alert("jhkjhkj"+circle);
	  $('#sectionin').html('<option value="">Select</option>');
	  if(circle!=""){
	  var formData = new FormData();	
	  	formData.append("circle", circle);
	  	var URL = 'getSections';
	 $.ajax({
			url : URL,
			type : 'POST',
			data : formData,
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType : false,
		    processData : false,
			async : true,
			success : function(response) {
				var option = '<option value="">Select</option>';
				for (var i=0;i<response.length;i++){
				   option += '<option value="'+ response[i].secCode + '">' + response[i].selectionName + '</option>';
				}
				$('#sectionin').html(option);

			}
		});
	  }
}

function getCompRegSaveInc(){
	$('#failMsgin').html('');
	 $('#failMsgin').hide();
	 var alphaNumSpacregex = /^[0-9a-zA-Z. ]+$/;
	 var alphaNumSpacrSpeCharsegex = /^[0-9a-zA-Z.,@#()\-_\/  ]+$/;
	var consRadio="";
	consRadio=$("input[name=consRadio]:checked").val();
	if(consRadio==undefined||consRadio==null)
		consRadio="";
	if(consRadio==""){
		 $('#failMsgin').html(' LT or HT radio button not selected... ');
		 $('#failMsgin').show();
		  return false;
	}
	var circlein=$('#circlein').val().trim();
	if(circlein==""){
		 $('#failMsgin').html('* Please Select Circle');
		 $('#failMsgin').show();
		 $('#circlein').focus();
		  return false;
	}
	var circlename=$( "#circlein option:selected" ).text();
	var sectionin=$('#sectionin').val().trim();
	if(sectionin==""){
		 $('#failMsgin').html('* Please Select Section');
		 $('#failMsgin').show();
		 $('#sectionin').focus();
		  return false;
	}
	var sectionname=$( "#sectionin option:selected" ).text();
	var compDet=$('#compDet').val().trim();
	if(compDet==""){
		 $('#failMsgin').html('* Please Enter Complaint Details');
		 $('#failMsgin').show();
		 $('#compDet').focus();
		  return false;
	}
	if(!alphaNumSpacregex.test(compDet)){
		 $('#failMsgin').html('* Complainant allow only alphabets,number,dot and space');
		 $('#failMsgin').show();
		 $('#compDet').focus();
		  return false; 
	 }
	var complainant=$('#complainant').val().trim();
	if(complainant==""){
		 $('#failMsgin').html('* Please Enter Complainant');
		 $('#failMsgin').show();
		 $('#complainant').focus();
		  return false;
	}
	var chanelSrc=$('#chanelSrc').val().trim();
	
	var returnFlag=confirm("Do you want to Save Complaint .");
	if(returnFlag){
		$('#incidentcompreg').hide();
		$('#incCompRegSaveResDiv').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var formData = new FormData();	
	 formData.append("consRadio", consRadio);
	 formData.append("circlein", circlein);
	 formData.append("sectionin", sectionin);
	 formData.append("circlename", circlename);
	 formData.append("sectionname", sectionname);
	 formData.append("compDet", compDet);
	 formData.append("complainant", complainant);
	 formData.append("chanelSrc", chanelSrc);
	
	 var URL = 'getCompRegSaveInc';
	 $.ajax({
			url : URL,
			type : 'POST',
			data : formData,
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType : false,
		    processData : false,
			async : true,
			success : function(response) {
				if(response.startsWith("SUCCESS")){
					$('#incCompRegSaveResDiv').html(response);
				}else{
					$('#incCompRegSaveResDiv').html(response+'<span><button type="button" style="float:right;" class="btn btn-success" onclick="getincident()">Back</button></span>');
				}
				
			}
		});
	}
	
	
}


function getsendmail(){
	var toMail=$('#toMail').val().trim();
	var mailformat = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
	if(toMail!=''||toMail==''){
		if(!toMail.trim().match(mailformat)){
			 $('#failMsgMail').html('* Invalid Email ID !');
			 $('#failMsgMail').show();
			 $('#toMail').focus();
			  return false; 
		 }
	}
	var ccMail=$('#ccMail').val().trim();
	if(ccMail==""){
		 $('#failMsgMail').html('* Please Enter CC');
		 $('#failMsgMail').show();
		 $('#ccMail').focus();
		  return false;
	}
	var subjectMail=$('#subjectMail').val().trim();
	if(subjectMail==""){
		 $('#failMsgMail').html('* Please Enter Subject');
		 $('#failMsgMail').show();
		 $('#subjectMail').focus();
		  return false;
	}
	var bodyMail=$('#bodyMail').val().trim();
	if(bodyMail==""){
		 $('#failMsgMail').html('* Please Enter Body');
		 $('#failMsgMail').show();
		 $('#bodyMail').focus();
		  return false;
	}
	var returnFlag=confirm("Do you want to Send Email.");
	if(returnFlag){
	var formData = new FormData();	
	 formData.append("toMail", toMail);
	 formData.append("ccMail", ccMail);
	 formData.append("subjectMail", subjectMail);
	 formData.append("bodyMail", bodyMail);
	
	 var URL = 'getSendEmail';
	 $.ajax({
			url : URL,
			type : 'POST',
			data : formData,
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType : false,
		    processData : false,
			async : true,
			success : function(response) {
				$('#mailsent').html(response);
				
			}
		});
	 	$('#toMail').val('');
		$('#ccMail').val('');
		$('#subjectMail').val('');
		$('#bodyMail').val('');
	
	}
	
}
function getincident(){
	$('#incidentcompreg').show();
	$('#incCompRegSaveResDiv').html('');
}

function getSectionsEdit(){
	 var circle=$('#cirEdit').val().trim();
//	 alert("jhkjhkj"+circle);
	  $('#secEdit').html('<option value="">Select</option>');
	  if(circle!=""){
	  var formData = new FormData();	
	  	formData.append("circle", circle);
	  	var URL = 'getSections';
	 $.ajax({
			url : URL,
			type : 'POST',
			data : formData,
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType : false,
		    processData : false,
			async : true,
			success : function(response) {
				var option = '<option value="">Select</option>';
				for (var i=0;i<response.length;i++){
				   option += '<option value="'+ response[i].secCode + '">' + response[i].selectionName + '</option>';
				}
				$('#secEdit').html(option);

			}
		});
	  }
}

function getSubCompTypeEdit(){
	var compType=$('#compTypeEdit').val().trim();
	var areaType=$('#areaType').val().trim();
	  $('#subcompType').html('<option value="">Select</option>');
	  if(compType!=""||areaType!=""){
	  var formData = new FormData();	
	  	formData.append("areaType", areaType);
	  	formData.append("compType", compType);
	 var URL = 'getCompSubComp';
	 $.ajax({
			url : URL,
			type : 'POST',
			data : formData,
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType : false,
		    processData : false,
			async : true,
			success : function(response) {
				var option = '<option value="">Select</option>';
				for (var i=0;i<response.length;i++){					
				   option += '<option value="'+ response[i].selectionId + '~'+ response[i].fld1 + '">' + response[i].selectionName + '</option>';					
				}
				$('#subcompTypeEdit').html(option);

			}
		});
	  }
}


function select_pole_etr_lt(){
	$('#etrEdit').val('');
	$('#empDivEdit').hide();
	$('#isEmpEdit').val('');
	$('#empDesigEdit').val('');
	$('#empRefNoEdit').val('');
	$('#empNameEdit').val('');
	$('#empDesigEdit').prop("disabled", true);
	 $('#empRefNoEdit').prop("disabled", true);
	 $('#empNameEdit').prop("disabled", true);
	var subcompType=$('#subcompTypeEdit').val().trim();
	if(subcompType!=''){
	$('#etrEdit').val(subcompType.split("~")[1]);
	if(subcompType.split("~")[0]=='21'||subcompType.split("~")[0]=='22')
		$('#empDivEdit').show();
	}
}

function getEmpDesigEdit(){
	var isEmp=$('#isEmpEdit').val();
//	$('#empDesigEdit').val('');
//	$('#empRefNoEdit').val('');
//	$('#empNameEdit').val('');
	 $('#empDesigEdit').prop("disabled", true);
	 $('#empRefNoEdit').prop("disabled", true);
	 $('#empNameEdit').prop("disabled", true);
	 
	if(isEmp=='Y'){
		 $("#empDesigEdit").removeAttr('disabled');
		 $("#empRefNoEdit").removeAttr('disabled');
		 $("#empNameEdit").removeAttr('disabled');
		 
	}
}


function getEnable(checkbox) {
	  if (checkbox.checked) {
		  $("#cirEdit").removeAttr('disabled');
		  $("#secEdit").removeAttr('disabled');
		  var subcompType=$('#subcompTypeEdit').val().trim();
		  
		  if(subcompType.split("~")[0]=='21'||subcompType.split("~")[0]=='22' ){
			  $("#compTypeEdit").prop("disabled", true);
		   	  $("#subcompTypeEdit").prop("disabled", true);
		   	  $('#empDivEdit').show();
		  }else{
		  $("#compTypeEdit").removeAttr('disabled');
	      $("#subcompTypeEdit").removeAttr('disabled');
		  }
		  $("#poleNoEdit").removeAttr('disabled');
		  $("#newAddEdit").removeAttr('disabled');
		  $("#compAddInfoEdit").removeAttr('disabled');
		  $("#compLandMarkEdit").removeAttr('disabled');
		  $("#modifybtn").removeAttr('disabled');
	  } else  {	 
		//disable fields start
		  $("#cirEdit").prop("disabled", true);
		  $("#secEdit").prop("disabled", true);
		  var subcompType=$('#subcompTypeEdit').val().trim();
		  if(subcompType.split("~")[0]=='21'||subcompType.split("~")[0]=='22' || subcompType.split("~")[0]!=null){
			  $("#compTypeEdit").prop("disabled", true);
			  $("#subcompTypeEdit").prop("disabled", true);
	   	  	  $('#empDivEdit').hide();
		  }
		  $("#poleNoEdit").prop("disabled", true);
		  $("#newAddEdit").prop("disabled", true);
		  $("#compAddInfoEdit").prop("disabled", true);
		  $("#compLandMarkEdit").prop("disabled", true);
		  $("#modifybtn").prop("disabled", true);
		  
		  
		  
		  var cirEditHide=$('#cirEditHide').val().trim();		 
		  $("#cirEdit").val(cirEditHide);
		 
		  var secedithide=$('#secEditHide').val().trim();
		 //getSectionsEdit(secedithide)
		 //alert(secedithide) 
		  $("#secEdit").val(secedithide);
		 
		  var comptypeEditHide=$('#compTypeEditHide').val().trim();
		  //alert(comptypeEditHide)
		  $("#compTypeEdit").val(comptypeEditHide);	
		 
		  var subcomphide=$('#subcompTypeEditHide').val().trim();
		  // alert(subcomphide)
		  $("#subcompTypeEdit").val();
		  
		  
		  $("#poleNoEdit").val($('#poleNoEditHide').val().trim());
		  $("#etrEdit").val($('#etrEditHide').val().trim());
		  $("#empDesigEdit").val($('#empDesigEditHide').val().trim());
		  $("#empRefNoEdit").val($('#empRefNoEditHide').val().trim());
		  $("#empNameEdit").val($('#empNameEditHide').val().trim());
		  $("#newAddEdit").val($('#newAddEditHide').val().trim());
		  $("#compAddInfoEdit").val($('#compAddInfoEditHide').val().trim());
		  $("#compLandMarkEdit").val($('#compLandMarkEditHide').val().trim());
		
		  
		 
			 
	  }
	}



function getCompRegEditSaveLtHt(){
	$('#failMsgEdit').html('');
	 $('#failMsgEdit').hide();
	 var alphaNumSpacregex = /^[0-9a-zA-Z. ]+$/;
	 var alphaNumSpacrSpeCharsegex = /^[0-9a-zA-Z.,@#()\-_\/  ]+$/;
	var consRadio="";
	consRadio=$("input[name=consRadio]:checked").val();
	
	var compdayid=$('#compDayId').val().trim();
	var circle=$('#cirEdit').val().trim();
	if(circle==""){
		 $('#failMsgEdit').html('* Please Select Circle');
		 $('#failMsgEdit').show();
		 $('#cirEdit').focus();
		  return false;
	}
	var circlename=$( "#cirEdit option:selected" ).text();
	var section=$('#secEdit').val().trim();
	var sectionname=$( "#secEdit option:selected" ).text();
	if(sectionname==""){
		 $('#failMsgEdit').html('* Please Select Section');
		 $('#failMsgEdit').show();
		 $('#secEdit').focus();
		  return false;
	}
	var compType=$('#compTypeEdit').val().trim();
	if(compType==""){
		 $('#failMsgEdit').html('* Please Select Compliant Type');
		 $('#failMsgEdit').show();
		 $('#compType').focus();
		  return false;
	}
	var subcompType=$('#subcompTypeEdit').val().trim();
	if(subcompType==""){
		 $('#failMsgEdit').html('* Please Select Sub Compliant Type');
		 $('#failMsgEdit').show();
		 $('#subcompType').focus();
		  return false;
	}
	var poleNo=$('#poleNoEdit').val().trim();
	if(poleNo==""){
		 $('#failMsgEdit').html('* Please Enter Pole Number');
		 $('#failMsgEdit').show();
		 $('#poleNo').focus();
		  return false;
	}
	if(!alphaNumSpacregex.test(poleNo)){
		 $('#failMsgEdit').html('* Pole Number allow Alphabets,number,dot and space');
		 $('#failMsgEdit').show();
		 $('#poleNo').focus();
		  return false; 
	 }
	var etr=$('#etrEdit').val().trim();
	if(etr==""){
		 $('#failMsgEdit').html('* Please Enter Expected Time of Resolution');
		 $('#failMsgEdit').show();
		 $('#etrEdit').focus();
		  return false;
	}
	
	var isEmp="";
	var empDesig="";
	var empRefNo="";
	var empName="";
	if(subcompType.split("~")[0]=='21'||subcompType.split("~")[0]=='22')
	{
		isEmp=$('#isEmpEdit').val().trim();
//		if(isEmp==""){
//			 $('#failMsgEdit').html('* Please Select Is Employee?');
//			 $('#failMsgEdit').show();
//			 $('#isEmp').focus();
//			  return false;
//		}
		empDesig=$('#empDesigEdit').val().trim();
		if(isEmp=="Y"){
			if(empDesig==""){
				 $('#failMsgEdit').html('* Please Select Employee Designation!');
				 $('#failMsgEdit').show();
				 $('#empDesig').focus();
				  return false; 
			 }
		}
		empRefNo=$('#empRefNoEdit').val().trim();
		if(empRefNo!=""){
		if(!alphaNumSpacregex.test(empRefNo)){
			 $('#failMsgEdit').html('* ID allow Alphabets,number,dot and space');
			 $('#failMsgEdit').show();
			 $('#empRefNo').focus();
			  return false; 
		 }
		}
		empName=$('#empNameEdit').val().trim();
		if(empName!=""){
			if(!alphaNumSpacregex.test(empName)){
				 $('#failMsgEdit').html('* Name allow Alphabets,number,dot and space');
				 $('#failMsgEdit').show();
				 $('#empName').focus();
				  return false; 
			 }
			}
		
	}
	var newAdd=$('#newAddEdit').val().trim();
	if(newAdd==""){
		 $('#failMsgEdit').html('* Please Enter New Address');
		 $('#failMsgEdit').show();
		 $('#newAdd').focus();
		  return false;
	}
	if(!alphaNumSpacrSpeCharsegex.test(newAdd)){
		 $('#failMsgEdit').html('* New Address Allow only alphabets,number,dot(.),comma(,),@#()-_ and space');
		 $('#failMsgEdit').show();
		 $('#newAdd').focus();
		  return false; 
	 }
	var compAddInfo=$('#compAddInfoEdit').val().trim();
	if(compAddInfo==""){
		 $('#failMsgEdit').html('* Please Enter New Additional Complaint Info');
		 $('#failMsgEdit').show();
		 $('#compAddInfo').focus();
		  return false;
	}
	if(!alphaNumSpacrSpeCharsegex.test(compAddInfo)){
		 $('#failMsgEdit').html('* New Additional Info Allow only alphabets,number,dot(.),comma(,)(),@#-_ and space');
		 $('#failMsgEdit').show();
		 $('#compAddInfo').focus();
		  return false; 
	 }
	var compLandMark=$('#compLandMarkEdit').val().trim();	
	if(compLandMark!=''){
		if(!alphaNumSpacrSpeCharsegex.test(compLandMark)){
			 $('#failMsgEdit').html('* Landmark Allow only alphabets,number,dot(.),comma(,),@#()-_ and space');
			 $('#failMsgEdit').show();
			 $('#compLandMark').focus();
			  return false; 
		 }
		}
	var returnFlag=confirm("Do you want to Save Complaint .");
	if(returnFlag){
		
		$('#compRegEditSaveRes').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var formData = new FormData();	
	 formData.append("consRadio", consRadio); 
	 formData.append("compdayid", compdayid);
	 formData.append("circle", circle); 
	 formData.append("circlename", circlename); 
	 formData.append("section", section); 
	 formData.append("sectionname", sectionname); 
	 formData.append("compType", compType);
	 formData.append("subcompType", subcompType);
	 formData.append("poleNo", poleNo);
	 formData.append("etr", etr);
	 formData.append("newAdd", newAdd);
	 formData.append("compAddInfo", compAddInfo);
	 formData.append("compLandMark", compLandMark);
	 formData.append("isEmp", isEmp);
	 formData.append("empDesig", empDesig);
	 formData.append("empRefNo", empRefNo);
	 formData.append("empName", empName);
	  	
	 var URL = 'getCompRegEditSaveLtHt';
	 $.ajax({
			url : URL,
			type : 'POST',
			data : formData,
		    cache : false,
		    scriptCharset: "utf-8",
		    contentType : false,
		    processData : false,
			async : true,
			success : function(response) {
				if(response){
					$('#updated').html(alert("YOUR COMPLAINT UPDATE SUCCESSFUL"));
				}else{
					$('#notupdated').html("YOUR COMPLAINT NOT UPDATE");
				}
			}
		});
	
	
	}
}






