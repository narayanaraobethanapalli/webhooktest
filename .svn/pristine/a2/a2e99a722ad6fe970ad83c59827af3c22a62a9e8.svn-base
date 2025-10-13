<div class="table-responsive">
    <c:choose>
        <c:when test="${not empty loadProfiles}">
            <table class="table table-bordered table-striped">
                <thead class="tbl-header">
                    <tr class="table-primary text-center">
                        <th>SCNO</th>
                        <th>UKSCNO</th>
                        <th>Name</th>
                        <th>Category</th>
                        <th>Phase</th>
                        <th>Contracted Load</th>
                        <th>ERO</th>
                        <th>Circle</th>
                        <th>Division</th>
                        <th>Sub Division</th>
                        <th>Section</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${loadProfiles}">
                        <tr class="text-center">
                            <td>${row['SCNO']}</td>
                            <td>${row['UKSCNO']}</td>
                            <td>${row['NAME']}</td>
                            <td>${row['CATEGORY']}</td>
                            <td>${row['PHASE']}</td>
                            <td>${row['CONTRACTED_LOAD']}</td>
                            <td>${row['ERO_NAME']}</td>
                            <td>${row['CIRCLE_NAME']}</td>
                            <td>${row['DIVISION_NAME']}</td>
                            <td>${row['SUBDIV_NAME']}</td>
                            <td>${row['SECTION_NAME']}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <table class="table table-bordered table-striped">
                <tr>
                    <td colspan="11" class="text-center">No data found</td>
                </tr>
            </table>
        </c:otherwise>
    </c:choose>
</div>