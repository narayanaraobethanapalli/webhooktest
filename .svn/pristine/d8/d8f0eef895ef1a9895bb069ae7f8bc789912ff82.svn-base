package com.apepdcl.smartmeters.web.util;
/**
 * 
 * @author KHAJA
 * @since 26-06-2018
 *
 */
import java.io.IOException;
import java.util.List;

import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.NameValuePair;
import org.apache.http.client.entity.UrlEncodedFormEntity;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.util.EntityUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class HttpClient {
	

	/**
	 * Client request method for post request
	 * @param uri
	 * @param nameValuePairs
	 * @return JSON Object
	 */
	private static final Logger logger = LoggerFactory.getLogger(HttpClient.class);
	
	@SuppressWarnings({ "deprecation", "resource" })
	public String sendPost(String uri, List<NameValuePair> nameValuePairs) {
		String responseObj = null;
		
		DefaultHttpClient client = new DefaultHttpClient();
		HttpPost post = new HttpPost(uri);
		try {			
			post.setEntity(new UrlEncodedFormEntity(nameValuePairs));
			HttpResponse response = client.execute(post);
			HttpEntity entity = response.getEntity();
			responseObj = EntityUtils.toString(entity);
			
		} catch (IOException e) {
			
		}
		return responseObj;
	}
	
	@SuppressWarnings({ "deprecation", "resource" })
	public String sendPost(String uri) {
		String responseObj = null;
		
		DefaultHttpClient client = new DefaultHttpClient();
		HttpPost post = new HttpPost(uri);
		try {			
			logger.info("Inside sendPost of HttpClient........");
			HttpResponse response = client.execute(post);
			int responseCode=response.getStatusLine().getStatusCode();
			logger.info("Response Code : "+responseCode);
			if(String.valueOf(responseCode).startsWith("2"))
			{
				HttpEntity entity = response.getEntity();
				responseObj = EntityUtils.toString(entity);
			}else{
				responseObj=String.valueOf(responseCode);
			}
		} catch (IOException e) {
			logger.error("Exception in sendPost of HttpClient........"+e.getMessage());
		}
		return responseObj;
	}
	@SuppressWarnings({ "deprecation", "resource" })
	public String sendGet(String uri) {
		String responseObj = null;
		
		DefaultHttpClient client = new DefaultHttpClient();
		HttpGet post = new HttpGet(uri);
		try {			
			logger.info("Inside sendGet of HttpClient........");
			HttpResponse response = client.execute(post);
			int responseCode=response.getStatusLine().getStatusCode();
			logger.info("Response Code : "+responseCode);
			if(String.valueOf(responseCode).startsWith("2")){
			HttpEntity entity = response.getEntity();
			responseObj = EntityUtils.toString(entity);
			}else{
				responseObj=String.valueOf(responseCode);
			}
			
		} catch (IOException e) {
			logger.error("Exception in sendGet of HttpClient........"+e.getMessage());
		}
		return responseObj;
	}
	@SuppressWarnings({ "deprecation", "resource" })
	public String sendGetNew(String uri,String inputData,String contentType) {
		String responseObj = null;
		
		DefaultHttpClient client = new DefaultHttpClient();
		//For post
		HttpPost post = new HttpPost(uri);
		//HttpGet post = new HttpGet(uri);
		try {			
			// inpudata is json then used this and contentType also application/json
			/*String uri="http://10.150.250.199:8080/MCCS_LT/ltFeedbackInfo";
			String inputData="{\"ltConsNum\":\"100\",\"ltRegNum\":\"123456\",\"phaseId\":\"1000-203\",\"userEmailId\":\"123456\",\"mobile\":\"97777\",\"releaseDate\":\"01-02-2017\"}";
			String contentType="application/json";*/
			StringEntity input = new StringEntity(inputData);
			input.setContentType(contentType);
			post.setEntity(input);
			
			HttpResponse response = client.execute(post);
			System.out.println("Response :"+response);
			System.out.println("Response Code :"+response.getStatusLine()+" CODE :"+response.getStatusLine().getStatusCode());
			HttpEntity entity = response.getEntity();
			System.out.println("Entity :"+entity);
			responseObj = EntityUtils.toString(entity);
			System.out.println("Response Obj :"+responseObj);
			
		} catch (Exception e) {
			e.printStackTrace();
			logger.error("Exception in sendGetNew of HttpClient........",e);
		}
		return responseObj;
	}
	
}
