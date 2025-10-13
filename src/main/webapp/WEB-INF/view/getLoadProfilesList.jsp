<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<%@ include file="loadProfilesTable.jsp" %>


<c:choose>
    <c:when test="${radioVal eq 'DLP'}">
        <jsp:include page="dlpLoadProfileChartTable.jsp" />
    </c:when>
    <c:when test="${radioVal eq 'BLP_SP'}">
        <jsp:include page="blpspLoadProfileChartTable.jsp" />
    </c:when>
    <c:when test="${radioVal eq 'BLP_TP'}">
        <jsp:include page="blptpLoadProfileChartTable.jsp" />
    </c:when>
    <c:when test="${radioVal eq 'BPP_SP'}">
        <jsp:include page="bppspLoadProfileChartTable.jsp" />
    </c:when>
     <c:when test="${radioVal eq 'BPP_TP'}">
        <jsp:include page="bpptpLoadProfileChartTable.jsp" />
    </c:when>
     <c:when test="${radioVal eq 'IP_SP'}">
        <jsp:include page="ipspLoadProfileChartTable.jsp" />
    </c:when>
     <c:when test="${radioVal eq 'IP_TP'}">
        <jsp:include page="iptpLoadProfileChartTable.jsp" />
    </c:when>
</c:choose>

