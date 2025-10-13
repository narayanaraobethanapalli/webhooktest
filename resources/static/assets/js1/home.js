function getClear(){
	$('#failMsg').html('');
	$('#failMsg').hide();
	$('#uniScno').val('');
	$('#scno').val('');
	$('#fullScno').val('');
	$('#phNo').val('');
	$('#mobNum').val('');
	$('#circle').val('');
	 $('#sectionId').html('<option value="">Select</option>');
	 $('#resDiv').html('');
}
function getSections(){
	 var circle=$('#circle').val().trim();
	 //alert("jhkjhkj"+circle);
	  $('#sectionId').html('<option value="">Select</option>');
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
				   option += '<option value="'+ response[i].selectionId + '">' + response[i].selectionName + '</option>';
				}
				$('#sectionId').html(option);

			}
		});
	  }
  }
function getCallerInfo(){
	var callerNum=$('#callerNum').val().trim();
	/*if(callerNum==''){
		var formData = new FormData();	
	  	formData.append("phno", "");
		 var URL = 'getCallerInfo';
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
				//	alert(response.mobile);
				if(response!=null){
					$('#callerNum').val(response.mobile);
					getConsData();
				}
			}
		 });
	}else{*/
		var formData = new FormData();	
	  	formData.append("phno", callerNum);
		 var URL = 'getCallerInfo';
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
					//alert(response);
				if(response==null||response==undefined||response==''){
					$('#callerNum').val('');
					$('#resDiv').html('');
					getCallerTime('');
				}else if(response!=null){
					var	myJSON = JSON.parse(response);
					if(callerNum!=myJSON.MOBILE){
					//alert("date::"+myJSON.CREATE_DATE);
					$('#callerNum').val(myJSON.MOBILE);
					getConsData();
					getCallerTime(myJSON);
					$('#callerTimeT').val('Y');
					}else if(callerNum==myJSON.MOBILE){
						
					}
				}else{
					$('#callerNum').val('');
					$('#resDiv').html('');
					getCallerTime('');
				}
			}
				
		 });
		
	//}
}

function getCallerTime(myJSON){
	if(myJSON==""){
		$('#agentStatus').html('');
		$('#extensionStatus').html('');
		$('#callerId').html('');
		$('#callerTimeT').val('N');
		clearInterval(x);
	    document.getElementById("callerTime").innerHTML = "00:00:00";
	}else{	
		$('#agentStatus').html(myJSON.ACTION);
		$('#extensionStatus').html(myJSON.ACTION);
		$('#callerId').html(myJSON.MOBILE);
	// Set the date we're counting down to
		
	var countDownDate = new Date(myJSON.CREATE_DATE).getTime();	
	//alert(countDownDate);
	
	// Update the count down every 1 second
	var x = setInterval(function() {
		var callerTimeT=$('#callerTimeT').val();
	  // Get today's date and time
	  var now = new Date().getTime();
	    
	  // Find the distance between now and the count down date
	  var distance = now-countDownDate;
	    
	  // Time calculations for days, hours, minutes and seconds
	  var days = Math.floor(distance / (1000 * 60 * 60 * 24));
	  var hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
	  var minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
	  var seconds = Math.floor((distance % (1000 * 60)) / 1000);
	    
	  // Output the result in an element with id="demo"
	  document.getElementById("callerTime").innerHTML =  days+"D: "+hours + "H: "+ minutes + "M: " + seconds + "S: ";
	  if (callerTimeT=='N') {
		    clearInterval(x);
		    document.getElementById("callerTime").innerHTML = "00:00:00";
		  }
	 }, 1000);
	}
}


