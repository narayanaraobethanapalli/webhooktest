<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Smart Meters - Dashboard</title>
    <jsp:include page="plugins.jsp" />
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
    <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.js"></script>

    <style>
        .nav-tabs .nav-link1.active, .nav-tabs .nav-item.show .nav-link1 {
            color: white;
            background-color: #009CFF;
            border: unset;
            font-weight: bold;
            margin-bottom: -2px;
            text-decoration: none !important;
        }
        .nav-tabs .nav-link1 {
            text-decoration: none !important;
        }

        #monthPicker, #fromDate, #toDate, #singleDate { width: 140px; display: inline-block; }
        label { font-size: 13px; margin-bottom: 2px; }
        #borderId {
            background-color: #E7E9EB;
            border-radius: 5px;
            padding: 0.01em 16px;
            margin: 20px 0;
            box-shadow: 0 2px 4px 0 rgba(0, 0, 0, 0.16), 
                        0 2px 10px 0 rgba(0, 0, 0, 0.12) !important;
        }
        .form-control:disabled, .form-control:read-only {
            background-color: #ffffff;
            opacity: 1;
        }

        .table-striped>tbody>tr:nth-of-type(odd) {
            --bs-table-accent-bg: unset;
        }
    </style>
    
    <script>
    $(function () {
        const today = new Date();

        $("#monthPicker").datepicker({
            dateFormat: "M-yy",
            changeMonth: true,
            changeYear: true,
            showButtonPanel: true,
            maxDate: today,
            onClose: function(dateText, inst) {
                const month = $("#ui-datepicker-div .ui-datepicker-month :selected").val();
                const year = $("#ui-datepicker-div .ui-datepicker-year :selected").val();
                $(this).datepicker('setDate', new Date(year, month, 1));
            }
        }).focus(function () {
            $(".ui-datepicker-calendar").hide();
            $("#ui-datepicker-div").position({
                my: "left top",
                at: "left bottom",
                of: $(this)
            });
        }).datepicker("setDate", today);

        $("#singleDate").datepicker({
            dateFormat: "dd-mm-yy",
            changeMonth: true,
            changeYear: true,
            maxDate: today
        }).datepicker("setDate", today);

        $("#fromDate").datepicker({
            dateFormat: "dd-mm-yy",
            changeMonth: true,
            changeYear: true,
            maxDate: today,
            onClose: function(selectedDate) {
                $("#toDate").datepicker("option", "minDate", selectedDate);
            }
        }).datepicker("setDate", today);

        $("#toDate").datepicker({
            dateFormat: "dd-mm-yy",
            changeMonth: true,
            changeYear: true,
            maxDate: today,
            onClose: function(selectedDate) {
                $("#fromDate").datepicker("option", "maxDate", selectedDate);
            }
        }).datepicker("setDate", today);

        function toggleDateInputs(option) {
            $(".date-inputs").hide();
            if(option === "MONTH") $("#monthDiv").show();
            if(option === "RANGE") $("#rangeDiv").show();
            if(option === "DAY") $("#dateDiv").show();
        }

        $("input[name='dateOption']").on("change", function() {
            toggleDateInputs($(this).val());
        });

        function toggleDateOptions() {
            const val = $("input[name='radioVal']").val();
            if (val === "DLP") {
                $("#dateOptionDiv").show();
                $("#monthOpt").prop("checked", true);
                toggleDateInputs("MONTH");
            } else {
                $("#dateOptionDiv").hide();
                $("input[name='dateOption'][value='DAY']").prop("checked", true);
                toggleDateInputs("DAY");
            }
        }
        
        $(".nav-link1").on("click", function() {
            $(".nav-link1").removeClass("active");
            $(this).addClass("active");
            $("input[name='radioVal']").val($(this).data("value"));
            toggleDateOptions();
            $("#result-container").empty();
        });

        toggleDateOptions();

        $("form").on("submit", function(e) {
            e.preventDefault();
            const $btn = $(this).find("button[type='submit']");
            $btn.prop("disabled", true);
            $("#result-container").html(""); 
            $("#loaderDiv").css("display", "block");

            const scNo = $("#sc-search").val().trim();
            const radioVal = $("input[name='radioVal']").val();
            const dateOption = $("input[name='dateOption']:checked").val();
            const params = { scNo, radioVal, dateOption };

            if (dateOption === "MONTH") params.month = $("#monthPicker").val();
            if (dateOption === "RANGE") {
                params.fromDate = $("#fromDate").val();
                params.toDate = $("#toDate").val();
            }
            if (dateOption === "DAY") params.date = $("#singleDate").val();

            if (!scNo) { 
                alert("Enter SC No / UKSC No / Meter No."); 
                $btn.prop("disabled", false);
                $("#loaderDiv").css("display", "none");
                return; 
            }

            $.ajax({
                url: "getLoadProfilesList",
                type: "GET",
                data: params,
                success: function(response) { 
                    $("#result-container").html(response); 
                },
                error: function() { 
                    $("#result-container").html("<div class='alert alert-danger'>Error loading data</div>"); 
                },
                complete: function() {
                    $btn.prop("disabled", false);
                    $("#loaderDiv").css("display", "none");
                }
            });
        });
    });
    </script>
