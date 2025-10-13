package com.apepdcl.smartmeters.web.util;

import java.io.IOException;
import java.util.Map;

import org.json.JSONObject;


public interface SMUtility {

	public boolean isNullOrEmpty(String inputString);

	public String isValidJsonObj(JSONObject josnObject, String propertyId) throws IOException;
	
	public int compareDates(String format, Object date1, Object date2);

	public String getCustomizedFormatedDate(String dateString, String inputFormat, String outputFormat);

	public String convertJavaObjToJsonObj(Object obj, boolean isRetunTypeJsonArray);
	
	Map<String, Object> toMap(JSONObject jsonobj) throws Exception;
	Map<String, String> toMapStr(JSONObject jsonobj) throws Exception;
}