function getConsData(){
	$('#resDiv').html('');
	var callerNum=$('#callerNum').val().trim();
	var uniScno=$('#uniScno').val().trim();
	var scno=$('#scno').val().trim();
	var fullScno=$('#fullScno').val().trim();
	var phNo=$('#phNo').val().trim();
	var mobNum=$('#mobNum').val().trim();
	var circle=$('#circle').val().trim();
	var sectionId=$('#sectionId').val().trim();
	var consRadio=$("input[name=consRadio]:checked").val();
	if(consRadio=='LT'||consRadio=='HT'){
	  if(callerNum!=""||uniScno!=""||scno!=""||fullScno!=""||phNo!=""||mobNum!=""){
		  $('#resDiv').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
		  $('#failMsg').html('');
		  $('#failMsg').hide();
	  var formData = new FormData();	
	  	formData.append("callerNum", callerNum);
	  	formData.append("uniScno", uniScno);
	  	formData.append("scno", scno);
	  	formData.append("fullScno", fullScno);
	  	formData.append("phNo", phNo);
	  	formData.append("mobNum", mobNum);
	  	formData.append("circle", circle);
	  	formData.append("sectionId", sectionId);
	  	formData.append("consRadio", consRadio);
	  	
	 var URL = 'getConsData';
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
				$('#resDiv').html(response);
			}
		});
	  }else{
		  $('#failMsg').html('* Please Enter Atleast One Field(Caller Number, Unique Number, SCNO, Full SCNO, Phone Number, Alternative Mobile Number) ');
		  $('#failMsg').show();
	  }
	}else{
		  $('#failMsg').html('* Please select LT or HT radio button for searching consumer information');
		  $('#failMsg').show();
	  }
 }

function getCompRegBox(){
	$('#compRegDiv').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var consRadio="";
	var scnoRadio="";
	consRadio=$("input[name=consRadio]:checked").val();
	scnoRadio=$("input[name=scnoRadio]:checked").val();
	if(scnoRadio==undefined||scnoRadio==null)
		scnoRadio="";
	if(consRadio==undefined||consRadio==null)
		consRadio="";
		
	var formData = new FormData();	
	 formData.append("consRadio", consRadio);
	 formData.append("scnoRadio", scnoRadio);
	  	
	 var URL = 'getScnoData';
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
				$('#compRegDiv').html(response);
			}
		});
}

function getSubCompType(){
	var compType=$('#compType').val().trim();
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
				$('#subcompType').html(option);

			}
		});
	  }
}
function getEtrVal(){
	$('#etr').val('');
	$('#empDiv').hide();
	$('#isEmp').val('');
	$('#empDesig').val('');
	$('#empRefNo').val('');
	$('#empName').val('');
	$('#empDesig').prop("disabled", true);
	 $('#empRefNo').prop("disabled", true);
	 $('#empName').prop("disabled", true);
	var subcompType=$('#subcompType').val().trim();
	if(subcompType!=''){
	$('#etr').val(subcompType.split("~")[1]);
	if(subcompType.split("~")[0]=='21'||subcompType.split("~")[0]=='22')
		$('#empDiv').show();
	}
}

function getEmpDesig(){
	var isEmp=$('#isEmp').val();
	$('#empDesig').val('');
	$('#empRefNo').val('');
	$('#empName').val('');
	 $('#empDesig').prop("disabled", true);
	 $('#empRefNo').prop("disabled", true);
	 $('#empName').prop("disabled", true);
	if(isEmp=='Y'){
		 $("#empDesig").removeAttr('disabled');
		 $("#empRefNo").removeAttr('disabled');
		 $("#empName").removeAttr('disabled');
	}
}

