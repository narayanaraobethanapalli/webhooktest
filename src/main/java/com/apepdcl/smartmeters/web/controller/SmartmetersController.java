package com.apepdcl.smartmeters.web.controller;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.apepdcl.smartmeters.web.service.SmartMeterService;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;

@Controller
public class SmartmetersController {

	Logger logger = LogManager.getLogger(this.getClass());
	
	@Autowired
	private SmartMeterService smartMeterService;
	
	@RequestMapping(value = "loadProfiles")
	public String loadProfiles(HttpServletRequest req, ModelMap model) {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
				model.addAttribute("loginPhno", loginPhno);   
				return "loadProfiles";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}
	
	@RequestMapping(value = "smProjectStatus")
	public String smProjectStatus(HttpServletRequest req, ModelMap model) {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
				model.addAttribute("loginPhno", loginPhno);   
				return "smProjectStatus";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}
	
	@RequestMapping(value = "prepaidServices")
	public String prepaidServices(HttpServletRequest req, ModelMap model) {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
				model.addAttribute("loginPhno", loginPhno);   
				return "prepaidServices";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}

	@RequestMapping(value = "fdr11KvAnalysis")
	public String fdr11KvAnalysis(HttpServletRequest req, ModelMap model) {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
				model.addAttribute("loginPhno", loginPhno);   
				return "fdr11KvAnalysis";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}
	
	@RequestMapping(value = "getLoadProfilesList", method = RequestMethod.GET)
	public String getLoadProfilesList(
	        @RequestParam("scNo") String scNo,
	        @RequestParam("radioVal") String radioVal,
	        @RequestParam("dateOption") String dateOption,
	        @RequestParam(value ="month", defaultValue ="") String month,
	        @RequestParam(value ="fromDate", defaultValue ="") String fromDate,
	        @RequestParam(value ="toDate", defaultValue ="") String toDate,
	        @RequestParam(value ="date", defaultValue ="") String date,
	        HttpServletRequest req,
	        Model model) {
		
		
		HttpSession session = req.getSession();
	    try {
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			 //For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 

	        Map<String, Object> mapObj = new HashMap<String, Object>();
	        List<Map<String, Object>> finalDataList = new ArrayList<Map<String,Object>>();

	        List<Map<String, Object>> loadProfiles = smartMeterService.getLoadProfilesDataBySC(scNo);

	        if (loadProfiles.size() > 0) {
	            String ukscno = (String) loadProfiles.get(0).get("UKSCNO");
	            String phase = (String) loadProfiles.get(0).get("PHASE");

	            if ("1".equals(phase) && ("BLP".equals(radioVal) || "BPP".equals(radioVal) || "IP".equals(radioVal))) {
	                radioVal += "_SP";
	            } else if ("3".equals(phase) && ("BLP".equals(radioVal) || "BPP".equals(radioVal) || "IP".equals(radioVal))) {
	                radioVal += "_TP";
	            }

	            mapObj.put("scNo", scNo);
	            mapObj.put("radioVal", radioVal);
	            mapObj.put("dateOption", dateOption);
	            mapObj.put("month", month);
	            mapObj.put("fromDate", fromDate);
	            mapObj.put("toDate", toDate);
	            mapObj.put("date", date);
	            mapObj.put("ukscno", ukscno);
	            mapObj.put("phase", phase);

	            finalDataList = smartMeterService.getloadProfileDataList(mapObj);
	        }

	        model.addAttribute("loadProfiles", loadProfiles);
	        model.addAttribute("finalDataList", finalDataList);
	        model.addAttribute("scNo", scNo);
	        model.addAttribute("radioVal", radioVal);
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	    } catch (Exception e) {
	        model.addAttribute("error", "Error fetching load profile data");
	    }

	    return "getLoadProfilesList";
	}

	
	@RequestMapping(value= {"smSteertLights"})
	public String smSteertLights(HttpServletRequest req, ModelMap model) throws Exception {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
				 Map<String, Object> compObj=new HashMap<String, Object>();
				 compObj.put("type", "S");
				List<Map<String, Object>> catList = smartMeterService.getSmartMeterSteertLightsOrGovtReport(compObj,"CAT");
				model.addAttribute("catList", catList);   
				model.addAttribute("loginPhno", loginPhno);   
				return "smSteertLights";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}
	
	@RequestMapping(value= {"smGovtBodies"})
	public String smGovtBodies(HttpServletRequest req, ModelMap model) throws Exception {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
				 Map<String, Object> compObj=new HashMap<String, Object>();
				 compObj.put("type", "G");
				List<Map<String, Object>> catList = smartMeterService.getSmartMeterSteertLightsOrGovtReport(compObj,"CAT");
				model.addAttribute("catList", catList);   
				model.addAttribute("loginPhno", loginPhno);   
				return "smGovtBodies";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}
	@RequestMapping(value = "getOfficeDropDownSelectionsData")
	public @ResponseBody String getOfficeDropDownSelectionsData(HttpServletRequest req,
			RedirectAttributes redirectAttrs, @RequestBody Map<String, Object> compObj)
			throws Exception {
		String res = "fail";
		HttpSession session = req.getSession();
		Map<String, String> reqMap = new HashMap<String, String>();
		try {
			String loginPhno=(String) session.getAttribute("loginPhno");
			if (loginPhno != null) {
				String sessRemoteIp=(String)session.getAttribute("ipAdd");
				//For Session Hijacking fix
				String ipAdd=smartMeterService.getClientIpAddress(req);
				if(ipAdd.equals(sessRemoteIp)){ 
			reqMap.put("keyType", compObj.get("keyType").toString());
			reqMap.put("selVal", compObj.get("selVal").toString());
			List<Map<String, Object>> list = smartMeterService.getOfficeMasterDropDownData(reqMap);
			if (list != null) {
				Gson gson = new GsonBuilder().setPrettyPrinting().create();
				res = gson.toJson(list);
				}
				}
			}
		} catch (Exception e) {
			res = "error";
			e.printStackTrace();
		}
		return res;
	}
	