</head>
<body>
    <div class="position-relative bg-white d-flex p-0">
        <div class="sidebar pe-4 pb-3"><jsp:include page="sideMenu.jsp" /></div>
        <div class="content w-100">
            <jsp:include page="header.jsp" />
            <div class="content-main" style="min-height: 100%;">
                <div class="card">
                    <div class="card-body">
                        <h4 class="pageHeading">Load Profiles</h4>
                        <div id="borderId">
                            <div class="d-flex justify-content-center pt-3">
                                <form class="row g-3 justify-content-center text-center" style="display: flex; align-items: flex-end;">
                                    <input type="hidden" name="radioVal" value="DLP">
                                    <ul class="nav nav-tabs justify-content-center mb-3">
                                        <li class="nav-item">
                                            <a class="nav-link1 active" href="#" data-value="DLP">DLP</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link1" href="#" data-value="BLP">BLP</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link1" href="#" data-value="BPP">BPP</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link1" href="#" data-value="IP">IP</a>
                                        </li>
                                    </ul>
                                    <div class="col-md-4 col-sm-12 mt-3" style="display: flex; flex-direction: column; align-items: center;">
                                        <label for="sc-search" class="form-label">SC No / UKSC No / Meter No.</label>
                                        <input type="text" class="form-control" id="sc-search" name="scNo" placeholder="Enter SC No / UKSC No / Meter No." pattern="[A-Za-z0-9]+" title="Only alphanumeric characters allowed" required>
                                    </div>
                                    <div class="col-md-4 col-sm-12 mt-3" id="dateOptionDiv">
                                        <div class="form-check form-check-inline mx-2">
                                            <input class="form-check-input" type="radio" name="dateOption" id="monthOpt" value="MONTH">
                                            <label class="form-check-label" for="monthOpt">Month</label>
                                        </div>
                                        <div class="form-check form-check-inline mx-2">
                                            <input class="form-check-input" type="radio" name="dateOption" id="rangeOpt" value="RANGE">
                                            <label class="form-check-label" for="rangeOpt">Range</label>
                                        </div>
                                        <div class="form-check form-check-inline mx-2">
                                            <input class="form-check-input" type="radio" name="dateOption" id="dateOpt" value="DAY">
                                            <label class="form-check-label" for="dateOpt">Day</label>
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-sm-12 date-inputs mt-2 pt-2 text-center" id="monthDiv">
                                        <label for="monthPicker" class="form-label d-block">Select Month</label>
                                        <input type="text" class="form-control text-center" id="monthPicker" readonly autocomplete="off">
                                    </div>

                                    <div class="col-md-4 col-sm-12 date-inputs mt-2" id="rangeDiv">
                                        <div class="row justify-content-center">
                                            <div class="col-md-6 text-center">
                                                <label for="fromDate" class="form-label d-block">From Date</label>
                                                <input type="text" class="form-control text-center" id="fromDate" readonly autocomplete="off">
                                            </div>
                                            <div class="col-md-6 text-center">
                                                <label for="toDate" class="form-label d-block">To Date</label>
                                                <input type="text" class="form-control text-center" id="toDate" readonly autocomplete="off">
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-sm-12 date-inputs mt-2 text-center" id="dateDiv">
                                        <label for="singleDate" class="form-label d-block">Select Date</label>
                                        <input type="text" class="form-control text-center" id="singleDate" readonly autocomplete="off">
                                    </div>

                                    <div class="col-md-4 mt-2 p-4">
                                        <button type="submit" class="btn btn-primary px-2 py-1">Submit</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                        <div id="loaderDiv" style="display: none;" align="center"><img src="assets/new/img/lg.dual-ring-loader.gif" style="width:150px;"></div>
                        <div id="result-container" class="mt-4"></div>
                    </div>
                </div>
            </div>
            <jsp:include page="footer.jsp" />
        </div>
        <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
    </div>
</body>
</html>