function getCompRegSaveLtHt(){
	 $('#failMsgLTHT').html('');
	 $('#failMsgLTHT').hide();
	var consRadio="";
	var scnoRadio="";
	 var alphaNumSpacregex = /^[0-9a-zA-Z. ]+$/;
	 var alphaNumSpacrSpeCharsegex = /^[0-9a-zA-Z.,@#()-_  ]+$/;
	consRadio=$("input[name=consRadio]:checked").val();
	scnoRadio=$("input[name=scnoRadio]:checked").val();
	if(scnoRadio==undefined||scnoRadio==null)
		scnoRadio="";
	if(consRadio==undefined||consRadio==null)
		consRadio="";
	if(scnoRadio==""){
		 $('#failMsgLTHT').html(' LT/HT SCNO not selected... ');
		 $('#failMsgLTHT').show();
		  return false;
	}if(consRadio==""){
		 $('#failMsgLTHT').html(' LT or HT radio button not selected... ');
		 $('#failMsgLTHT').show();
		  return false;
	}	
	var compType=$('#compType').val().trim();
	if(compType==""){
		 $('#failMsgLTHT').html('* Please Select Compliant Type');
		 $('#failMsgLTHT').show();
		 $('#compType').focus();
		  return false;
	}
	var subcompType=$('#subcompType').val().trim();
	if(subcompType==""){
		 $('#failMsgLTHT').html('* Please Select Sub Compliant Type');
		 $('#failMsgLTHT').show();
		 $('#subcompType').focus();
		  return false;
	}
	var poleNo=$('#poleNo').val().trim();
	if(poleNo==""){
		 $('#failMsgLTHT').html('* Please Enter Pole Number');
		 $('#failMsgLTHT').show();
		 $('#poleNo').focus();
		  return false;
	}
	 if(!alphaNumSpacregex.test(poleNo)){
		 $('#failMsgLTHT').html('* Pole Number allow Alphabets,number,dot and space');
		 $('#failMsgLTHT').show();
		 $('#poleNo').focus();
		  return false; 
	 }
	var etr=$('#etr').val().trim();
	if(etr==""){
		 $('#failMsgLTHT').html('* Please Enter Expected Time of Resolution');
		 $('#failMsgLTHT').show();
		 $('#etr').focus();
		  return false;
	}
	var isEmp="";
	var empDesig="";
	var empRefNo="";
	var empName="";
	if(subcompType.split("~")[0]=='21'||subcompType.split("~")[0]=='22')
	{
		isEmp=$('#isEmp').val().trim();
		if(isEmp==""){
			 $('#failMsgLTHT').html('* Please Select Is Employee?');
			 $('#failMsgLTHT').show();
			 $('#isEmp').focus();
			  return false;
		}
		empDesig=$('#empDesig').val().trim();
		if(isEmp=="Y"){
			if(empDesig==""){
				 $('#failMsgLTHT').html('* Please Select Employee Designation!');
				 $('#failMsgLTHT').show();
				 $('#empDesig').focus();
				  return false; 
			 }
		}
		empRefNo=$('#empRefNo').val().trim();
		if(empRefNo!=""){
		if(!alphaNumSpacregex.test(empRefNo)){
			 $('#failMsgLTHT').html('* ID allow Alphabets,number,dot and space');
			 $('#failMsgLTHT').show();
			 $('#empRefNo').focus();
			  return false; 
		 }
		}
		empName=$('#empName').val().trim();
		if(empName!=""){
			if(!alphaNumSpacregex.test(empName)){
				 $('#failMsgLTHT').html('* Name allow Alphabets,number,dot and space');
				 $('#failMsgLTHT').show();
				 $('#empName').focus();
				  return false; 
			 }
			}
		
	}
	var newAdd=$('#newAdd').val().trim();
	if(newAdd==""){
		 $('#failMsgLTHT').html('* Please Enter New Address');
		 $('#failMsgLTHT').show();
		 $('#newAdd').focus();
		  return false;
	}
	if(!alphaNumSpacrSpeCharsegex.test(newAdd)){
		 $('#failMsgLTHT').html('* New Address Allow only alphabets,number,dot(.),comma(,),@#()-_ and space');
		 $('#failMsgLTHT').show();
		 $('#newAdd').focus();
		  return false; 
	 }
	var compAddInfo=$('#compAddInfo').val().trim();
	if(compAddInfo==""){
		 $('#failMsgLTHT').html('* Please Enter New Additional Complaint Info');
		 $('#failMsgLTHT').show();
		 $('#compAddInfo').focus();
		  return false;
	}
	if(!alphaNumSpacrSpeCharsegex.test(compAddInfo)){
		 $('#failMsgLTHT').html('* New Additional Info Allow only alphabets,number,dot(.),comma(,)(),@#-_ and space');
		 $('#failMsgLTHT').show();
		 $('#compAddInfo').focus();
		  return false; 
	 }
	var compLandMark=$('#compLandMark').val().trim();
	if(compLandMark!=''){
	if(!alphaNumSpacrSpeCharsegex.test(compLandMark)){
		 $('#failMsgLTHT').html('* Landmark Allow only alphabets,number,dot(.),comma(,),@#()-_ and space');
		 $('#failMsgLTHT').show();
		 $('#compLandMark').focus();
		  return false; 
	 }
	}
	var complainant=$('#complainant').val().trim();
	if(complainant==""){
		 $('#failMsgLTHT').html('* Please Enter Complainant');
		 $('#failMsgLTHT').show();
		 $('#complainant').focus();
		  return false;
	}
	 if(!alphaNumSpacregex.test(complainant)){
		 $('#failMsgLTHT').html('* Complainant allow only alphabets,number,dot and space');
		 $('#failMsgLTHT').show();
		 $('#complainant').focus();
		  return false; 
	 }
	 
	var emailId=$('#emailId').val().trim();
	var mailformat = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
	if(emailId!=''){
		if(!emailId.trim().match(mailformat)){
			 $('#failMsgLTHT').html('* Invalid Email ID !');
			 $('#failMsgLTHT').show();
			 $('#emailId').focus();
			  return false; 
		 }
	}
	var callingNo=$('#callingNo').val().trim();
	if(callingNo==""){
		 $('#failMsgLTHT').html('* Please Enter Calling Number');
		 $('#failMsgLTHT').show();
		 $('#callingNo').focus();
		  return false;
	}
	var regdMob=$('#regdMob').val().trim();
	var alterMob=$('#alterMob').val().trim();
	var chanelSrc=$('#chanelSrc').val().trim();
	var emergRadio="";
	emergRadio=$("input[name=emergRadio]:checked").val();
	if(emergRadio==undefined||emergRadio==null)
		emergRadio="";
	
	var returnFlag=confirm("Do you want to Save Complaint .");
	if(returnFlag){
		$('#compRegSaveDiv').hide();
		$('#compRegSaveResDiv').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var formData = new FormData();	
	 formData.append("consRadio", consRadio);
	 formData.append("scnoRadio", scnoRadio);
	 formData.append("compType", compType);
	 formData.append("subcompType", subcompType);
	 formData.append("poleNo", poleNo);
	 formData.append("etr", etr);
	 formData.append("newAdd", newAdd);
	 formData.append("compAddInfo", compAddInfo);
	 formData.append("compLandMark", compLandMark);
	 formData.append("complainant", complainant);
	 formData.append("emailId", emailId);
	 formData.append("callingNo", callingNo);
	 formData.append("regdMob", regdMob);
	 formData.append("alterMob", alterMob);
	 formData.append("chanelSrc", chanelSrc);
	 formData.append("emergRadio", emergRadio);
	 
	 formData.append("isEmp", isEmp);
	 formData.append("empDesig", empDesig);
	 formData.append("empRefNo", empRefNo);
	 formData.append("empName", empName);
	  	
	 var URL = 'getCompRegSaveLtHt';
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
					$('#compRegSaveResDiv').html(response);
				}else{
					$('#compRegSaveResDiv').html(response+'<span><button type="button" style="float:right;" class="btn btn-success" onclick="getBackReg()">Back</button></span>');
				}
			}
		});
	}
	
}
function getBackReg(){
	$('#compRegSaveDiv').show();
	$('#compRegSaveResDiv').html('');
}

