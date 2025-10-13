package com.apepdcl.smartmeters.web.util;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeFormatterBuilder;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.json.JSONObject;
import org.springframework.stereotype.Service;


import com.google.gson.Gson;

@Service
public class SMUtilityImpl implements SMUtility {
	
	Logger logger = LogManager.getLogger(this.toString());
	

	@Override
	public String isValidJsonObj(JSONObject josnObject, String propertyId) throws IOException {
		String isValid = "";
		try {
			if (!isNullOrEmpty(propertyId)) {
				isValid = josnObject.has(propertyId) ? josnObject.get(propertyId).toString() : "";
			}
		} catch (Exception e) {
			isValid = "";
		}
		return isValid;
	}

	@Override
	public boolean isNullOrEmpty(String inputString) {
		if (inputString != null) {

			if (!inputString.isEmpty() && !inputString.equals("") && !inputString.equals(" ")) {
				return false;
			}
		}
		return true;
	}




	public boolean isNullOrEmpty2(Object input) {
		if (input != null && !input.toString().trim().equals("")) {
			return false;
		}
		return true;
	}

	@Override
	public int compareDates(String format, Object date1, Object date2) {
		try {
			if (date1 != null && date2 != null) {
				Date dt1 = null;
				Date dt2 = null;
				if (date1 instanceof Date) {
					dt1 = (Date) date1;
				} else if (date1 instanceof String) {
					dt1 = new SimpleDateFormat(format).parse((String) date1);
				} else {
					return 2;
				}
				if (date2 instanceof Date) {
					dt2 = (Date) date2;
				} else if (date2 instanceof String) {
					dt2 = new SimpleDateFormat(format).parse((String) date2);
				} else {
					return 2;
				}
				if (dt1 != null && dt2 != null) {
					/**
					 * 1. -1 Means dt1 is smaller than dt2 2. 0 Means dt1 is equal to dt2 3. 1 Means
					 * dt1 is bigger than dt2
					 */
					return dt1.compareTo(dt2);

				}
			}
			return 2;
		} catch (Exception e) {
			e.printStackTrace();
			return 2;
		}
	}

	@Override
	public String getCustomizedFormatedDate(String dateString, String inputFormat, String outputFormat) {

		try {
			if (dateString != null) {
				if (inputFormat != null || "".equals(inputFormat)) {
					inputFormat = "yyyy-MM-dd";
				}
				if (outputFormat != null || "".equals(outputFormat)) {
					outputFormat = "yyyy-MM-dd";
				}
				DateTimeFormatter f = new DateTimeFormatterBuilder().appendPattern(inputFormat).toFormatter();
				LocalDate parsedDate = LocalDate.parse(dateString, f);
				DateTimeFormatter f2 = DateTimeFormatter.ofPattern(outputFormat);
				return parsedDate.format(f2);
			} else {
				return null;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	protected boolean validateSCno(String scNo) {
		String regex = "^(?=.*[a-zA-Z])(?=.*[0-9])[A-Za-z0-9]+$";
		return Pattern.matches(regex, scNo);
	}

	@Override
	public String convertJavaObjToJsonObj(Object obj, boolean isRetunTypeJsonArray) {
		if(obj !=null) {
			if(isRetunTypeJsonArray) {
				return new Gson().toJson(obj).toString();				
			}else {
				return new Gson().toJson(obj).toString();
			}
		}
		return null;
	}
	
	@Override
	 public Map<String, Object> toMap(JSONObject jsonobj)  throws Exception {
	        Map<String, Object> map = new HashMap<String, Object>();
	       Set<String> set= jsonobj.keySet();
	       for (String key : set) {
	            map.put(key, jsonobj.get(key));
	        }   
	       return map;
	 }

	@Override
	 public Map<String, String> toMapStr(JSONObject jsonobj)  throws Exception {
	        Map<String, String> map = new HashMap<String, String>();
	       Set<String> set= jsonobj.keySet();
	       for (String key : set) {
	            map.put(key, jsonobj.get(key).toString());
	        }   
	       return map;
	    }
	
	
}
