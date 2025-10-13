function radioFunction(radVal,moduleId,moduleName) {
	
	 var formData = new FormData();
	 formData.append("moduleId", moduleId);
	 formData.append("radVal", radVal);
	 formData.append("moduleName", moduleName);
	 
	 
	 $('#resDiv').html('');
	 
	 var URL = 'changeReportmenu';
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
	 }


function addnewReport(){
	//alert("test"+$('#submoduleId').val());
	var newReport =$('#newReport').val();
	if(newReport == null || newReport.trim() === ''){
		$('#failMsg').html('Please enter Report Name!');
		$('#failMsg').show();
		$('#newReport').val('');
		return false;
	}
	var newReportUrl=$('#newReportUrl').val();
	if(newReportUrl == null || newReportUrl.trim() === ''){
		$('#failMsg').html('Please enter Rpert URL!');
		$('#failMsg').show();
		$('#newReportUrl').val('');
		return false;
	}
	 var submoduleId=$('#submoduleId').val();
	 if(submoduleId == null || submoduleId.trim() === ''){
			$('#failMsg').html('Please Select SubModule List !');
			$('#failMsg').show();
			$('#submoduleId').val('');
			return false;
		}
	var returnVAl=confirm("Do you want to Sumbit?");
	if(returnVAl){
	
	 var moduleId=$('#moduleId').val();
	 var moduleName=$('#moduleName').val();
	 
//	 alert($('#moduleId').val());
	 var formData = new FormData();	
	     formData.append("moduleId", moduleId);
		 formData.append("newReport", newReport);
		 formData.append("moduleName", moduleName);
		 formData.append("newReportUrl", newReportUrl);
		 formData.append("submoduleId", submoduleId);
		 
		 
		 
	 var URL = 'savenewReport';
	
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
				alert(response);
				getHomeTab('home',moduleId,moduleName);
				getotherTab('addReport',moduleId);
			
			}
			});
}
}


function editnewReport(){
	
	 var submoduleId=$('#submoduleId').val().trim();
	 if(submoduleId == ""){
			$('#failMsg').html('Please Select SubModule Name !');
			$('#failMsg').show();
			$('#submoduleId').focus();
			return false;
		}
	 
	 var reportList=$('#reportList').val().trim();
	 if(reportList == ""){
			$('#failMsg').html('Please Select Existing Report Name !');
			$('#failMsg').show();
			$('#submoduleId').focus();
			return false;
		}
	var reportUrl =$('#reportUrl').val().trim();
	var newReport =$('#newReport').val().trim();
	var newReportUrl=$('#newReportUrl').val().trim();
	var oldreportname=$('#oldreportname').val().trim();
	
	if(newReport == "" && newReportUrl == ""){
		alert("if");
		$('#failMsg').html('Please enter New Report Name and/or New Report URL!');
		$('#failMsg').show();
		return false;
	}
	
	var returnVAl=confirm("Do you want to Sumbit?");
	if(returnVAl){
	
	 var moduleId=$('#moduleId').val();
	 var moduleName=$('#moduleName').val();
	 var reportID = $('#reportID').val().trim();
	 
	
//	 alert($('#moduleId').val());
	 var formData = new FormData();	
	     formData.append("moduleId", moduleId);
		 formData.append("newReport", newReport);
		 formData.append("moduleName", moduleName);
		 formData.append("newReportUrl", newReportUrl);
		 formData.append("submoduleId", submoduleId);
		 formData.append("reportID", reportID);
		 formData.append("oldreportUrl", reportUrl);
		 formData.append("oldreportname", oldreportname);
		 
		 
		 
		 
	 var URL = 'editnewReport';
	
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
				alert(response);
				getHomeTab('home',moduleId,moduleName);
				getotherTab('addReport',moduleId);
			
			}
			});
}
}
function deletenewReport(){
	alert("test"+$('#reportList').val());
	 var submoduleId=$('#submoduleId').val();
	 if(submoduleId == null || submoduleId.trim() === ''){
			$('#failMsg').html('Please Select SubModule List !');
			$('#failMsg').show();
			$('#submoduleId').val('');
			return false;
		}
	 var reportlist=$('#reportList').val();
	 if(reportlist == null || reportlist.trim() === ''){
			$('#failMsg').html('Please Select Reportlist!');
			$('#failMsg').show();
			$('#reportlist').val('');
			return false;
		
	 }
	var returnVAl=confirm("Do you want to Sumbit?");
	if(returnVAl){
	 var moduleId=$('#moduleId').val();
	 var moduleName=$('#moduleName').val();
//	 alert($('#moduleId').val());
	 var formData = new FormData();	
	     formData.append("moduleId", moduleId);
		 formData.append("reportid", reportlist);
		 formData.append("moduleName", moduleName);
		 formData.append("submoduleId", submoduleId);
		 
	 var URL = 'deletenewReportname';
	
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
				alert(response);
				getHomeTab('home',moduleId,moduleName);
				getotherTab('addSubModule',moduleId);
			}
			});
}
}	


function getexstingreport(){
	alert("tets"+$('#submoduleId').val());
	
	var submoduleId=$('#submoduleId').val();
	var moduleId=$('#moduleId').val();
	 var formData = new FormData();	
     formData.append("submoduleId", submoduleId);
     formData.append("moduleId", moduleId);
     
	 var URL = 'getReportlist';
		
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
				   option += '<option value="'+ response[i].fld4+'">' + response[i].fld1 + '</option>';
				}
				$('#reportList').html(option);
			}
	 });
	
}

function getexstingReport(){
	var submoduleId=$('#submoduleId').val();
	var moduleId=$('#moduleId').val();
	 var formData = new FormData();	
     formData.append("submoduleId", submoduleId);
     formData.append("moduleId", moduleId);
     
	 var URL = 'getrenameReportlist';
		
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
				   option += '<option value="'+ response[i].fld4+'~'+ response[i].fld2+'~'+ response[i].fld1 + '">' + response[i].fld1 + '</option>';
				}
				$('#reportList').html(option);
				
			
			}
	 });
	
}
function getReportUrl(){
	var reportList=$('#reportList').val();
	
	$('#reportUrl').val(reportList.split("~")[1]);
	$('#reportID').val(reportList.split("~")[0]);
	$('#oldreportname').val(reportList.split("~")[2]);
	
}


