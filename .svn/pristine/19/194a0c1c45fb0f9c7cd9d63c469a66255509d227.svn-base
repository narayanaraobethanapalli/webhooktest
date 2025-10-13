function validateOtp(){
	var username = $('form#loginform #phno').val();
	if(username == undefined || username.trim() === ''){
		$('#failMsg').html('Please enter mobile number!');
		$('#failMsg').show();
		$('form#loginform #phno').val('');
		return false;
	}
	if(username.trim().length != 10){
		$('#failMsg').html('Please enter valid mobile number!');
		$('#failMsg').show();
		$('form#loginform #phno').val('');
		return false;
	}
	var password = $('form#loginform #captchVal').val();
	if(password == undefined || password.trim() === ''){
		$('#failMsg').html('Please enter captch!');
		$('#failMsg').show();
		$('form#loginform #captchVal').val('');
		return false;
	}
	var otpVal = $('form#loginform #otpVal').val();
	if(otpVal == undefined || otpVal.trim() === ''){
		$('#failMsg').html('Please enter otpVal!');
		$('#failMsg').show();
		$('form#loginform #otpVal').val('');
		return false;
	}
	$('#loginDiv').hide();
	$('#otpDiv').hide();
	$('#otpBtnDiv').hide();
	$('#dvLoading').show();
	$('#dvLoading').html('<div class="loaderDisplay" align="center"><img src="assets/new/img/lg.dual-ring-loader.gif" style="width:150px;"></div>');
	 encryptData(username,password);
}
  function encryptData(username,password){
	var usernameEncyption = Encrypt(username);
	var passwordEncription = Encrypt(password);
	
	$('form#loginform #phno').val(usernameEncyption);
	$('form#loginform #captchVal').val(passwordEncription);
	
	 
	$('#loginform').attr('action', 'loginvalidate');
	$('#loginform').submit();
}

function Encrypt(plainText)
{
	var iv = "00000000000000000000000000000000";
	var salt = "00000000000000000000000000000000";
	var keySize = 128;
	var iterationCount = 10000;
	var passPhrase = "eP_SmW@apepdcl";
	var aesUtil = new AesUtil(keySize, iterationCount);
	var encrypt = aesUtil.encrypt(salt, iv, passPhrase, plainText);
	return encrypt;	    
}

function dataClear(){
	$('form#loginform #phno').val('');
	$('form#loginform #captchVal').val('');
}