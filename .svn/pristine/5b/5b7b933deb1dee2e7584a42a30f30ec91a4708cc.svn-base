function addnewSubModule(){
//	alert("test"+$('#newSubModule').val());
	var newSubModule =$('#newSubModule').val();
	if(newSubModule == null || newSubModule.trim() === ''){
		$('#failMsg').html('Please enter SubModule Name!');
		$('#failMsg').show();
		$('#newSubModule').val('');
		return false;
	}
	var returnVAl=confirm("Do you want to Sumbit?");
	if(returnVAl){
	 var moduleId=$('#moduleId').val();
	 var moduleName=$('#moduleName').val();
	 
//	 alert($('#moduleId').val());
	 var formData = new FormData();	
	     formData.append("moduleId", moduleId);
		 formData.append("newSubModule", newSubModule);
		 formData.append("moduleName", moduleName);
		 
		 
		 
	 var URL = 'saveSubModuleName';
	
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



function radioFunction(radVal,moduleId,moduleName) {
	 var formData = new FormData();
	 formData.append("moduleId", moduleId);
	 formData.append("radVal", radVal);
	 formData.append("moduleName", moduleName);
	 
	 
	 $('#resDiv').html('');
	 
	 var URL = 'changeSubmodule';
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


function renameSubModule(){
	var renameSubModule =$('#renameSubModule').val();
	if(renameSubModule == null || renameSubModule.trim() === ''){
		$('#failMsg').html('Please enter New SubModule Name!');
		$('#failMsg').show();
		$('#newSubModule').val('');
		return false;
	}
	var returnVAl=confirm("Do you want to Sumbit?");
	if(returnVAl){
	 var moduleId=$('#moduleId').val();
	 var submoduleId=$('#submoduleId').val();
	 var moduleName=$('#moduleName').val();
//	 alert($('#moduleId').val());
	 var formData = new FormData();	
	     formData.append("moduleId", moduleId);
	     formData.append("submoduleId", submoduleId);
		 formData.append("renameSubModule", renameSubModule);
		 formData.append("moduleName", moduleName);
		 
		 
	 var URL = 'editSubModuleName';
	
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


function deleteSubModule(){
	var existingsubmodid =$('#existingsubmodid').val();
	if(existingsubmodid == null || existingsubmodid.trim() === ''){
		$('#failMsg').html('Please Select any Name !');
		$('#failMsg').show();
		$('#newSubModule').val('');
		return false;
	}
	var returnVAl=confirm("Do you want to Sumbit?");
	if(returnVAl){
	 var moduleId=$('#moduleId').val();
	 var moduleName=$('#moduleName').val();
//	 alert($('#moduleId').val());
	 var formData = new FormData();	
	     formData.append("moduleId", moduleId);
		 formData.append("existingsubmodid", existingsubmodid);
		 formData.append("moduleName", moduleName);
		 
	 var URL = 'deleteSubModuleName';
	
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
