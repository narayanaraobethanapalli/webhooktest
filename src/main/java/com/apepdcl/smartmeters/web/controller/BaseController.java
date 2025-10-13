package com.apepdcl.smartmeters.web.controller;


import java.util.HashMap;
import java.util.Map;
import java.util.Random;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.apepdcl.smartmeters.web.service.SmartMeterService;
import com.apepdcl.smartmeters.web.util.CustomEncription;



@Controller
public class BaseController implements ErrorController{

	Logger logger = LogManager.getLogger(this.getClass());
	
	@Autowired
	private SmartMeterService smartMeterService;
	
	 @RequestMapping("/error")
	 public String handleError(HttpServletRequest request,ModelMap model) {
		   model.addAttribute("errorCode","Server Busy...");
	      return "error";
	 }
	@Override
	public String getErrorPath() {
		System.out.println("getErrorPath");
       return "/error";
	}
	
	@RequestMapping(value = { "/generateCaptcha" }, method = RequestMethod.POST)
	public @ResponseBody String generateCaptcha(HttpSession session, ModelMap model, HttpServletRequest request)
			throws Exception {
		String returnValue = "";
		try {
			Random random = new Random();
			String token = Long.toString(Math.abs(random.nextLong()), 36);
			returnValue = token.substring(0, 6);
			
			if (returnValue.length() == 1)
				returnValue = "00000" + returnValue;
			else if (returnValue.length() == 2)
				returnValue = "0000" + returnValue;
			else if (returnValue.length() == 3)
				returnValue = "000" + returnValue;
			else if (returnValue.length() == 4)
				returnValue = "00" + returnValue;
			else if (returnValue.length() == 5)
				returnValue = "0" + returnValue;
			
			session.setAttribute("CAPTCHA", returnValue);
		} catch (Exception e) {
			System.out.println( "Exception occured in generateCaptcha() method in BaseController class !" + e.getMessage());
			logger.error("Exception occured in generateCaptcha() method in BaseController class !", e.getMessage());
		}
		
		return returnValue;
	}
	
	@RequestMapping(value= {"/","login"})
	 public String indexPage(HttpServletRequest req, ModelMap model,@RequestParam(value = "msg",required = false) String msg) throws Exception {
		logger.info("inside indexPage() of BaseController..."); 
		HttpSession session = req.getSession();
		if (session != null) {
			session.invalidate();
		}
		model.put("errorMsg", msg);
		return "login";
	}
	
	@RequestMapping(value = "smweblogout", method = RequestMethod.GET)
	public String logout(HttpServletRequest request,
			HttpServletResponse response, ModelMap model)
			throws Exception {
		HttpSession session = request.getSession(false);
		Map<String, Object> compObj=new HashMap<String, Object>();
		compObj.put("id", (String) session.getAttribute("id"));
		compObj.put("phno", (String)session.getAttribute("loginPhno"));
		compObj.put("type", "logout");
		boolean sta = smartMeterService.updateEndUserData(compObj);
		if (session!=null && !session.isNew()) {
			session.invalidate();
		}
		return "redirect:login?msg=Successfully Logout...";
	}
	@RequestMapping(value = "getOTPSMlogin")
	public @ResponseBody String getOTPSMRcToDc(HttpServletRequest req, RedirectAttributes redirectAttrs,
			@RequestBody Map<String, Object> compObj)throws Exception {
		String res = "fail";
		HttpSession session=req.getSession();
		//session.setAttribute("remoteIp", req.getRemoteAddr().toString());
		try {
			compObj.put("phno", CustomEncription.Decrypt(compObj.get("phno").toString()));
			compObj.put("captchVal", CustomEncription.Decrypt(compObj.get("captchVal").toString()));
			String ipAdd=smartMeterService.getClientIpAddress(req);
			compObj.put("ipAdd", ipAdd);
			String sessionCaptcha=(String) session.getAttribute("CAPTCHA");
			if(sessionCaptcha.equals(compObj.get("captchVal").toString())) {
			res = smartMeterService.sendOtptoEndUser(compObj, req.getSession());
			System.out.println(res);
			}else {
				res="invalid";
				session.removeAttribute("CAPTCHA");
			}
		} catch (Exception e) {
			e.printStackTrace();
			logger.error("Exception ::",e);
			res = "error";
			session.removeAttribute("CAPTCHA");
		}
		return res;
	}
	
