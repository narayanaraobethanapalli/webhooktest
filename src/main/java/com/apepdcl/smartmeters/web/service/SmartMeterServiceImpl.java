package com.apepdcl.smartmeters.web.service;

import java.net.InetAddress;
import java.net.UnknownHostException;
import java.text.SimpleDateFormat;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeFormatterBuilder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import com.apepdcl.smartmeters.web.repository.SmartMetersRepository;
import com.apepdcl.smartmeters.web.util.DMSHttpClient;
import com.apepdcl.smartmeters.web.util.OTP;
import com.apepdcl.smartmeters.web.util.SMUtility;
import com.apepdcl.smartmeters.web.util.SmartMetersConstants;
import com.google.gson.Gson;


@Service
public class SmartMeterServiceImpl implements SmartMeterService{

	Logger logger = LogManager.getLogger(this.toString());
	
	@Autowired
	private SmartMetersRepository smartMetersRepository;
	
	@Autowired
	SMUtility smUtility;
	
	@Value("${sms.fastsms_url}")
	private String smsFastsms_url ;
	
	@Override
	public String getClientIpAddress(HttpServletRequest request) {
		 String ip = request.getHeader("X-Forwarded-For");  
		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
		        ip = request.getHeader("Proxy-Client-IP");  
		    }  
		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
		        ip = request.getHeader("WL-Proxy-Client-IP");  
		    }  
		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
		        ip = request.getHeader("HTTP_X_FORWARDED_FOR");  
		    }  