function onlyNumbers(evt) {
	  var theEvent = evt || window.event;
	  // Handle paste
	  if (theEvent.type === 'paste') {
	      key = event.clipboardData.getData('text/plain');
	  } else {
	  // Handle key press
	      var key = theEvent.keyCode || theEvent.which;
	      key = String.fromCharCode(key);
	  }
	  var regex = /[0-9]/;
	  if( !regex.test(key) ) {
	    theEvent.returnValue = false;
	    if(theEvent.preventDefault) theEvent.preventDefault();
	  }
    }
function onlyAlphabetsAnNumbers(evt) {
	  var theEvent = evt || window.event;
	  // Handle paste
	  if (theEvent.type === 'paste') {
	      key = event.clipboardData.getData('text/plain');
	  } else {
	  // Handle key press
	      var key = theEvent.keyCode || theEvent.which;
	      key = String.fromCharCode(key);
	  }
	  var regex = /[0-9a-zA-Z.,@#\-()_\/ ]/;
	  if( !regex.test(key) ) {
	    theEvent.returnValue = false;
	    if(theEvent.preventDefault) theEvent.preventDefault();
	  }
      }
function onlyAlphabetsNumbers(evt) {
	  var theEvent = evt || window.event;
	  // Handle paste
	  if (theEvent.type === 'paste') {
	      key = event.clipboardData.getData('text/plain');
	  } else {
	  // Handle key press
	      var key = theEvent.keyCode || theEvent.which;
	      key = String.fromCharCode(key);
	  }
	  var regex = /[0-9a-zA-Z]/;
	  if( !regex.test(key) ) {
	    theEvent.returnValue = false;
	    if(theEvent.preventDefault) theEvent.preventDefault();
	  }
  }
function onlyAlphabetsNumbersSpace(evt) {
	  var theEvent = evt || window.event;
	  // Handle paste
	  if (theEvent.type === 'paste') {
	      key = event.clipboardData.getData('text/plain');
	  } else {
	  // Handle key press
	      var key = theEvent.keyCode || theEvent.which;
	      key = String.fromCharCode(key);
	  }
	  var regex = /[0-9a-zA-Z. ]/;
	  if( !regex.test(key) ) {
	    theEvent.returnValue = false;
	    if(theEvent.preventDefault) theEvent.preventDefault();
	  }
    }
function getClearLtHt(){
	$('#compType').val('');
	$('#subcompType').html('<option value="">Select</option>');
	$('#poleNo').val('');
	$('#etr').val('');
	$('#newAdd').val('');
	$('#compAddInfo').val('');
	$('#compLandMark').val('');
	$('#complainant').val('');
	$('#emailId').val('');
	$('#alterMob').val('');
	$('#chanelSrc').val('');
	$('#emergRadio').prop('checked', false);
}

function getMandalVillAreaWO(selectionType){
	var selectionId='';
	if(selectionType=='mandal'){
		  selectionId=$('#circleWO').val().trim();
		  $('#mandalWO').html('<option value="">Select</option>');
	}else if(selectionType=='village'){
		  selectionId=$('#mandalWO').val().trim();
		  $('#villWO').html('<option value="">Select</option>');
	}else if(selectionType=='areatype'){
		  selectionId=$('#villWO').val().trim();
		  $('#areaWO').html('<option value="">Select</option>');
	}
	
	  if(selectionId!=""||selectionId!=""){
		  if(selectionType=='areatype'||selectionType=='village'){
			  selectionId=selectionId.split("~")[0];
		  }
	  var formData = new FormData();	
	  	formData.append("selectionType", selectionType);
	  	formData.append("selectionId", selectionId);
	 var URL = 'getMandalVillage';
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
				   option += '<option value="'+ response[i].selectionId+'">' + response[i].selectionName + '</option>';
				}
				if(selectionType=='mandal'){
					$('#mandalWO').html(option);
				}else if(selectionType=='village'){
					$('#villWO').html(option);
				}else if(selectionType=='areatype'){
					$('#areaWO').html(option);
				}

			}
		});
	  }
}

