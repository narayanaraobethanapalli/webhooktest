<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Smart Meters - Dashboard</title>
    <jsp:include page="../plugins.jsp" />

    <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
    <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.js"></script>    

    <style>
        #borderId {
            background-color: #E7E9EB;
            border-radius: 5px;
            padding: 0.01em 16px;
            margin: 20px 0;
            box-shadow: 0 2px 4px rgba(0,0,0,0.16), 0 2px 10px rgba(0,0,0,0.12) !important;
        }
        .date-picker {
/*             background-image: url("resources/images/Calendar-128.png"); */
            background-repeat: no-repeat;
            padding-left: 30px !important;
            background-position: 5px center;
            background-size: 20px 20px;
            text-align: center;
        }
        span.red { color: #F50606; }
        

    </style>

    <script type="text/javascript">
        $(function () {
        	
            $("#fromdatepicker").datepicker({
                changeMonth: true,
                changeYear: true,
                showButtonPanel: true,
                dateFormat: 'M-yy',
                maxDate: new Date(),
                onClose: function (dateText, inst) {
                    var month = $("#ui-datepicker-div .ui-datepicker-month :selected").val();
                    var year = $("#ui-datepicker-div .ui-datepicker-year :selected").val();
                    $(this).datepicker('setDate', new Date(year, month, 1));
                }
            });

            $("#fromdatepicker").focus(function () {
                $(".ui-datepicker-calendar").hide();
            });

            getDTRsDashboardList();
        });

        function getDTRsDashboardList() {
            var datepic = $('#fromdatepicker').val();
            var voltageType = '${voltageType}';
            var phase = '${phase}';
            var circle = '${circle}';
            var division = '${division}';
            var subdivision = '${subdivision}';
            
            if (datepic === '' || datepic === null) {
                alert("Please Select Month");
                $('#fromdatepicker').focus();
                return false;
            }

            var URL = 'getServiceConnectionAnalysisList';
            var params = encodeURI('month=' + datepic.toUpperCase() +'&voltageType=' + voltageType + '&phase=' + phase+'&circle='+circle+'&division='+division+"&subdivision="+subdivision);

            $('#listdata').html('<div align="center"><img src="../assets/new/img/lg.dual-ring-loader.gif" ></div>');

            $('#submitBtn').prop('disabled', true);
            $('#fromdatepicker').prop('disabled', true);

            $.ajax({
                url: URL,
                type: 'GET',
                data: params,
                success: function (response) {
                    $('#listdata').html(response);
                    $('#submitBtn').prop('disabled', false);
                    $('#fromdatepicker').prop('disabled', false);
                },
                error: function () {
                    $('#submitBtn').prop('disabled', false);
                    $('#fromdatepicker').prop('disabled', false);
                }
            });
        }
    </script>
</head>
<body>
    <div class="position-relative bg-white d-flex p-0">
        <div class="sidebar pe-4 pb-3"><jsp:include page="../sideMenu.jsp" /></div>
        <div class="content w-100">
            <jsp:include page="../header.jsp" />
            <div class="content-main" style="min-height: 100%;">
                <div class="card">
                    <div class="card-body">
                        <h4 class="pageHeading">Service Connection Analysis ${voltageType} Voltage (${phase} Phase SCs)</h4>
                        <div id="borderId">
                        <div class="row" style="display: flex; justify-content: center; margin-bottom: 15px;">
                            <div class="col-md-2" >
                                <label class="labelFonts"><b>Select Month <span class="red">*</span></b></label><br>
                                <c:set var="now" value="<%=new java.util.Date(new java.util.Date().getYear(), new java.util.Date().getMonth(), 1)%>" />
                                <c:choose>
                                    <c:when test="${empty month}">
                                        <input type="text" id="fromdatepicker" name="fromdatepicker" readonly="readonly"
                                            class="form-control text-center date-picker"
                                            style="width: 140px;"
                                            value='<fmt:formatDate type="date" pattern="MMM-yyyy" value="${now}"/>'
                                            placeholder="Select Month" />
                                    </c:when>
                                    <c:otherwise>
                                        <input type="text" id="fromdatepicker" name="fromdatepicker" readonly="readonly"
                                            class="form-control text-center date-picker"
                                            style="width: 140px;"
                                            value='${month}' placeholder="Select Month" />
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="col-md-2 submitBtn" style="margin-left: 10px;">
                                <button type="button" id="submitBtn" class="btn btn-primary mr-1 cls-submit" onclick="getDTRsDashboardList()">Submit</button>
                            </div>
                        </div>

                        
                    </div>
                    <div id="listdata" class="mt-4" style="min-height: 200px;">&nbsp;</div>
                </div>
            </div>
            <jsp:include page="../footer.jsp" />
        </div>
        <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
    </div>
</body>
</html>