	@RequestMapping(value = "loginvalidate", method = RequestMethod.POST)
	public String loginValidate(HttpServletRequest request,HttpServletResponse response,
			@RequestParam(value = "phno") String phno,@RequestParam(value = "captchVal") String captchVal,
			@RequestParam(value = "otpVal") String otpVal, ModelMap model)
			throws Exception {
			logger.info("phno::"+phno+"::captchVal::"+captchVal+"::otpVal::"+otpVal);
			String view="error";
		  HttpSession session=request.getSession();
		  try {
			  phno=CustomEncription.Decrypt(phno);
			  captchVal=CustomEncription.Decrypt(captchVal);
			  String sessionCaptcha=(String) session.getAttribute("CAPTCHA");
			  if(sessionCaptcha.equals(captchVal)) {
				  
				  String sessionOTP = (String) session.getAttribute("OTP");
					String otpMobile = (String) session.getAttribute("otpMobile");
					String sessRemoteIp = (String) session.getAttribute("ipAdd");
					if (sessionOTP == null || otpMobile == null) {
						logger.info("No OTP value found!");
						return "redirect:login?msg=Invalid Otp...";
					}
					if (!otpVal.equals(sessionOTP)) {
						logger.info("Invalid OTP");
						return "redirect:login?msg=Invalid Otp...";
					}
					if (!phno.equals(otpMobile)) {
						logger.info("Invalid Mobile:"+phno+"::Otp Mobile::"+otpMobile);
						return "redirect:login?msg=Invalid Data...";
					}
					String ipAdd=smartMeterService.getClientIpAddress(request);
					if(ipAdd.equals(sessRemoteIp)){ 
					
					Map<String, Object> compObj=new HashMap<String, Object>();
					compObj.put("id", (String) session.getAttribute("id"));
					compObj.put("phno", phno);
					compObj.put("type", "login");
					
					session.removeAttribute("OTP");
					session.removeAttribute("otpMobile");
					session.removeAttribute("CAPTCHA");
					
					boolean sta = smartMeterService.updateEndUserData(compObj);
					if(sta) {
					session.setAttribute("loginPhno", phno);
					model.put("loginPhno", phno);
					view="redirect:home";
					}
					}else {
						logger.info("Session Expired");
						return "redirect:login?msg=Session Expired...";
					}
			  }else {
				  return "redirect:login?msg=Session Expired...";
			  }
		  }catch (Exception e) {
			  e.printStackTrace();
			 logger.error("Exception ::",e);
		  }
		return view;
	}
	
	@RequestMapping(value= {"home"})
	public String home(HttpServletRequest req, ModelMap model) throws Exception {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			System.out.println(req.getRemoteAddr().toString()+"::"+sessRemoteIp);
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){  
				model.addAttribute("loginPhno", loginPhno);   
				return "dashboard";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}
	
	
	@RequestMapping(value= {"dailyConsumptionNegativeCount"})
	public String dailyConsumptionNegativeCount(HttpServletRequest req, ModelMap model) throws Exception {
		HttpSession session = req.getSession();
		String loginPhno=(String) session.getAttribute("loginPhno");
		if (loginPhno != null) {
			String sessRemoteIp=(String)session.getAttribute("ipAdd");
			//For Session Hijacking fix
			System.out.println(req.getRemoteAddr().toString()+"::"+sessRemoteIp);
			String ipAdd=smartMeterService.getClientIpAddress(req);
			if(ipAdd.equals(sessRemoteIp)){ 
				model.addAttribute("loginPhno", loginPhno);   
				return "dailyConsumptionNegativeCount";
			}else{
				return "redirect:smweblogout";
			}
		}
		else{
	    	return  "login";
		}
	}
	
	
}