	@RequestMapping(value = "getSmartMeterSteertLightsOrGovtReportAbs")
	public String getSmartMeterSteertLightsOrGovtReportAbs(HttpServletRequest req, Model model,@RequestBody Map<String, Object> compObj) throws Exception {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
		try {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
			model.addAttribute("loginPhno", loginPhno);  
			model.addAttribute("compObj", compObj);  
			
			List<Map<String, Object>> resList = smartMeterService.getSmartMeterSteertLightsOrGovtReport(compObj,"ABS");
			model.addAttribute("type", compObj.get("type").toString());
			model.addAttribute("monYear", compObj.get("monYear").toString());
			model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
			model.addAttribute("resList", resList);
			model.addAttribute("cat", compObj.get("cat").toString());
			if(compObj.get("type").toString().equals("S"))
				return "getSmartMeterSteertLightsAbs";
			else if(compObj.get("type").toString().equals("G"))
				return "getSmartMeterGovtAbs";
			else
				return "error";
			}else{
				return "redirect:smweblogout";
			}
		} catch (Exception e) {
			e.printStackTrace();
			return "error";
		}
	}else{
    	return  "login";
	}
	}
	
	@RequestMapping(value = "getSmStreetLightsOrGovtDetails")
	public String getSmStreetLightsOrGovtDetails(HttpServletRequest req, Model model,@RequestBody Map<String, Object> compObj) throws Exception {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
		try {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
			model.addAttribute("loginPhno", loginPhno);  
			model.addAttribute("compObj", compObj);  
			
			List<Map<String, Object>> resList = smartMeterService.getSmartMeterSteertLightsOrGovtReport(compObj,"SEC");
			model.addAttribute("type", compObj.get("type").toString());
			model.addAttribute("monYear", compObj.get("monYear").toString());
			model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
			model.addAttribute("resList", resList);
			if(compObj.get("type").toString().equals("S"))
				return "getSmartMeterSteertLightsDetails";
			else if(compObj.get("type").toString().equals("G"))
				return "getSmartMeterGovtDetails";
			else
				return "error";
			}else{
				return "redirect:smweblogout";
			}
		} catch (Exception e) {
			e.printStackTrace();
			return "error";
		}
	}else{
    	return  "login";
	}
  }
	
	  @RequestMapping(value="/smValidations")
	  public String smValidations(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs) //throws UserSessionExpiredException 
	  { 

			HttpSession session = req.getSession();
			String loginPhno=(String) session.getAttribute("loginPhno");
			if (loginPhno != null) {
				String sessRemoteIp=(String)session.getAttribute("ipAdd");
				 //For Session Hijacking fix
				String ipAdd=smartMeterService.getClientIpAddress(req);
				if(ipAdd.equals(sessRemoteIp)){ 
					model.addAttribute("loginPhno", loginPhno);   
					  return "smartMeters/getSmartMeterValidationsView";
				}else{
					return "redirect:smweblogout";
				}
			}
			else{
		    	return  "login";
			}

	  }
	  
	  @RequestMapping(value = "serviceConnectionAnalysis")
		public String serviceConnectionAnalysis(
				HttpServletRequest req,
				@RequestParam(value = "phase" ,defaultValue = "3") String phase,
				@RequestParam(value = "voltageType", defaultValue = "Low") String voltageType,
				@RequestParam(value = "circle", defaultValue = "") String circle,
				@RequestParam(value = "division", defaultValue = "") String division,
				@RequestParam(value = "subdivision", defaultValue = "") String subdivision,
				@RequestParam(value = "month",
					defaultValue = "#{T(java.time.LocalDate).now().format(T(java.time.format.DateTimeFormatter).ofPattern('MMM-yyyy').withLocale(T(java.util.Locale).ENGLISH)).toUpperCase()}"
				) String month,
				@RequestParam(value = "condition", defaultValue = "circle") String condition,
				ModelMap model) throws Exception {
			
			HttpSession session = req.getSession();
			String loginPhno=(String) session.getAttribute("loginPhno");

			if (loginPhno != null) {
				String sessRemoteIp=(String)session.getAttribute("ipAdd");
				//For Session Hijacking fix
				String ipAdd=smartMeterService.getClientIpAddress(req);
				if(ipAdd.equals(sessRemoteIp)){ 
					model.addAttribute("loginPhno", loginPhno);  

					model.put("phase", phase);
					model.put("voltageType", voltageType);
					model.put("month", month);
					model.put("circle", circle);
					model.put("division", division);
					model.put("subdivision", subdivision);

					return "smartMeters/serviceConnectionAnalysis";
				}else{
					return "redirect:smweblogout";
				}
			}
			else{
				return  "login";
			}
			
		}
	  
		@RequestMapping(value = "getServiceConnectionAnalysisList")
		public String getServiceConnectionAnalysisList(HttpServletRequest req, ModelMap model,
				@RequestParam(value = "month") String month,
				@RequestParam(value = "circle", defaultValue = "") String circle,
				@RequestParam(value = "division", defaultValue = "") String division,
				@RequestParam(value = "subdivision", defaultValue = "") String subdivision,
				@RequestParam(value = "voltageType", defaultValue = "Low") String voltageType,
				@RequestParam(value = "phase", defaultValue = "3") String phase) throws Exception {

			HttpSession session = req.getSession();
			String loginPhno = (String) session.getAttribute("loginPhno");
			if (loginPhno != null) {
				String sessRemoteIp = (String) session.getAttribute("ipAdd");
				// For Session Hijacking fix
				String ipAdd = smartMeterService.getClientIpAddress(req);
				if (ipAdd.equals(sessRemoteIp)) {
					model.addAttribute("loginPhno", loginPhno);

					Map<String, Object> dataObj = new HashMap<>();
					String currentMonth = new SimpleDateFormat("MMM-yyyy").format(new Date());
					String currentDate = new SimpleDateFormat("dd-mm-yyyy").format(new Date());

					dataObj.put("month", month);
					dataObj.put("voltageType", voltageType);
					dataObj.put("phase", phase);
					dataObj.put("circle", circle);
					dataObj.put("division", division);
					dataObj.put("subdivision", subdivision);

					List<Map<String, Object>> listData = smartMeterService.getServiceConnectionAnalysisList(dataObj);

					model.put("list", listData);
					model.put("month", month.toUpperCase());
					model.put("currentMonth", currentMonth.toUpperCase());
					model.put("previousDate", currentDate);
					model.put("voltageType", voltageType);
					model.put("phase", phase);
					model.put("circle", circle);
					model.put("division", division);
					model.put("subdivision", subdivision);
					return "smartMeters/getServiceConnectionAnalysisList";

				} else {
					return "redirect:smweblogout";
				}
			} else {
				return "login";
			}

		}
	  
		@RequestMapping(value = "getServiceConnectionAnalysisSlotsList")
		public String getServiceConnectionAnalysisSlotsList(HttpServletRequest req, ModelMap model,
				@RequestParam(value = "month", defaultValue = "#{T(java.time.LocalDate).now().format(T(java.time.format.DateTimeFormatter).ofPattern('MMM-yyyy').withLocale(T(java.util.Locale).ENGLISH)).toUpperCase()}") String month,
				@RequestParam(value = "circle", defaultValue = "") String circle,
				@RequestParam(value = "division", defaultValue = "") String division,
				@RequestParam(value = "subdivision", defaultValue = "") String subdivision,
				@RequestParam(value = "section", defaultValue = "") String section,
				@RequestParam(value = "viewType", defaultValue = "") String viewType,
				@RequestParam(value = "voltageType", defaultValue = "Low") String voltageType,
				@RequestParam(value = "phase", defaultValue = "3") String phase) throws Exception {

			HttpSession session = req.getSession();
			String loginPhno = (String) session.getAttribute("loginPhno");
			if (loginPhno != null) {
				String sessRemoteIp = (String) session.getAttribute("ipAdd");
				// For Session Hijacking fix
				String ipAdd = smartMeterService.getClientIpAddress(req);
				if (ipAdd.equals(sessRemoteIp)) {
					model.addAttribute("loginPhno", loginPhno);

					Map<String, Object> dataObj = new HashMap<>();
					String currentMonth = new SimpleDateFormat("MMM-yyyy").format(new Date());
					String currentDate = new SimpleDateFormat("dd-MM-yyyy").format(new Date());

					dataObj.put("month", month);
					dataObj.put("circle", circle);
					dataObj.put("division", division);
					dataObj.put("subdivision", subdivision);
					dataObj.put("section", section);
					dataObj.put("viewType", viewType);
					dataObj.put("voltageType", voltageType);
					dataObj.put("phase", phase);

					List<Map<String, Object>> listData = smartMeterService
							.getServiceConnectionAnalysisSlotsList(dataObj);

					model.put("listData", listData);
					model.put("month", month.toUpperCase());
					model.put("currentMonth", currentMonth.toUpperCase());
					model.put("previousDate", currentDate);
					model.put("circle", circle);
					model.put("division", division);
					model.put("subdivision", subdivision);
					model.put("section", section);
					model.put("voltageType", voltageType);
					model.put("phase", phase);
					model.put("viewType", viewType);

					return "smartMeters/getServiceConnectionAnalysisSlotsList";
				} else {
					return "redirect:smweblogout";
				}
			} else {
				return "login";
			}
		}


		@RequestMapping(value = "getServiceConnectionAnalysisSlotsListDayWise")
		public String getServiceConnectionAnalysisSlotsListDayWise(HttpServletRequest req, ModelMap model,
				@RequestParam(value = "month", defaultValue = "#{T(java.time.LocalDate).now().format(T(java.time.format.DateTimeFormatter).ofPattern('MMM-yyyy').withLocale(T(java.util.Locale).ENGLISH)).toUpperCase()}") String month,
				@RequestParam(value = "scNo", defaultValue = "") String scNo,
				@RequestParam(value = "voltageType", defaultValue = "Low") String voltageType,
				@RequestParam(value = "phase", defaultValue = "3") String phase,
				@RequestParam(value = "circle", defaultValue = "") String circle,
				@RequestParam(value = "division", defaultValue = "") String division,
				@RequestParam(value = "subdivision", defaultValue = "") String subdivision,
				@RequestParam(value = "section", defaultValue = "") String section,
				@RequestParam(value = "viewType", defaultValue = "") String viewType) throws Exception {

			HttpSession session = req.getSession();
			String loginPhno = (String) session.getAttribute("loginPhno");
			if (loginPhno != null) {
				String sessRemoteIp = (String) session.getAttribute("ipAdd");
				// For Session Hijacking fix
				String ipAdd = smartMeterService.getClientIpAddress(req);
				if (ipAdd.equals(sessRemoteIp)) {
					model.addAttribute("loginPhno", loginPhno);

					Map<String, Object> dataObj = new HashMap<>();
					String currentMonth = new SimpleDateFormat("MMM-yyyy").format(new Date());
					String currentDate = new SimpleDateFormat("dd-mm-yyyy").format(new Date());

					dataObj.put("month", month);
					dataObj.put("scNo", scNo);
					dataObj.put("voltageType", voltageType);
					dataObj.put("phase", phase);

					List<Map<String, Object>> listData = smartMeterService
							.getServiceConnectionAnalysisSlotsListDayWise(dataObj);

					model.put("listData", listData);
					model.put("month", month.toUpperCase());
					model.put("currentMonth", currentMonth.toUpperCase());
					model.put("previousDate", currentDate);
					model.put("scNo", scNo);
					model.put("voltageType", voltageType);
					model.put("phase", phase);
					model.put("circle", circle);
					model.put("division", division);
					model.put("subdivision", subdivision);
					model.put("section", section);
					model.put("viewType", viewType);

					return "smartMeters/getServiceConnectionAnalysisSlotsListDayWise";
				} else {
					return "redirect:smweblogout";
				}
			} else {
				return "login";
			}
		}
		
		@RequestMapping(value = "getServiceConnectionAnalysisSlotsListDetails")
		public String getServiceConnectionAnalysisSlotsListDetails(HttpServletRequest req, ModelMap model,
				@RequestParam(value = "month", defaultValue = "#{T(java.time.LocalDate).now().format(T(java.time.format.DateTimeFormatter).ofPattern('MMM-yyyy').withLocale(T(java.util.Locale).ENGLISH)).toUpperCase()}") String month,
				@RequestParam(value = "scNo", defaultValue = "") String scNo,
				@RequestParam(value = "circle", defaultValue = "") String circle,
				@RequestParam(value = "division", defaultValue = "") String division,
				@RequestParam(value = "subdivision", defaultValue = "") String subdivision,
				@RequestParam(value = "section", defaultValue = "") String section,
				@RequestParam(value = "voltageType", defaultValue = "Low") String voltageType,
				@RequestParam(value = "phase", defaultValue = "3") String phase,
				@RequestParam(value = "slotType", defaultValue = "") String slotType,
				@RequestParam(value = "viewType", defaultValue = "") String viewType) throws Exception {

			HttpSession session = req.getSession();
			String loginPhno = (String) session.getAttribute("loginPhno");
			if (loginPhno != null) {
				String sessRemoteIp = (String) session.getAttribute("ipAdd");
				// For Session Hijacking fix
				String ipAdd = smartMeterService.getClientIpAddress(req);
				if (ipAdd.equals(sessRemoteIp)) {
					model.addAttribute("loginPhno", loginPhno);

					Map<String, Object> dataObj = new HashMap<>();
					String currentMonth = new SimpleDateFormat("MMM-yyyy").format(new Date());
					String currentDate = new SimpleDateFormat("dd-mm-yyyy").format(new Date());

					String formattedMonth = month;
					if (month.matches("\\d{2}-\\d{2}-\\d{4}")) {
						formattedMonth = java.time.LocalDate
								.parse(month, java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy"))
								.format(java.time.format.DateTimeFormatter.ofPattern("MMM-yyyy")).toUpperCase();
					}

					dataObj.put("month", month);
					dataObj.put("scNo", scNo);
					dataObj.put("voltageType", voltageType);
					dataObj.put("phase", phase);
					dataObj.put("slotType", slotType);

					List<Map<String, Object>> listData = smartMeterService
							.getServiceConnectionAnalysisSlotsListDetails(dataObj);

					model.put("listData", listData);
					model.put("month", formattedMonth.toUpperCase());
					model.put("currentMonth", currentMonth.toUpperCase());
					model.put("previousDate", currentDate);
					model.put("voltageType", voltageType);
					model.put("phase", phase);
					model.put("scNo", scNo);
					model.put("slotType", slotType);
					model.put("viewType", viewType);
					model.put("circle", circle);
					model.put("division", division);
					model.put("subdivision", subdivision);
					model.put("section", section);

					return "smartMeters/getServiceConnectionAnalysisSlotsListDetails";
				} else {
					return "redirect:smweblogout";
				}
			} else {
				return "login";
			}
		}
		
		@RequestMapping(value="/voltageMissingServicesCT")
		  public String voltageMissingServicesCT(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
		  { 

				HttpSession session = req.getSession();
				String loginPhno=(String) session.getAttribute("loginPhno");
				if (loginPhno != null) {
					String sessRemoteIp=(String)session.getAttribute("ipAdd");
					 //For Session Hijacking fix
					String ipAdd=smartMeterService.getClientIpAddress(req);
					if(ipAdd.equals(sessRemoteIp)){ 
						model.addAttribute("loginPhno", loginPhno);   
						return "smartMeters/voltageMissingServicesCT";
					}else{
						return "redirect:smweblogout";
					}
				}
				else{
			    	return  "login";
				}
		        
		  }
		
		@RequestMapping(value="/currentMissingServicesCT")
		  public String currentMissingServicesCT(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
		  { 

				HttpSession session = req.getSession();
				String loginPhno=(String) session.getAttribute("loginPhno");
				if (loginPhno != null) {
					String sessRemoteIp=(String)session.getAttribute("ipAdd");
					 //For Session Hijacking fix
					String ipAdd=smartMeterService.getClientIpAddress(req);
					if(ipAdd.equals(sessRemoteIp)){ 
						model.addAttribute("loginPhno", loginPhno);   
						return "smartMeters/currentMissingServicesCT";
					}else{
						return "redirect:smweblogout";
					}
				}
				else{
			    	return  "login";
				}
		        
		  }
		
		@RequestMapping(value="/getvoltageMissingServicesCTReport")
		public String getvoltageMissingServicesCTReport(HttpServletRequest req, Model model,
				@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
		{
			
			Map<String, String> reqMap = new HashMap<String, String>();
			
			try {
				reqMap.put("circle", compObj.get("circle").toString());
				reqMap.put("division", compObj.get("division").toString());
				reqMap.put("subdivision", compObj.get("subdivision").toString());
				reqMap.put("section", compObj.get("section").toString());
				
				reqMap.put("activeRadio", compObj.get("activeRadio").toString());
				String month = compObj.get("month").toString().toUpperCase();
				reqMap.put("month", month);
				
				List<Map<String, Object>> resList = smartMeterService.getvoltageMissingServicesCTReport(reqMap);
				//System.out.println("@ SmartmetersController > getvoltageMissingServicesCTReport > resList size:"+resList.size());
								
				model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
				model.addAttribute("month", month);
				model.addAttribute("resList", resList);
				
				return "smartMeters/getvoltageMissingServicesCTReport";
			} catch (Exception e) {
				//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
				return "error";
			}
		}
		@RequestMapping(value="/getCurrentMissingServicesCTReport")
		public String getCurrentMissingServicesCTReport(HttpServletRequest req, Model model,
				@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
		{
			
			Map<String, String> reqMap = new HashMap<String, String>();
			
			try {
				reqMap.put("circle", compObj.get("circle").toString());
				reqMap.put("division", compObj.get("division").toString());
				reqMap.put("subdivision", compObj.get("subdivision").toString());
				reqMap.put("section", compObj.get("section").toString());
				
				reqMap.put("activeRadio", compObj.get("activeRadio").toString());
				String month = compObj.get("month").toString().toUpperCase();
				reqMap.put("month", month);
				
				List<Map<String, Object>> resList = smartMeterService.getvoltageMissingServicesCTReport(reqMap);
				//System.out.println("@ SmartmetersController > getvoltageMissingServicesCTReport > resList size:"+resList.size());
				
				model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
				model.addAttribute("month", month);
				model.addAttribute("resList", resList);
				
				return "smartMeters/getCurrentMissingServicesCTReport";
			} catch (Exception e) {
				//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
				return "error";
			}
		}
		
		@RequestMapping(value="/getvoltageMissingServicesCTCountReport")
		public String getvoltageMissingServicesCTCountReport(HttpServletRequest req, Model model,
				@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
		{
			
			Map<String, String> reqMap = new HashMap<String, String>();
			
			try {
				reqMap.put("circle", compObj.getOrDefault("circle", "").toString());
				reqMap.put("division", compObj.getOrDefault("division","").toString());
				reqMap.put("subdivision", compObj.getOrDefault("subdivision", "").toString());
				reqMap.put("section", compObj.getOrDefault("section","").toString());
				
				String month = compObj.get("month").toString().toUpperCase();
				reqMap.put("month", month);
				
				List<Map<String, Object>> resList = smartMeterService.getvoltageMissingServicesCTCountReport(reqMap);
								
				model.addAttribute("resList", resList);
				model.addAttribute("month", month);
				
				return "smartMeters/getvoltageMissingServicesCTCountReport";
			} catch (Exception e) {
				//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
				return "error";
			}
		}
		
		@RequestMapping(value="/getCurrentMissingServicesCTCountReport")
		public String getCurrentMissingServicesCTCountReport(HttpServletRequest req, Model model,
				@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
		{
			
			Map<String, String> reqMap = new HashMap<String, String>();
			
			try {
				reqMap.put("circle", compObj.getOrDefault("circle", "").toString());
				reqMap.put("division", compObj.getOrDefault("division","").toString());
				reqMap.put("subdivision", compObj.getOrDefault("subdivision", "").toString());
				reqMap.put("section", compObj.getOrDefault("section","").toString());
				
				String month = compObj.get("month").toString().toUpperCase();
				reqMap.put("month", month);
				
				List<Map<String, Object>> resList = smartMeterService.getCurrentMissingServicesCTCountReport(reqMap);
								
				model.addAttribute("resList", resList);
				model.addAttribute("month", month);
				
				return "smartMeters/getCurrentMissingServicesCTCountReport";
			} catch (Exception e) {
				//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
				return "error";
			}
		}
		
		@RequestMapping(value="/getvoltageMissingCTSlots")
		public String getvoltageMissingCTSlots(HttpServletRequest req, Model model,
				@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
		{
			
			Map<String, String> reqMap = new HashMap<String, String>();
			
			try {
				
				reqMap.put("month", compObj.get("month").toString());
				reqMap.put("scNo", compObj.get("scNo").toString());
				
				List<Map<String, Object>> resList = smartMeterService.getvoltageMissingCTSlots(reqMap);
								
				model.addAttribute("resList", resList);
				
				return "smartMeters/getvoltageMissingCTSlots";
			} catch (Exception e) {
				//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
				return "error";
			}
		}
		@RequestMapping(value="/getCurrentMissingCTSlots")
		public String getCurrentMissingCTSlots(HttpServletRequest req, Model model,
				@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
		{
			
			Map<String, String> reqMap = new HashMap<String, String>();
			
			try {
				
				reqMap.put("month", compObj.get("month").toString());
				reqMap.put("scNo", compObj.get("scNo").toString());
				
				List<Map<String, Object>> resList = smartMeterService.getCurrentMissingCTSlots(reqMap);
				
				model.addAttribute("resList", resList);
				
				return "smartMeters/getCurrentMissingCTSlots";
			} catch (Exception e) {
				//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
				return "error";
			}
		}
		
	  
		@RequestMapping(value="/getSmartMeterValidationsReport")
		public String getSmartMeterValidationsReport(HttpServletRequest req, Model model,
				@RequestBody Map<String, Object> compObj) {//throws UserSessionExpiredException {
			
			System.out.println("@ SmartmetersController > getSmartMeterValidationsReport .");
			Map<String, String> reqMap = new HashMap<String, String>();
			
			try {
				reqMap.put("circle", compObj.get("circle").toString());
				reqMap.put("division", compObj.get("division").toString());
				reqMap.put("subdivision", compObj.get("subdivision").toString());
				reqMap.put("section", compObj.get("section").toString());
				reqMap.put("ero", compObj.get("ero").toString());
				reqMap.put("monthYear", compObj.get("monthYear").toString());
				reqMap.put("activeRadio", compObj.get("activeRadio").toString());
				
				List<Map<String, Object>> resList = smartMeterService.getSmartMeterValidationsReportData(reqMap);
				System.out.println("@ SmartmetersController > getSmartMeterValidationsReport > resList size:"+resList.size());
				
				model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
				model.addAttribute("resList", resList);
				
				return "smartMeters/getSmartMeterValidationsReport";
				
			} catch (Exception e) {
				//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
				return "error";
			}
		}
		
		
		  @RequestMapping(value="/rcdcReport")
		  public String rcdcReport(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
		  { 

				HttpSession session = req.getSession();
				String loginPhno=(String) session.getAttribute("loginPhno");
				if (loginPhno != null) {
					String sessRemoteIp=(String)session.getAttribute("ipAdd");
					 //For Session Hijacking fix
					String ipAdd=smartMeterService.getClientIpAddress(req);
					if(ipAdd.equals(sessRemoteIp)){ 
						model.addAttribute("loginPhno", loginPhno);   
						return "smartMeters/getSmartDcRcReportView";
					}else{
						return "redirect:smweblogout";
					}
				}
				else{
			    	return  "login";
				}
		        
		  }
		  
			@RequestMapping(value="/getSmartMeterDcRcReport")
			public String getSmartMeterDcRcReport(HttpServletRequest req, Model model,
					@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
			{
				
				Map<String, String> reqMap = new HashMap<String, String>();
				
				try {
					reqMap.put("circle", compObj.get("circle").toString());
					reqMap.put("division", compObj.get("division").toString());
					reqMap.put("subdivision", compObj.get("subdivision").toString());
					reqMap.put("section", compObj.get("section").toString());
					reqMap.put("ero", compObj.get("ero").toString());
					reqMap.put("activeRadio", compObj.get("activeRadio").toString());
					
					List<Map<String, Object>> resList = smartMeterService.getSmartMeterDcRcData(reqMap);
					System.out.println("@ SmartmetersController > getSmartMeterDcRcReport > resList size:"+resList.size());
					
					model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
					model.addAttribute("resList", resList);
					
					return "smartMeters/getSmartMeterDcRcReport";
				} catch (Exception e) {
					//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
					return "error";
				}
			}
			
			
			@RequestMapping(value="/getSmartMeterDcRcSubReport")
			public String getSmartMeterDcRcSubReport(HttpServletRequest req, Model model,
					@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException
			{
				
				Map<String, String> reqMap = new HashMap<String, String>();
				
				try {
					
					reqMap.put("activeRadio", compObj.get("activeRadio").toString());
					reqMap.put("circleName", compObj.get("circleName").toString());
					reqMap.put("divisionName", compObj.get("divisionName").toString());
					reqMap.put("subDivisionName", compObj.get("subDivisionName").toString()); 
					reqMap.put("sectionName", compObj.get("sectionName").toString());
					reqMap.put("eroName", compObj.get("eroName").toString());
					reqMap.put("category", compObj.get("category").toString());
					
					List<Map<String, Object>> resList = smartMeterService.getSmartMeterDcRcSubReport(reqMap);
					
					model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
					model.addAttribute("resList", resList);
					model.addAttribute("category", compObj.get("category").toString());
					
					return "smartMeters/getSmartMeterDcRcSubReport";
				} catch (Exception e) {
					//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
					return "error";
				}
			}
			
			
			  @RequestMapping(value="/rcDcAgeWiseReport")
			  public String rcDcAgeWiseReport(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
			  { 
				  
					HttpSession session = req.getSession();
					String loginPhno=(String) session.getAttribute("loginPhno");
					if (loginPhno != null) {
						String sessRemoteIp=(String)session.getAttribute("ipAdd");
						 //For Session Hijacking fix
						String ipAdd=smartMeterService.getClientIpAddress(req);
						if(ipAdd.equals(sessRemoteIp)){ 
							model.addAttribute("loginPhno", loginPhno);   
							 return "smartMeters/getSmartMeterRcReportView";
						}else{
							return "redirect:smweblogout";
						}
					}
					else{
				    	return  "login";
					}

			  }
			  
				@RequestMapping(value= {"getSmartMeterRcReport"})
				public String getSmartMeterRcReport(HttpServletRequest req, Model model,
						@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
				{
						
					Map<String, String> reqMap = new HashMap<String, String>();

					try {
						reqMap.put("circle", compObj.get("circle").toString());
						reqMap.put("division", compObj.get("division").toString());
						reqMap.put("subdivision", compObj.get("subdivision").toString());
						reqMap.put("section", compObj.get("section").toString());
						reqMap.put("ero", compObj.get("ero").toString());
						reqMap.put("activeRadio", compObj.get("activeRadio").toString());
						reqMap.put("reportType", compObj.get("reportType").toString());
						
						List<Map<String, Object>> resList = smartMeterService.getSmartMeterRcData(reqMap);
						System.out.println("@ SmartmetersController > getSmartMeterRcReport > resList size:"+resList.size());
						
						model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
						model.addAttribute("reportType", compObj.get("reportType").toString());
						model.addAttribute("resList", resList);
						
						return "smartMeters/getSmartMeterRcReport";
					} catch (Exception e) {
						//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
						return "error";
					}	
				}
				
				
				@RequestMapping(value="/getSmartMeterReconnectionDaysSubReport")
				public String getSmartMeterReconnectionDaysSubReport(HttpServletRequest req, Model model,
						@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
				{
					
					Map<String, String> reqMap = new HashMap<String, String>();

					try {
						
						reqMap.put("activeRadio", compObj.get("activeRadio").toString());
						reqMap.put("circleName", compObj.get("circleName").toString());
						reqMap.put("divisionName", compObj.get("divisionName").toString());
						reqMap.put("subDivisionName", compObj.get("subDivisionName").toString()); 
						reqMap.put("sectionName", compObj.get("sectionName").toString());
						reqMap.put("eroName", compObj.get("eroName").toString());
						reqMap.put("category", compObj.get("category").toString());
						reqMap.put("rowIndex", compObj.get("rowIndex").toString());
						reqMap.put("reportType", compObj.get("reportType").toString());
						
						List<Map<String, Object>> resList = smartMeterService.getSmartMeterReconnectionDaysSubData(reqMap);
						
						model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
						model.addAttribute("rowIndex", compObj.get("rowIndex").toString());
						model.addAttribute("resList", resList);
						model.addAttribute("reportType", compObj.get("reportType").toString());
						
						return "smartMeters/getSmartMeterReconnectionsDaysSubReport";
					} catch (Exception e) {
						//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
						return "error";
					}
				}
				
				
				  @RequestMapping(value="/smComplaintsReport")
				  public String smComplaintsReport(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
				  { 
					  
						HttpSession session = req.getSession();
						String loginPhno=(String) session.getAttribute("loginPhno");
						if (loginPhno != null) {
							String sessRemoteIp=(String)session.getAttribute("ipAdd");
							 //For Session Hijacking fix
							String ipAdd=smartMeterService.getClientIpAddress(req);
							if(ipAdd.equals(sessRemoteIp)){ 
								model.addAttribute("loginPhno", loginPhno);   
								 return "smartMeters/getSmartMeterComplaintsReportView";
							}else{
								return "redirect:smweblogout";
							}
						}
						else{
					    	return  "login";
						}

				  }
				  
				  
				  @RequestMapping(value = "/getSmartMeterComplaintsReport",method = RequestMethod.POST,consumes = "application/json")
					public String getSmartMeterComplaintsReport(HttpServletRequest req, Model model,
							@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
					{
					

						Map<String, String> reqMap = new HashMap<String, String>();

						try {
							reqMap.put("circle", compObj.get("circle").toString());
							reqMap.put("division", compObj.get("division").toString());
							reqMap.put("subdivision", compObj.get("subdivision").toString());
							reqMap.put("section", compObj.get("section").toString());
							reqMap.put("ero", compObj.get("ero").toString());
							reqMap.put("activeRadio", compObj.get("activeRadio").toString());
							
							String formDateString = compObj.get("fromDate").toString();
							String toDateString =  compObj.get("toDate").toString();
									
					        SimpleDateFormat inputFormat = new SimpleDateFormat("yyyy-MM-dd");
					        SimpleDateFormat outputFormat = new SimpleDateFormat("dd/MM/yyyy");
					        
					       
					            Date fromDate = inputFormat.parse(formDateString);
					            String formattedFromDate = outputFormat.format(fromDate);
					            
					            Date toDate = inputFormat.parse(toDateString);
					            String formattedToDate = outputFormat.format(toDate);
					            
							reqMap.put("fromDate", formattedFromDate);
							reqMap.put("toDate",formattedToDate );
							
							List<Map<String, Object>> resList = smartMeterService.getSmartMeterComplaintsData(reqMap);
							System.out.println("@ SmartmetersController > getSmartMeterComplaintsReport > resList size:"+resList.size());
							
							model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
							model.addAttribute("resList", resList);
							model.addAttribute("fromDate", reqMap.get("fromDate").toString());
							model.addAttribute("toDate", reqMap.get("toDate").toString());
							
							return "smartMeters/getSmartMeterComplaintsReport";
						} catch (Exception e) {
							//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
							return "error";
						}
					}
				  
				  
					@RequestMapping(value="/getSmartMeterComplaintsSubReport")
					public String getSmartMeterComplaintsSubReport(HttpServletRequest req, Model model,
							@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
					{

						Map<String, String> reqMap = new HashMap<String, String>();
						
						try {
							
							reqMap.put("activeRadio", compObj.get("activeRadio").toString());
							reqMap.put("circleName", compObj.get("circleName").toString());
							reqMap.put("divisionName", compObj.get("divisionName").toString());
							reqMap.put("subDivisionName", compObj.get("subDivisionName").toString()); 
							reqMap.put("sectionName", compObj.get("sectionName").toString());
							reqMap.put("complaintType", compObj.get("complaintType").toString());
							reqMap.put("category", compObj.get("category").toString());
							
							reqMap.put("fromDate", compObj.get("fromDate").toString());
							reqMap.put("toDate", compObj.get("toDate").toString());
							
							List<Map<String, Object>> resList = smartMeterService.getSmartMeterComplaintsSubData(reqMap);
							
							model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
							model.addAttribute("resList", resList);
							
							return "smartMeters/getSmartMeterComplaintsSubReport";
						} catch (Exception e) {
							//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
							return "error";
						}
					}
					
					
					  @RequestMapping(value="/fdrDtrNewChargeReport")
					  public String fdrDtrNewChargeReport(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
					  { 
						  
							HttpSession session = req.getSession();
							String loginPhno=(String) session.getAttribute("loginPhno");
							if (loginPhno != null) {
								String sessRemoteIp=(String)session.getAttribute("ipAdd");
								 //For Session Hijacking fix
								String ipAdd=smartMeterService.getClientIpAddress(req);
								if(ipAdd.equals(sessRemoteIp)){ 
									model.addAttribute("loginPhno", loginPhno);   
									 return "smartMeters/fdrDtrNewChargeReportView";
								}else{
									return "redirect:smweblogout";
								}
							}
							else{
						    	return  "login";
							}

					  }
					  
					  
						@RequestMapping(value="/getFdrDtrNewChargeReport")
						public String getFdrDtrNewChargeReport(HttpServletRequest req, Model model,
								@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
						{
							

							Map<String, String> reqMap = new HashMap<String, String>();
							
							try {
								reqMap.put("circle", compObj.get("circle").toString());
								reqMap.put("division", compObj.get("division").toString());
								reqMap.put("subdivision", compObj.get("subdivision").toString());
								reqMap.put("section", compObj.get("section").toString());
								reqMap.put("ero", compObj.get("ero").toString());
								reqMap.put("activeRadio", compObj.get("activeRadio").toString());
								
								List<Map<String, Object>> resList = smartMeterService.getFdrDtrNewChargeReportData(reqMap);
								System.out.println("@ SmartmetersController > getFdrDtrNewChargeReport > resList size:"+resList.size());
								
								model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
								model.addAttribute("resList", resList);
								
								return "smartMeters/getFdrDtrNewChargeReport";
							} catch (Exception e) {
								//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
								return "error";
							}
						}
						
						
						@RequestMapping(value="/getFdrDtrNewChargeSubReport")
						public String getFdrDtrNewChargeSubReport(HttpServletRequest req, Model model,
								@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
						{
						
							Map<String, String> reqMap = new HashMap<String, String>();
							
							try {
						
								reqMap.put("activeRadio", compObj.get("activeRadio").toString());
								reqMap.put("circleName", compObj.get("circleName").toString());
								reqMap.put("divisionName", compObj.get("divisionName").toString());
								reqMap.put("subDivisionName", compObj.get("subDivisionName").toString()); 
								reqMap.put("sectionName", compObj.get("sectionName").toString());
								reqMap.put("ero", compObj.get("ero").toString());
								reqMap.put("category", compObj.get("category").toString());

								List<Map<String, Object>> resList = smartMeterService.getFdrDtrNewChargeSubReport(reqMap);
								System.out.println("@ SmartmetersController > getFdrDtrNewChargeSubReport > resList size:"+resList.size());
								
								model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
								model.addAttribute("category", compObj.get("category").toString());
								
								model.addAttribute("resList", resList);
								
								return "smartMeters/getFdrDtrNewChargeSubReport";
							} catch (Exception e) {
								//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
								return "error";
							}
						}
						
						
						  @RequestMapping(value="/smMrtToAeslReport")
						  public String smMrtReport(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
						  { 
							  
								HttpSession session = req.getSession();
								String loginPhno=(String) session.getAttribute("loginPhno");
								if (loginPhno != null) {
									String sessRemoteIp=(String)session.getAttribute("ipAdd");
									 //For Session Hijacking fix
									String ipAdd=smartMeterService.getClientIpAddress(req);
									if(ipAdd.equals(sessRemoteIp)){ 
										model.addAttribute("loginPhno", loginPhno);   
										return "smartMeters/smMrtReportView";
									}else{
										return "redirect:smweblogout";
									}
								}
								else{
							    	return  "login";
								}

						  }
						  
						  
							@RequestMapping(value="/getSmartMetersMrtReport")
							public String getSmartMetersMrtReport(HttpServletRequest req, Model model,
									@RequestBody Map<String, Object> compObj)// throws UserSessionExpiredException 
							{
							
								Map<String, String> reqMap = new HashMap<String, String>();

								try {
									reqMap.put("circle", compObj.get("circle").toString());
									reqMap.put("division", compObj.get("division").toString());
									reqMap.put("subdivision", compObj.get("subdivision").toString());
									reqMap.put("section", compObj.get("section").toString());
									reqMap.put("ero", compObj.get("ero").toString());
									reqMap.put("activeRadio", compObj.get("activeRadio").toString());
									
									List<Map<String, Object>> resList = smartMeterService.getSmartMetersMrtReport(reqMap);
									System.out.println("@ SmartmetersController > getSmartMetersMrtReport > resList size:"+resList.size());
									
									model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
									model.addAttribute("resList", resList);
									
									return "smartMeters/getSmartMetersMrtReport";
								} catch (Exception e) {
									//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
									return "error";
								}
							}
							
							
							@RequestMapping(value="/getSmartMetersMrtSubReport")
							public String getSmartMetersMrtSubReport(HttpServletRequest req, Model model,
									@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
							{

								Map<String, String> reqMap = new HashMap<String, String>();

								try {
									
									reqMap.put("activeRadio", compObj.get("activeRadio").toString());
									reqMap.put("circleName", compObj.get("circleName").toString());
									reqMap.put("divisionName", compObj.get("divisionName").toString());
									reqMap.put("subDivisionName", compObj.get("subDivisionName").toString()); 
									reqMap.put("sectionName", compObj.get("sectionName").toString());
									reqMap.put("ero", compObj.get("ero").toString());
									reqMap.put("category", compObj.get("category").toString());

									List<Map<String, Object>> resList = smartMeterService.getSmartMetersMrtSubReport(reqMap);
									
									model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
									model.addAttribute("resList", resList);
									
									return "smartMeters/getSmartMetersMrtSubReport";
								} catch (Exception e) {
									//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
									return "error";
								}
							}
							
							
							  @RequestMapping(value="/getDailyConsumptionNegCount")
							  public String dailyConsumptionNegativeCount(HttpServletRequest req, Model model,@RequestParam("date")String date,
							  @RequestParam(value = "circle", required = false, defaultValue = "") String circleName)
							  { 
									HttpSession session = req.getSession();
									String loginPhno=(String) session.getAttribute("loginPhno");
									if (loginPhno != null) {
										String sessRemoteIp=(String)session.getAttribute("ipAdd");
										 //For Session Hijacking fix
										String ipAdd=smartMeterService.getClientIpAddress(req);
										if(ipAdd.equals(sessRemoteIp)){ 
											  model.addAttribute("loginPhno", loginPhno);   
											  model.addAttribute("date", date);
											  model.addAttribute("circleName", circleName);
											  return "smartMeters/getDailyConsumptionNegCountView";
										}else{
											return "redirect:smweblogout";
										}
									}
									else{
								    	return  "login";
									}
								  
							  }
							  
								@RequestMapping(value="/getDailyConsumptionNegCountReport")
								public String getDailyConsumptionNegCountReport(HttpServletRequest req, Model model,
										@RequestBody Map<String, Object> compObj) //throws UserSessionExpiredException 
								{
									
									Map<String, String> reqMap = new HashMap<String, String>();
									
									HttpSession session = req.getSession();
									String loginPhno=(String) session.getAttribute("loginPhno");
									if (loginPhno != null) {
										String sessRemoteIp=(String)session.getAttribute("ipAdd");
										 //For Session Hijacking fix
										String ipAdd=smartMeterService.getClientIpAddress(req);
										if(ipAdd.equals(sessRemoteIp)){ 
											
											    model.addAttribute("loginPhno", loginPhno);   
												reqMap.put("date", compObj.get("date").toString());
												reqMap.put("circleName", compObj.get("circleName").toString());
												List<Map<String, Object>> resList = smartMeterService.getDailyConsumptionNegCountReport(reqMap);
												model.addAttribute("resList", resList);
												return "smartMeters/getDailyConsumptionNegCountReport";
												
										}else{
											return "redirect:smweblogout";
										}
									}
									else{
								    	return  "login";
									}			
								}
								
								
								@RequestMapping(value = "getSmStreetLightsOrGovtDetailsOnClickServiceNo")
								public String getSmStreetLightsOrGovtDetailsOnClickServiceNo(HttpServletRequest req, Model model,@RequestBody Map<String, Object> compObj) throws Exception {

									HttpSession session = req.getSession();
									String loginPhno=(String) session.getAttribute("loginPhno");
									if (loginPhno != null) {
										String sessRemoteIp=(String)session.getAttribute("ipAdd");
										 //For Session Hijacking fix
										String ipAdd=smartMeterService.getClientIpAddress(req);
										if(ipAdd.equals(sessRemoteIp)){ 
											model.addAttribute("loginPhno", loginPhno);  
											model.addAttribute("compObj", compObj);  
											List<Map<String, Object>> resList = smartMeterService.getSmStreetLightsOrGovtDetailsOnClickServiceNo(compObj);
											model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
											model.addAttribute("resList", resList);

											if(compObj.get("category").toString().equals("S"))
												return "smartMeters/getSmStreetLightsSubReport";
											else if(compObj.get("category").toString().equals("G"))
												return "smartMeters/getSmGovtBodiesSubReport";
											else
												return "error";
												
										}else{
											return "redirect:smweblogout";
										}
									}
									else{
								    	return  "login";
									}
							  }
								
								
								  @RequestMapping(value="/dtrSaidiSaifi")
								  public String dtrLoadAnalysisSaidiSaifi(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
								  { 
										HttpSession session = req.getSession();
										String loginPhno=(String) session.getAttribute("loginPhno");
										if (loginPhno != null) {
											String sessRemoteIp=(String)session.getAttribute("ipAdd");
											 //For Session Hijacking fix
											String ipAdd=smartMeterService.getClientIpAddress(req);
											if(ipAdd.equals(sessRemoteIp)){ 
												model.addAttribute("loginPhno", loginPhno);   
												return "getDtrSaidiSaifiReportView";
											}else{
												return "redirect:smweblogout";
											}
										}
										else{
									    	return  "login";
										}
								        
								  }
								  
								  
									@RequestMapping(value="/getDtrSaidiSaifiReport")
									public String getDtrSaidiSaifiReport(HttpServletRequest req, Model model,
											@RequestBody Map<String, Object> compObj) 
									{
										
										Map<String, String> reqMap = new HashMap<String, String>();
										
										try {
											reqMap.put("circle", compObj.get("circle").toString());
											reqMap.put("division", compObj.get("division").toString());
											reqMap.put("subdivision", compObj.get("subdivision").toString());
											reqMap.put("section", compObj.get("section").toString());
											reqMap.put("ero", compObj.get("ero").toString());
											reqMap.put("activeRadio", compObj.get("activeRadio").toString());

											
											SimpleDateFormat inputFormat = new SimpleDateFormat("yyyy-MM-dd");
											SimpleDateFormat outputFormat = new SimpleDateFormat("dd-MMM-yyyy");
											
											Date fromDate = inputFormat.parse(compObj.get("fromDate").toString());
											Date toDate = inputFormat.parse(compObj.get("toDate").toString());
											
											String fromDateFormatted = outputFormat.format(fromDate);
											String toDateFormatted = outputFormat.format(toDate);
											
											reqMap.put("fromDate", fromDateFormatted);
											reqMap.put("toDate", toDateFormatted);
											
											List<Map<String, Object>> resList = smartMeterService.getDtrSaidiSaifiReport(reqMap);
											//System.out.println("@ SmartmetersController > getSmartMeterDcRcReport > resList size:"+resList.size());
											
											model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
											model.addAttribute("resList", resList);
											
											return "smartMeters/getDtrSaidiSaifiReport";
										} catch (Exception e) {
											//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
											return "error";
										}
									}
					
									  @RequestMapping(value="/dtrAnalysis")
									  public String dtrAnalysis(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
									  { 
											HttpSession session = req.getSession();
											String loginPhno=(String) session.getAttribute("loginPhno");
											if (loginPhno != null) {
												String sessRemoteIp=(String)session.getAttribute("ipAdd");
												 //For Session Hijacking fix
												String ipAdd=smartMeterService.getClientIpAddress(req);
												if(ipAdd.equals(sessRemoteIp)){ 
													model.addAttribute("loginPhno", loginPhno);   
													return "getDtrAnalysisView";
												}else{
													return "redirect:smweblogout";
												}
											}
											else{
										    	return  "login";
											}
									        
									  }
									  
									  
										@RequestMapping(value="/getDtrAnalysisReport")
										public String getDtrAnalysisReport(HttpServletRequest req, Model model,
												@RequestBody Map<String, Object> compObj) 
										{
											Map<String, String> reqMap = new HashMap<String, String>();
											
											try {
												
												reqMap.put("circle", compObj.get("circle").toString());
												reqMap.put("division", compObj.get("division").toString());
												reqMap.put("subdivision", compObj.get("subdivision").toString());
												reqMap.put("section", compObj.get("section").toString());
												reqMap.put("ero", compObj.get("ero").toString());
												reqMap.put("activeRadio", compObj.get("activeRadio").toString());
												reqMap.put("activeRadio2", compObj.get("activeRadio2").toString());
												reqMap.put("slotType", compObj.get("slotType").toString());

												if(compObj.get("activeRadio2").toString().equalsIgnoreCase("month")) {
													reqMap.put("monYear", compObj.get("monYear").toString());
													model.addAttribute("monYear", compObj.get("monYear").toString());
												}else if(compObj.get("activeRadio2").toString().equalsIgnoreCase("duration")) {
													
													SimpleDateFormat inputFormat = new SimpleDateFormat("yyyy-MM-dd");
													SimpleDateFormat outputFormat = new SimpleDateFormat("dd-MMM-yyyy");
													Date fromDate = inputFormat.parse(compObj.get("fromDate").toString());
													Date toDate = inputFormat.parse(compObj.get("toDate").toString());
													String fromDateFormatted = outputFormat.format(fromDate);
													String toDateFormatted = outputFormat.format(toDate);
													model.addAttribute("fromDate", fromDateFormatted);
													model.addAttribute("toDate", toDateFormatted);
													reqMap.put("fromDate", fromDateFormatted);
													reqMap.put("toDate", toDateFormatted);
												}
												
												List<Map<String, Object>> resList = smartMeterService.getDtrAnalysisReport(reqMap);
												//System.out.println("@ SmartmetersController > getDtrAnalysisReport > resList size:"+resList.size());
												model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
												model.addAttribute("activeRadio2", compObj.get("activeRadio2").toString());
												model.addAttribute("slotType", compObj.get("slotType").toString());
												model.addAttribute("resList", resList);
												return "getDtrAnalysisReport";
											} catch (Exception e) {
												//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
												e.getStackTrace();
												return "error";
											}
										}
										
										
										@RequestMapping(value="/getDtrAnalysisReportSubReport")
										public String getDtrAnalysisReportSubReport(HttpServletRequest req, Model model,
												@RequestBody Map<String, Object> compObj) 
										{

											Map<String, String> reqMap = new HashMap<String, String>();
											try {
												reqMap.put("activeRadio", compObj.get("activeRadio").toString());
												reqMap.put("circleName", compObj.get("circleName").toString());
												reqMap.put("divisionName", compObj.get("divisionName").toString());
												reqMap.put("subDivisionName", compObj.get("subDivisionName").toString()); 
												reqMap.put("sectionName", compObj.get("sectionName").toString());
												reqMap.put("category", compObj.get("category").toString());
												reqMap.put("value", compObj.get("value").toString());
												reqMap.put("activeRadio2", compObj.get("activeRadio2").toString());
												reqMap.put("slotType", compObj.get("slotType").toString());
												
												if(compObj.get("activeRadio2").toString().equalsIgnoreCase("month")) {
													reqMap.put("monYear", compObj.get("monYear").toString());
													model.addAttribute("monYear", compObj.get("monYear").toString());
												}else if(compObj.get("activeRadio2").toString().equalsIgnoreCase("duration")) {
																										
													//SimpleDateFormat inputFormat = new SimpleDateFormat("yyyy-MM-dd");
													//SimpleDateFormat outputFormat = new SimpleDateFormat("dd-MMM-yyyy");
													//Date fromDate = inputFormat.parse(compObj.get("fromDate").toString());
													//Date toDate = inputFormat.parse(compObj.get("toDate").toString());
													//String fromDateFormatted = outputFormat.format(fromDate);
													//String toDateFormatted = outputFormat.format(toDate);
													model.addAttribute("fromDate", compObj.get("fromDate").toString());
													model.addAttribute("toDate", compObj.get("toDate").toString());
													reqMap.put("fromDate", compObj.get("fromDate").toString());
													reqMap.put("toDate", compObj.get("toDate").toString());	
												}

												List<Map<String, Object>> resList = smartMeterService.getDtrAnalysisReportSubReport(reqMap);
												//System.out.println("@ SmartmetersController > getDtrAnalysisReportSubReport > resList size:"+resList.size());
												model.addAttribute("activeRadio", compObj.get("activeRadio").toString());
												model.addAttribute("resList", resList);
												model.addAttribute("category", compObj.get("category").toString());
												return "getDtrAnalysisReportSubReport";
												
											} catch (Exception e) {
												//return SYSTEM_PAGES.ERROR_500.getCUSTOM_ERROR_PAGE();
												return "error";
											}
										}
										
										
										  // currently not using, just created ui template in web, instead using power bi, /prepaidServices
										  @RequestMapping(value="/prepaidConfig")
										  public String prepaidConfig(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)
										  { 
												HttpSession session = req.getSession();
												String loginPhno=(String) session.getAttribute("loginPhno");
												if (loginPhno != null) {
													String sessRemoteIp=(String)session.getAttribute("ipAdd");
													 //For Session Hijacking fix
													String ipAdd=smartMeterService.getClientIpAddress(req);
													if(ipAdd.equals(sessRemoteIp)){ 
														model.addAttribute("loginPhno", loginPhno);   
														return "/getPrepaidConfigView";
													}else{
														return "redirect:smweblogout";
													}
												}
												else{
											    	return  "login";
												} 
										  }
										  
										  
										  @RequestMapping(value="/totalPrepaidServices")
										  public String totalPrepaidServices(HttpServletRequest req, Model model,
										  @RequestParam(value = "param1", required = false, defaultValue = "") String param1)
										  { 
												HttpSession session = req.getSession();
												String loginPhno=(String) session.getAttribute("loginPhno");
												if (loginPhno != null) {
													String sessRemoteIp=(String)session.getAttribute("ipAdd");
													 //For Session Hijacking fix
													String ipAdd=smartMeterService.getClientIpAddress(req);
													if(ipAdd.equals(sessRemoteIp)){ 
														  model.addAttribute("loginPhno", loginPhno);   
														  model.addAttribute("circleName", param1);
														  return "getTotalPrepaidServicesView";
													}else{
														return "redirect:smweblogout";
													}
												}
												else{
											    	return  "login";
												}
										  }
										  
											@RequestMapping(value="/getTotalPrepaidServicesReport")
											public String getTotalPrepaidServicesReport(HttpServletRequest req, Model model,
													@RequestBody Map<String, Object> compObj) 
											{
												Map<String, String> reqMap = new HashMap<String, String>();
												HttpSession session = req.getSession();
												String loginPhno=(String) session.getAttribute("loginPhno");
												if (loginPhno != null) {
													String sessRemoteIp=(String)session.getAttribute("ipAdd");
													 //For Session Hijacking fix
													String ipAdd=smartMeterService.getClientIpAddress(req);
													if(ipAdd.equals(sessRemoteIp)){ 
														    model.addAttribute("loginPhno", loginPhno);   
															//reqMap.put("circleName", compObj.get("circleName").toString());
															List<Map<String, Object>> resList = smartMeterService.getTotalPrepaidServicesReport(reqMap);
															System.out.println("@ getTotalPrepaidServicesReport list size:"+resList.size());
															model.addAttribute("resList", resList);
															return "getTotalPrepaidServicesReport";
													}else{
														return "redirect:smweblogout";
													}
												}
												else{
											    	return  "login";
												}			
											}
											 
											  @RequestMapping(value="/ledgerReport")
											  public String ledgerReport(HttpServletRequest req, Model model,RedirectAttributes redirectAttrs)//throws UserSessionExpiredException 
											  { 

													HttpSession session = req.getSession();
													String loginPhno=(String) session.getAttribute("loginPhno");
													if (loginPhno != null) {
														String sessRemoteIp=(String)session.getAttribute("ipAdd");
														 //For Session Hijacking fix
														String ipAdd=smartMeterService.getClientIpAddress(req);
														if(ipAdd.equals(sessRemoteIp)){ 
															model.addAttribute("loginPhno", loginPhno);   
															return "getLedgerReportView";
														}else{
															return "redirect:smweblogout";
														}
													}
													else{
												    	return  "login";
													}
											        
											  }
											  
												@RequestMapping(value = "getOfficeDropDownSelectionsDataWithPrepaidLedgetSCNO")
												public @ResponseBody String getOfficeDropDownSelectionsDataWithPrepaidLedgetSCNO(HttpServletRequest req,
														RedirectAttributes redirectAttrs, @RequestBody Map<String, Object> compObj)
														throws Exception {
													String res = "fail";
													HttpSession session = req.getSession();
													Map<String, String> reqMap = new HashMap<String, String>();
													try {
														String loginPhno=(String) session.getAttribute("loginPhno");
														if (loginPhno != null) {
															String sessRemoteIp=(String)session.getAttribute("ipAdd");
															//For Session Hijacking fix
															String ipAdd=smartMeterService.getClientIpAddress(req);
															if(ipAdd.equals(sessRemoteIp)){ 
														reqMap.put("keyType", compObj.get("keyType").toString());
														reqMap.put("selVal", compObj.get("selVal").toString());
														reqMap.put("activeRadio", compObj.get("activeRadio").toString());
														
														List<Object> dataList = new ArrayList<Object>();
														List<Map<String, Object>> list = smartMeterService.getOfficeMasterDropDownData(reqMap);
														List<Map<String, Object>> prepaidServiceNumbersList = smartMeterService.getPrepaidServiceNumbersListByCircleDivisionId(reqMap);
														if(list == null) {list = new ArrayList<>();}
														dataList.add(list);
														dataList.add(prepaidServiceNumbersList);
														
														
														if (list != null) {
															   Gson gson = new GsonBuilder().setPrettyPrinting().create();
															   res = gson.toJson(dataList);
													    }
													  }
												     }
													} catch (Exception e) {
														res = "error";
														e.printStackTrace();
													}
													return res;
												}
												
												@RequestMapping(value="/getPrepaidDailyLedgerReportByScNo")
												public String getPrepaidDailyLedgerReportByScNo(HttpServletRequest req, Model model,
														@RequestBody Map<String, Object> compObj) 
												{
													Map<String, String> reqMap = new HashMap<String, String>();
													HttpSession session = req.getSession();
													String loginPhno=(String) session.getAttribute("loginPhno");
													if (loginPhno != null) {
														String sessRemoteIp=(String)session.getAttribute("ipAdd");
														 //For Session Hijacking fix
														String ipAdd=smartMeterService.getClientIpAddress(req);
														if(ipAdd.equals(sessRemoteIp)){ 
															    model.addAttribute("loginPhno", loginPhno);   
																reqMap.put("scno", compObj.get("scno").toString());
																reqMap.put("activeRadio", compObj.get("activeRadio").toString());
																List<Map<String, Object>> resList = smartMeterService.getPrepaidDailyLedgerReportByScNo(reqMap);
																//System.out.println("@ getPrepaidDailyLedgerReportByScNo list size:"+resList.size());
																model.addAttribute("resList", resList);
																return "getPrepaidDailyLedgerReport";
														}else{
															return "redirect:smweblogout";
														}
													}
													else{
												    	return  "login";
													}			
												}
}