function getSubCompTypeWO(selectionType){
	var areaType='';
	var selectionId='';
	if(selectionType=='COMPTYPE'){
			areaType=$('#areaWO').val().trim();
		  $('#compType').html('<option value="">Select</option>');
	}else if(selectionType=='SUBCOMPTYPE'){
			areaType=$('#areaWO').val().trim();
		  selectionId=$('#compType').val().trim();
		  $('#subcompType').html('<option value="">Select</option>');
	}
	  if(areaType!=""||areaType!=""){
	  var formData = new FormData();	
	  	formData.append("selectionType", selectionType);
	  	formData.append("selectionId", selectionId);
	  	formData.append("areaType", areaType);
	 var URL = 'getCompAndSubComp';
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
					if(selectionType=='COMPTYPE'){
						option += '<option value="'+ response[i].selectionId+'">' + response[i].selectionName + '</option>';
					}else if(selectionType=='SUBCOMPTYPE'){
						option += '<option value="'+ response[i].selectionId + '~'+ response[i].fld1 + '">' + response[i].selectionName + '</option>';
				   }
				}
				if(selectionType=='COMPTYPE'){
					$('#compType').html(option);
				}else if(selectionType=='SUBCOMPTYPE'){
					$('#subcompType').html(option);
				}

			}
		});
	  }
}

