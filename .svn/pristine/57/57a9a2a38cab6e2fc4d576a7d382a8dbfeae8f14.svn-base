<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<style>
table {
	display: block;
	overflow-x: auto;
	white-space: nowrap;
}
th{
    outline: none;
    font-family: Book Antiqua !important;
    cursor: pointer;
    background-repeat: no-repeat;
    background-position: center right;
    border-bottom: none;
    text-align: center;
    background-color: rgba(72, 98, 168);
    color: #fff;
    padding-top: 15px;
    padding-bottom: 15px;
    position: sticky;
    padding: 10px 18px;
    font-weight: bold;
    border-bottom: 1px solid #ddd !important;
    box-sizing: content-box;
    border: 1px solid #dee2e6;
}
/* td{
border-color: #f6f6f6;
    position: sticky;
    padding: 8px 10px;
    box-sizing: content-box;
    vertical-align: middle;
        border-top: none;
    font-family: Book Antiqua !important;
        border: 1px solid #dee2e6;
} */
td {
    border-color: #f6f6f6;
    position: sticky;
    padding: 6px 10px;
    box-sizing: content-box;
    vertical-align: middle;
    border-top: none;
    font-family: system-ui;
    border: 1px solid #dee2e6;
    font-size: 13px;
    }
thead {
 position: sticky;
 top:0; 
 z-index: 100; 
 
}
tfoot {
 position: sticky;
 bottom:0; 
 z-index: 100; 
}
.element {
  margin-bottom: 4px;    /* mb-1 */
  margin-top: 4px;      /* mt-1 */
  border-radius: 4px;   /* w3-round */
  background-color: #f1f1f1;  /* ws-grey */
  border: 1px solid #ccc;     /* w3-border */
}
</style>
</head>
<body>
<div class="table-responsive" >
           <div class="row"><div class="col-md-12"><button id="backBtn" class="btn btn-primary mr-1" onclick="getBack();">Back</button></div></div>
<!-- 							<div class="listDiv" style="overflow: auto;text-align: center;"> -->
								<c:choose>
									<c:when test='${not empty resList}'>
<!-- 									<div style="display: inline-block; width: auto; margin: 0 auto;"> -->
								 		<table  style="overflow: unset;margin: 0 auto;" id="exportTable">
												<thead class="tbl-header">
													<tr>
														 <th style="width:0%;">Sl. No.</th>
														 <th style="width:0%;">Reading Date</th>
														 <th style="width:0%;">Service Number</th>
														 <th style="width:0%;">Area Name</th>
														 <th style="width:0%;">SC CAT</th>
														 <th style="width:0%;">Category</th>
														<!--<th style="width:0%;">Category Id</th> -->
														 <th style="width:0%;">Load</th>
														 <th style="width:0%;">Load Type</th>
														 <th style="width:0%;">Phase</th>
														 <th style="width:0%;">Organization Name</th>
														 <th style="width:0%;">Dept. Name</th>
														 <th style="width:0%;">Govt. Type</th>
														 <th style="width:0%;">Meter S.No.</th>
														 <th style="width:0%;">SLOT-1<br>( 00:00 - 08:00 )</th>
														 <th style="width:0%;">SLOT-3<br>( 20:00 - 24:00 )</th>
														 <th style="width:0%;">Consumption</th>
														 <th style="width:0%;">Revenue Impact</th>
													</tr>
													</thead>
													<tbody>
													<c:forEach items="${resList}" var="element" varStatus="slNo">
														<tr>
															<td style="text-align: center;">${slNo.index+1}</td>
															<td style="text-align: center;">${element.TS_DD}</td>
															<td style="text-align: center;">${element.SCNO}</td>
															<td style="text-align: left;">${element.AREA_NAME}</td>
															<td style="text-align: center;">${element.SCCAT}</td>
															<td style="text-align: left;">${element.CAT}</td>
															<td style="text-align: center;">${element.LOAD}</td>
															<td style="text-align: center;">${element.LOAD_TYPE}</td>
															<td style="text-align: center;">${element.PHASE}</td>
															<td style="text-align: left;">${element.ORG_NAME}</td>
															<td style="text-align: left;">${element.DEPT_NAME}</td>
															<td style="text-align: left;">${element.GOVT_TYPE}</td>
															<td style="text-align: center;">${element.MSN}</td>
															<td style="text-align: center;">${element.SLOT1_0_8}</td>
															<td style="text-align: center;">${element.SLOT3_20_24}</td>
															<td style="text-align: center;">${element.CONSUMPTION}</td>
															<td style="text-align: center;">${element.REVENUE_IMPACT}</td>
														</tr>
													</c:forEach>
													</tbody>	
													</table>
<!-- 													</div> -->
									</c:when>
									<c:otherwise>
									<div class="header-text errorMsg">No Details Found.</div>
									</c:otherwise>
									</c:choose>
<!-- 									</div> -->
</div>
</body>
</html>									