//		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
//		        ip = request.getHeader("HTTP_X_FORWARDED");  
//		    }  
//		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
//		        ip = request.getHeader("HTTP_X_CLUSTER_CLIENT_IP");  
//		    }  
//		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
//		        ip = request.getHeader("HTTP_CLIENT_IP");  
//		    }  
//		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
//		        ip = request.getHeader("HTTP_FORWARDED_FOR");  
//		    }  
//		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
//		        ip = request.getHeader("HTTP_FORWARDED");  
//		    }  
//		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
//		        ip = request.getHeader("HTTP_VIA");  
//		    }  
//		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
//		        ip = request.getHeader("REMOTE_ADDR");  
//		    }  
		    if (ip == null || ip.length() == 0 || ip.equalsIgnoreCase("unknown")) {  
		        ip = request.getRemoteAddr();  
		    }  
		    return ip;  
    }
	
	@Override
	public String sendOtptoEndUser(Map<String, Object> reqMap, HttpSession session) throws Exception {
		String res = "";
		String res2="";
		String ipAddress ="";	
		String mobileNum=null;
		mobileNum=reqMap.get("phno").toString();
		if(mobileNum.trim().length()==10&&(mobileNum.startsWith("9")||mobileNum.startsWith("8")||mobileNum.startsWith("7")||mobileNum.startsWith("6"))) {
		String id=smartMetersRepository.saveSmLoginData(reqMap);
		boolean isEmp=smartMetersRepository.checkOnlyContactsEmployee(mobileNum);
		if (id!=null) {
			if(isEmp) {
			int otpValue = OTP.generateOTP();
			System.out.println("otpValue::" + otpValue);
			String msg = otpValue + " is the OTP for Operating SM Reports of Smart Meter Services - APEPDCL.";
			try {
				DMSHttpClient dms = new DMSHttpClient();
		        try {
		            InetAddress inetAddress = InetAddress.getLocalHost();
		            ipAddress =  inetAddress.getHostAddress(); // returns current Server IP address as String
		        } catch (UnknownHostException e) {
		            e.printStackTrace();
		            ipAddress="";
		        }
				//For development only - developers ip address to skip otp
				List<String> authorizedUser = Arrays.asList("10.150.250.199","10.150.250.27","10.150.250.89");
				if(authorizedUser.contains(ipAddress)) {
					res="success";
					res2 = "OTP is "+otpValue+" to your number : XXXXXX" + mobileNum.substring(6, 10);
				}else {
					res = dms.sendFastSMS(smsFastsms_url, mobileNum, msg,"1007010950652386569");
					res2 = "OTP sent to your number : XXXXXX" + mobileNum.substring(6, 10);
				}
				
				if (res.equals("success")) {
					res = res2;
					session.setAttribute("OTP", String.valueOf(otpValue));
					session.setAttribute("otpMobile", mobileNum);
					session.setAttribute("ipAdd", reqMap.get("ipAdd").toString());
					session.setAttribute("id", id);
				}

			} catch (Exception e) {
				// e.printStackTrace();
				res = "error";
			}
			}else {
				//res = "unauthor";
				res = "fail";
			}
		} else {
			res = "fail";
		}
		}else {
			res = "fail";
		}
		return res;
	}
	
	@Override
	public List<Map<String, Object>> getLoadProfilesDataBySC(String scNo) throws Exception {
		return smartMetersRepository.getLoadProfilesDataBySC(scNo);
	}
	
	@Override
	public List<Map<String, Object>> getloadProfileDataList(Map<String, Object> mapObj) throws Exception {
		
		String token=getTokenOfSMApi();
		List<Map <String, Object>>  dataList = null;
		DMSHttpClient dhc=null;
		String inputData=null;
		String dateOption = (String) mapObj.get("dateOption");
		String type = (String) mapObj.get("radioVal");
		String phase = (String) mapObj.get("phase");
		String subtype = (String) mapObj.get("dateOption");
		String ukscno = (String) mapObj.get("ukscno");
		
		try {			
			dhc=new DMSHttpClient();
			Map<String, Object> payloadMap = new LinkedHashMap<>();
	        payloadMap.put("type", type);
	        payloadMap.put("subtype", subtype);
	        payloadMap.put("ukscno", ukscno);

	        if ("MONTH".equalsIgnoreCase(dateOption)) {
	        	DateTimeFormatter inputFormatter = new DateTimeFormatterBuilder()
	                    .parseCaseInsensitive()
	                    .appendPattern("MMM-yyyy")
	                    .toFormatter(Locale.ENGLISH);
	            String formattedMonth = YearMonth.parse((String) mapObj.get("month"), inputFormatter)
	                                             .format(DateTimeFormatter.ofPattern("MM-yyyy"));
	            payloadMap.put("fld1", formattedMonth);
	            payloadMap.put("fld2", "");
	            
	        }
	        else if ("RANGE".equalsIgnoreCase(dateOption)) {
	            payloadMap.put("fld1", mapObj.get("fromDate"));
	            payloadMap.put("fld2", mapObj.get("toDate"));
	        } else if ("DAY".equalsIgnoreCase(dateOption)) {
	            payloadMap.put("fld1", mapObj.get("date"));
	            payloadMap.put("fld2", "");
	        }
	        
	        if(token!=null) {
				inputData=new Gson().toJson(payloadMap); 
				dhc=new DMSHttpClient();
				String	jsonStr=dhc.sendPostJsonWithToken(SmartMetersConstants.SM_API_LOAD_PROFILE_DATA, inputData, token);
				
				logger.info("getloadProfileDataList::inputData:"+inputData+":response ::"+jsonStr);
						if (!smUtility.isNullOrEmpty(jsonStr)) {
							JSONObject jsonOnj=new JSONObject(jsonStr);
							Object data = jsonOnj.get("data");
							if (data != JSONObject.NULL) {
							//if((jsonOnj.get("data"))!=null) {
								//System.out.println("data::"+jsonOnj.get("data"));
								JSONArray jsonArray =(JSONArray) jsonOnj.get("data");
								dataList=new ArrayList<Map<String,Object>>();
								for (int i=0;i<jsonArray.length();i++){
									JSONObject jsonObject = (JSONObject) jsonArray.get(i);
									HashMap<String, Object> resMap=new HashMap<>();
										Iterator<String> keys = jsonObject.keys();
										while(keys.hasNext()) {
											String key=keys.next();
											resMap.put(key, jsonObject.get(key));
										}
										dataList.add(resMap);
								}
							}
							
						}
			}
			        
	        //sorting DLP by dates
			if ("DLP".equals(type) && dataList.size() > 0) {

				SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");

				for (Map<String, Object> map : dataList) {
					try {
						String ts = (String) map.get("TS");
						Date parsedDate = ts == null ? null : sdf.parse(ts);
						map.put("_parsedDate", parsedDate);
					} catch (Exception e) {
						map.put("_parsedDate", null);
					}
				}

				dataList.sort((m1, m2) -> {
					Date d1 = (Date) m1.get("_parsedDate");
					Date d2 = (Date) m2.get("_parsedDate");
					if (d1 == null && d2 == null)
						return 0;
					if (d1 == null)
						return 1;
					if (d2 == null)
						return -1;
					return d1.compareTo(d2);
				});

				for (Map<String, Object> map : dataList) {
					map.remove("_parsedDate");
				}
			}
	        
		
		}catch (Exception e) {
			e.printStackTrace();
			logger.error("Exception at getloadProfileDataList:: ", e);
		}		
		return dataList;
	}

	@Override
	public boolean updateEndUserData(Map<String, Object> compObj) throws Exception {
		return smartMetersRepository.updateSmLoginData(compObj);
	}
	
	@Override
	public List<Map<String, Object>> getOfficeMasterDropDownData(Map<String, String> reqMap) throws Exception {
		return smartMetersRepository.getOfficeMasterDropDownDataList(reqMap);
	}
	
	@Override
	public String getTokenOfSMApi() throws Exception {
		String token=null;
		DMSHttpClient dms=null;
		try {
			dms=new DMSHttpClient();
			String inputData="{\"username\":\""+SmartMetersConstants.SM_API_USER+"\",\"password\":\""+SmartMetersConstants.SM_API_PWD+"\"}";
			 String jsonStr=dms.sendPostJson(SmartMetersConstants.SM_API_AUTH, inputData);
			 JSONObject jsonOnj=null;
			 if (!smUtility.isNullOrEmpty(jsonStr)) {
					jsonOnj=new JSONObject(jsonStr);
					token=jsonOnj.get("token").toString();
			 }
		}catch (Exception e) {
			logger.error("Exception", e);
		}
		return token;
	}
	
	@Override
	public List<Map<String, Object>> getSmartMeterSteertLightsOrGovtReport(Map<String, Object> reqMap,String subtype)
			throws Exception {
		logger.info("getSmartMeterSteertLightsOrGovtReport::input::"+reqMap);
		List<Map<String, Object>> list=null;
		//JSONArray jsonArray=null;
		DMSHttpClient dhc=null;
		String inputData=null;
		String type=null;
		String radval=null;
		try {
			if(reqMap.get("type").toString().equals("S"))
				type="STREET";
			else if(reqMap.get("type").toString().equals("G"))
				type="GOVT";
			
			if(subtype.equals("CAT")) {
				
			}else {
			if(reqMap.get("activeRadio").toString().equals("circle")) {
				radval="CIR";
				reqMap.put("divisionTxt", "ALL");
				reqMap.put("subdivisionTxt", "ALL");
				reqMap.put("sectionTxt", "ALL");
				reqMap.put("eroTxt", "ALL");
			}else if(reqMap.get("activeRadio").toString().equals("division")) {
				radval="DIV";
				reqMap.put("subdivisionTxt", "ALL");
				reqMap.put("sectionTxt", "ALL");
				reqMap.put("eroTxt", "ALL");
			}else if(reqMap.get("activeRadio").toString().equals("subDivision")) {
				radval="SUBDIV";
				reqMap.put("sectionTxt", "ALL");
				reqMap.put("eroTxt", "ALL");
			}else if(reqMap.get("activeRadio").toString().equals("section")) {
				radval="SEC";
				reqMap.put("eroTxt", "ALL");
			}else if(reqMap.get("activeRadio").toString().equals("ero")) {
				radval="ERO";
				reqMap.put("divisionTxt", "ALL");
				reqMap.put("subdivisionTxt", "ALL");
				reqMap.put("sectionTxt", "ALL");
			}
			}
		
			if(type!=null) {
				Map<String, Object> mapObj=new HashMap<String, Object>();
				mapObj.put("source","APEPDCL");
				mapObj.put("type",type);
				mapObj.put("subtype",subtype);
				mapObj.put("userid","");
			if(subtype.equals("CAT")) {
				mapObj.put("fld1","");
				mapObj.put("fld2","");
				mapObj.put("radval","");
				mapObj.put("cir","");
				mapObj.put("div","");
				mapObj.put("subdiv","");
				mapObj.put("sec","");
				mapObj.put("ero","");
			}else {
			mapObj.put("fld1",reqMap.get("monYear").toString());
			mapObj.put("fld2","");
			mapObj.put("radval",radval);
			mapObj.put("cir",reqMap.get("circleTxt").toString());
			mapObj.put("div",reqMap.get("divisionTxt").toString());
			mapObj.put("subdiv",reqMap.get("subdivisionTxt").toString());
			mapObj.put("sec",reqMap.get("sectionTxt").toString());
			mapObj.put("ero",reqMap.get("eroTxt").toString());
			mapObj.put("cat",reqMap.get("cat").toString());
			}
			String token=getTokenOfSMApi();
		    if(token!=null) {
				inputData=new Gson().toJson(mapObj); 
				dhc=new DMSHttpClient();
				String	jsonStr=dhc.sendPostJsonWithToken(SmartMetersConstants.SM_API_STREET_GOVT, inputData, token);
				logger.info("getSmartMeterSteertLightsOrGovtReport::inputData:"+inputData+":response ::"+jsonStr);
						if (!smUtility.isNullOrEmpty(jsonStr)) {
							JSONObject jsonOnj=new JSONObject(jsonStr);
							Object data = jsonOnj.get("data");
			                if (data != JSONObject.NULL) {
							//if((jsonOnj.get("data"))!=null) {
								//System.out.println("data::"+jsonOnj.get("data"));
			                	JSONArray jsonArray =(JSONArray) jsonOnj.get("data");
								list=new ArrayList<Map<String,Object>>();
								for (int i=0;i<jsonArray.length();i++){
							    	JSONObject jsonObject = (JSONObject) jsonArray.get(i);
							    	HashMap<String, Object> resMap=new HashMap<>();
							    	 Iterator<String> keys = jsonObject.keys();
							         while(keys.hasNext()) {
							        	 String key=keys.next();
							        	 resMap.put(key, jsonObject.get(key));
							         }
							         list.add(resMap);
							    }
							}
							
						}
		    }
			}
		}catch (Exception e) {
			logger.error("Execption at getSmartMeterSteertLightsOrGovtReport::",e);
		}
		return list;
	}
	
	
	@Override
	public List<Map<String, Object>> getSmartMeterValidationsReportData(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMeterValidationsReportData(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmartMeterDcRcData(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMeterDcRcData(reqMap);
	}
	@Override
	public List<Map<String, Object>> getvoltageMissingServicesCTReport(Map<String, String> reqMap) {
		return smartMetersRepository.getvoltageMissingServicesCTReport(reqMap);
	}
	@Override
	public List<Map<String, Object>> getvoltageMissingServicesCTCountReport(Map<String, String> reqMap) {
		return smartMetersRepository.getvoltageMissingServicesCTCountReport(reqMap);
	}
	@Override
	public List<Map<String, Object>> getCurrentMissingServicesCTCountReport(Map<String, String> reqMap) {
		return smartMetersRepository.getCurrentMissingServicesCTCountReport(reqMap);
	}
	@Override
	public List<Map<String, Object>> getvoltageMissingCTSlots(Map<String, String> reqMap) {
		return smartMetersRepository.getvoltageMissingCTSlots(reqMap);
	}
	@Override
	public List<Map<String, Object>> getCurrentMissingCTSlots(Map<String, String> reqMap) {
		return smartMetersRepository.getCurrentMissingCTSlots(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmartMeterDcRcSubReport(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMeterDcRcSubReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmartMeterRcData(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMeterRcData(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmartMeterReconnectionDaysSubData(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMeterReconnectionDaysSubData(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmartMeterComplaintsData(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMeterComplaintsData(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmartMeterComplaintsSubData(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMeterComplaintsSubData(reqMap);
	}

	@Override
	public List<Map<String, Object>> getFdrDtrNewChargeReportData(Map<String, String> reqMap) {
		return smartMetersRepository.getFdrDtrNewChargeReportData(reqMap);
	}

	@Override
	public List<Map<String, Object>> getFdrDtrNewChargeSubReport(Map<String, String> reqMap) {
		return smartMetersRepository.getFdrDtrNewChargeSubReport(reqMap);
	}
	
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisList(Map<String, Object> dataObj) throws Exception {
		return smartMetersRepository.getServiceConnectionAnalysisList(dataObj);
	}
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisSlotsList(Map<String, Object> dataObj) throws Exception {
		return smartMetersRepository.getServiceConnectionAnalysisSlotsList(dataObj);
	}
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisSlotsListDayWise(Map<String, Object> dataObj) throws Exception {
		return smartMetersRepository.getServiceConnectionAnalysisSlotsListDayWise(dataObj);
	}
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisSlotsListDetails(Map<String, Object> dataObj) throws Exception {
		return smartMetersRepository.getServiceConnectionAnalysisSlotsListDetails(dataObj);
	}

	@Override
	public List<Map<String, Object>> getSmartMetersMrtReport(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMetersMrtReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmartMetersMrtSubReport(Map<String, String> reqMap) {
		return smartMetersRepository.getSmartMetersMrtSubReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getDailyConsumptionNegCountReport(Map<String, String> reqMap) {
		return smartMetersRepository.getDailyConsumptionNegCountReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getSmStreetLightsOrGovtDetailsOnClickServiceNo(Map<String, Object> reqMap) {
		return smartMetersRepository.getSmStreetLightsOrGovtDetailsOnClickServiceNo(reqMap);
	}

	@Override
	public List<Map<String, Object>> getDtrSaidiSaifiReport(Map<String, String> reqMap) {
		return smartMetersRepository.getDtrSaidiSaifiReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getDtrAnalysisReport(Map<String, String> reqMap) {
		return smartMetersRepository.getDtrAnalysisReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getDtrAnalysisReportSubReport(Map<String, String> reqMap) {
		return smartMetersRepository.getDtrAnalysisReportSubReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getTotalPrepaidServicesReport(Map<String, String> reqMap) {
		return smartMetersRepository.getTotalPrepaidServicesReport(reqMap);
	}

	@Override
	public List<Map<String, Object>> getPrepaidServiceNumbersListByCircleDivisionId(Map<String, String> reqMap) {
		return smartMetersRepository.getPrepaidServiceNumbersListByCircleDivisionId(reqMap);
	}

	@Override
	public List<Map<String, Object>> getPrepaidDailyLedgerReportByScNo(Map<String, String> reqMap) {
		return smartMetersRepository.getPrepaidDailyLedgerReportByScNo(reqMap);
	}


}