function getClearWOSCNO(){
	$('#failMsgWO').html('');
	$('#failMsgWO').hide();
	$('#circleWO').val('');
	$('#mandalWO').html('<option value="">Select</option>');
	$('#villWO').html('<option value="">Select</option>');
	$('#areaWO').html('<option value="">Select</option>');
	$('#compType').val('');
	$('#subcompType').html('<option value="">Select</option>');
	$('#poleNo').val('');
	$('#etr').val('');
	$('#newAdd').val('');
	$('#compAddInfo').val('');
	$('#compLandMark').val('');
	$('#complainant').val('');
	$('#emailId').val('');
	$('#alterMob').val('');
	$('#chanelSrc').val('');
	$('#emergRadio').prop('checked', false);
}
function getCompRegSaveWOSCNO(){
	 $('#failMsgWO').html('');
	 $('#failMsgWO').hide();
	 var alphaNumSpacregex = /^[0-9a-zA-Z. ]+$/;
	 var alphaNumSpacrSpeCharsegex = /^[0-9a-zA-Z.,@#()\-_\/  ]+$/;
	var consRadio="";
	consRadio=$("input[name=consRadio]:checked").val();
	if(consRadio==undefined||consRadio==null)
		consRadio="";
	if(consRadio==""){
		 $('#failMsgWO').html(' LT or HT radio button not selected... ');
		 $('#failMsgWO').show();
		  return false;
	}
	var circleWO=$('#circleWO').val().trim();
	if(circleWO==""){
		 $('#failMsgWO').html('* Please Select Circle');
		 $('#failMsgWO').show();
		 $('#circleWO').focus();
		  return false;
	}
	var mandalWO=$('#mandalWO').val().trim();
	if(mandalWO==""){
		 $('#failMsgWO').html('* Please Select Mandal');
		 $('#failMsgWO').show();
		 $('#mandalWO').focus();
		  return false;
	}
	var villWO=$('#villWO').val().trim();
	if(villWO==""){
		 $('#failMsgWO').html('* Please Select Village');
		 $('#failMsgWO').show();
		 $('#villWO').focus();
		  return false;
	}
	var areaWO=$('#areaWO').val().trim();
	if(areaWO==""){
		 $('#failMsgWO').html('* Please Select Area Type');
		 $('#failMsgWO').show();
		 $('#areaWO').focus();
		  return false;
	}
	var compType=$('#compType').val().trim();
	if(compType==""){
		 $('#failMsgWO').html('* Please Select Compliant Type');
		 $('#failMsgWO').show();
		 $('#compType').focus();
		  return false;
	}
	var subcompType=$('#subcompType').val().trim();
	if(subcompType==""){
		 $('#failMsgWO').html('* Please Select Sub Compliant Type');
		 $('#failMsgWO').show();
		 $('#subcompType').focus();
		  return false;
	}
	var poleNo=$('#poleNo').val().trim();
	if(poleNo==""){
		 $('#failMsgWO').html('* Please Enter Pole Number');
		 $('#failMsgWO').show();
		 $('#poleNo').focus();
		  return false;
	}
	 if(!alphaNumSpacregex.test(poleNo)){
		 $('#failMsgWO').html('* Pole Number allow Alphabets,number,dot and space');
		 $('#failMsgWO').show();
		 $('#poleNo').focus();
		  return false; 
	 }
	var etr=$('#etr').val().trim();
	if(etr==""){
		 $('#failMsgWO').html('* Please Enter Expected Time of Resolution');
		 $('#failMsgWO').show();
		 $('#etr').focus();
		  return false;
	}
	var newAdd=$('#newAdd').val().trim();
	if(newAdd==""){
		 $('#failMsgWO').html('* Please Enter New Address');
		 $('#failMsgWO').show();
		 $('#newAdd').focus();
		  return false;
	}
	if(!alphaNumSpacrSpeCharsegex.test(newAdd)){
		 $('#failMsgWO').html('* New Address Allow only alphabets,number,dot(.),comma(,),@#()-_ and space');
		 $('#failMsgWO').show();
		 $('#newAdd').focus();
		  return false; 
	 }
	var compAddInfo=$('#compAddInfo').val().trim();
	if(compAddInfo==""){
		 $('#failMsgWO').html('* Please Enter New Additional Complaint Info');
		 $('#failMsgWO').show();
		 $('#compAddInfo').focus();
		  return false;
	}
	if(!alphaNumSpacrSpeCharsegex.test(compAddInfo)){
		 $('#failMsgWO').html('* New Additional Info Allow only alphabets,number,dot(.),comma(,)(),@#-_ and space');
		 $('#failMsgWO').show();
		 $('#compAddInfo').focus();
		  return false; 
	 }
	var compLandMark=$('#compLandMark').val().trim();
	if(compLandMark!=''){
	if(!alphaNumSpacrSpeCharsegex.test(compLandMark)){
		 $('#failMsgWO').html('* Landmark Allow only alphabets,number,dot(.),comma(,),@#()-_ and space');
		 $('#failMsgWO').show();
		 $('#compLandMark').focus();
		  return false; 
	 }
	}
	var complainant=$('#complainant').val().trim();
	if(complainant==""){
		 $('#failMsgWO').html('* Please Enter Complainant');
		 $('#failMsgWO').show();
		 $('#complainant').focus();
		  return false;
	}
	 if(!alphaNumSpacregex.test(complainant)){
		 $('#failMsgWO').html('* Complainant allow only alphabets,number,dot and space');
		 $('#failMsgWO').show();
		 $('#complainant').focus();
		  return false; 
	 }
	var emailId=$('#emailId').val().trim();
	var mailformat = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
	if(emailId!=''){
		if(!emailId.trim().match(mailformat)){
			 $('#failMsgWO').html('* Invalid Email ID !');
			 $('#failMsgWO').show();
			 $('#emailId').focus();
			  return false; 
		 }
	}
	var callingNo=$('#callingNo').val().trim();
	if(callingNo==""){
		 $('#failMsgWO').html('* Please Enter Calling Number');
		 $('#failMsgWO').show();
		 $('#callingNo').focus();
		  return false;
	}
	var regdMob=$('#regdMob').val().trim();
	var alterMob=$('#alterMob').val().trim();
	var chanelSrc=$('#chanelSrc').val().trim();
	var emergRadio="";
	emergRadio=$("input[name=emergRadio]:checked").val();
	if(emergRadio==undefined||emergRadio==null)
		emergRadio="";
	
	var returnFlag=confirm("Do you want to Save Complaint .");
	if(returnFlag){
		$('#compRegSaveDiv').hide();
		$('#compRegSaveResDiv').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var formData = new FormData();	
	 formData.append("consRadio", consRadio);
	 formData.append("circleWO", circleWO);
	 formData.append("mandalWO", mandalWO);
	 formData.append("villWO", villWO);
	 formData.append("areaWO", areaWO);
	 formData.append("compType", compType);
	 formData.append("subcompType", subcompType);
	 formData.append("poleNo", poleNo);
	 formData.append("etr", etr);
	 formData.append("newAdd", newAdd);
	 formData.append("compAddInfo", compAddInfo);
	 formData.append("compLandMark", compLandMark);
	 formData.append("complainant", complainant);
	 formData.append("emailId", emailId);
	 formData.append("callingNo", callingNo);
	 formData.append("regdMob", regdMob);
	 formData.append("alterMob", alterMob);
	 formData.append("chanelSrc", chanelSrc);
	 formData.append("emergRadio", emergRadio);
	  	
	 var URL = 'getCompRegSaveWO';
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
					$('#compRegSaveResDiv').html(response);
				}else{
					$('#compRegSaveResDiv').html(response+'<span><button type="button" style="float:right;" class="btn btn-success" onclick="getBackReg()">Back</button></span>');
				}
			}
		});
	}
	
}

function getPendingDispatch(compId){
	$('#compPenDisDiv').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var formData = new FormData();	
	 formData.append("compId", compId);
	 var URL = 'getPendingDispatch';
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
				$('#compPenDisDiv').html(response);
			}
		});
}