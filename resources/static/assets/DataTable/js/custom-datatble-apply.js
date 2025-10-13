$(document).ready(function() {


	/**  Custom Bootstrap Datepicker code   ****/

	$(".datePickerCustom").datepicker({
		autoclose: true,
		pickTime: false,
		locale: 'de',
		format: 'dd-mm-yyyy',
		// startDate: new Date(),
		endDate: new Date(),
		todayHighlight: true

	});


	$(".datePickerCustom-futureDates").datepicker({
		autoclose: true,
		pickTime: false,
		locale: 'de',
		format: 'dd-mm-yy',
		startDate: new Date(),
		//endDate: new Date(),
		todayHighlight: true

	});

});


function intilizeMyCustomDatePicker(dateFormat, mindate, maxdate) {

	var dtformat = (dateFormat != null && dateFormat != undefined && dateFormat != '') ? dateFormat : 'yyyy-mm-dd';
	var mnDate = (mindate != null && mindate != undefined && mindate != '') ? mindate : new Date();
	var mxDate = (maxdate != null && maxdate != undefined && maxdate != '') ? maxdate : new Date();


	$(".datePickerCustom-customized").datepicker({
		autoclose: true,
		pickTime: false,
		locale: 'de',
		format: dtformat,
		startDate: new Date(mnDate),
		endDate: new Date(mxDate),
		todayHighlight: true

	});
}

function getDateObjWithCustomDateFormat(inputDateFormat, dateStr) {

	try {
		var dtformat = (inputDateFormat != null && inputDateFormat != undefined && inputDateFormat != '') ? inputDateFormat : null;
		var date = (dateStr != null && dateStr != undefined && dateStr != '') ? dateStr : null;

		if (dtformat != null && date != null) {
			if (dtformat == "dd-MM-yyyy") {
				var parts = date.split('-');
				var GivenDateIssue = new Date(parts[2], parts[1] - 1, parts[0]);
				return GivenDateIssue;

			} else if (dtformat == "yyyy-MM-dd") {
				var parts = date.split('-');
				var GivenDateIssue = new Date(parts[0], parts[1] - 1, parts[2]);
				return GivenDateIssue;
			} else {
				return null;
			}
		} else {
			return 'Date/Date Format is not valid';
		}
	} catch (err) {
		console.log(err);
		return 'Exception occurred at Date Conversion';
	}
}




