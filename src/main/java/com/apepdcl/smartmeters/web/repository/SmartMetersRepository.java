package com.apepdcl.smartmeters.web.repository;

import java.util.List;
import java.util.Map;

public interface SmartMetersRepository {
	
	boolean checkOnlyContactsEmployee(String phno) throws Exception;
	List<Map<String, Object>> getLoadProfilesDataBySC(String scNo) throws Exception;
	List<Map<String, Object>> getloadProfileDataList(Map<String, Object> mapObj) throws Exception;
	
	String saveSmLoginData(Map<String, Object> compObj) throws Exception;
	boolean updateSmLoginData(Map<String, Object> compObj) throws Exception;
	List<Map<String, Object>> getOfficeMasterDropDownDataList(Map<String, String> reqMap) throws Exception;
	
	List<Map<String, Object>> getServiceConnectionAnalysisList(Map<String, Object> dataObj) throws Exception;
	List<Map<String, Object>> getServiceConnectionAnalysisSlotsList(Map<String, Object> dataObj) throws Exception;
	List<Map<String, Object>> getServiceConnectionAnalysisSlotsListDayWise(Map<String, Object> dataObj) throws Exception;
	List<Map<String, Object>> getServiceConnectionAnalysisSlotsListDetails(Map<String, Object> dataObj) throws Exception;
	List<Map<String, Object>> getvoltageMissingServicesCTReport(Map<String, String> reqMap);
	List<Map<String, Object>> getvoltageMissingServicesCTCountReport(Map<String, String> reqMap);
	List<Map<String, Object>> getvoltageMissingCTSlots(Map<String, String> reqMap);
	List<Map<String, Object>> getCurrentMissingServicesCTCountReport(Map<String, String> reqMap);
	List<Map<String, Object>> getCurrentMissingCTSlots(Map<String, String> reqMap);

	
	List<Map<String, Object>> getSmartMeterValidationsReportData(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMeterDcRcData(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMeterDcRcSubReport(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMeterRcData(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMeterReconnectionDaysSubData(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMeterComplaintsData(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMeterComplaintsSubData(Map<String, String> reqMap);
	List<Map<String, Object>> getFdrDtrNewChargeReportData(Map<String, String> reqMap);
	List<Map<String, Object>> getFdrDtrNewChargeSubReport(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMetersMrtReport(Map<String, String> reqMap);
	List<Map<String, Object>> getSmartMetersMrtSubReport(Map<String, String> reqMap);
	List<Map<String, Object>> getDailyConsumptionNegCountReport(Map<String, String> reqMap);
	List<Map<String, Object>> getSmStreetLightsOrGovtDetailsOnClickServiceNo(Map<String, Object> reqMap);
	List<Map<String, Object>> getDtrSaidiSaifiReport(Map<String, String> reqMap);
	List<Map<String, Object>> getDtrAnalysisReport(Map<String, String> reqMap);
	List<Map<String, Object>> getDtrAnalysisReportSubReport(Map<String, String> reqMap);
	List<Map<String, Object>> getTotalPrepaidServicesReport(Map<String, String> reqMap);
	List<Map<String, Object>> getPrepaidServiceNumbersListByCircleDivisionId(Map<String, String> reqMap);
	List<Map<String, Object>> getPrepaidDailyLedgerReportByScNo(Map<String, String> reqMap);
}
