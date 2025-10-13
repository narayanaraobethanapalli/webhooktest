function getCompDispData(circle,selectionName,selectionId,selectionType){
	$('#list-1').hide();
	$('#disSubDiv').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var formData = new FormData();	
	 formData.append("circle", circle);
	 formData.append("selectionName", selectionName);
	 formData.append("selectionId", selectionId);
	 formData.append("selectionType", selectionType);
	  	
	 var URL = 'getCompDispDataSec';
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
				$('#disSubDiv').html(response);
			}
		});
}
function getBackDis(circle,selectionName,selectionId,selectionType){
	$('#list-1').show();
	$('#disSubDiv').html('');
}
function getCompDispDataDetails(circle,prevselectionName,prevselectionId,selectionType,selectionName,selectionId){
	$('#compsecwise').html('<div class="loaderDisplay" align="center"><img src="assets/images/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	var formData = new FormData();	
	 formData.append("circle", circle);
	 formData.append("prevselectionName", prevselectionName);
	 formData.append("prevselectionId", prevselectionId);
	 formData.append("selectionType", selectionType);
	 formData.append("selectionName", selectionName);
	 formData.append("selectionId", selectionId);
	  	
	 var URL = 'getCompDispDataDetails';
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
				$('#compsecwise').html(response);
			}
		});	
}