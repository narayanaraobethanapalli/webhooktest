/**
 * 
 */
package com.apepdcl.smartmeters.web.util;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;

import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.NameValuePair;
import org.apache.http.client.entity.UrlEncodedFormEntity;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.client.utils.URIBuilder;
import org.apache.http.entity.ContentType;
import org.apache.http.entity.StringEntity;
import org.apache.http.entity.mime.MultipartEntityBuilder;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.message.BasicNameValuePair;
import org.apache.http.util.EntityUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpHeaders;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.commons.CommonsMultipartFile;

import com.apepdcl.smartmeters.web.vo.DMSJsonInputVO;
import com.apepdcl.smartmeters.web.vo.DMSJsonInputVONew;






/**
 * @author Gangu naidu
 * @since 	05-09-2020
 *
 */
public class DMSHttpClient {

	/*
	 * Logger to add log messages
	 */
	private static final Logger LOGGER = (Logger) LoggerFactory.getLogger(DMSHttpClient.class);

	/**
	 * Client request method for post request
	 * @param uri
	 * @param nameValuePairs
	 * @return JSON Object
	 */
	
	
	public String sendPost(String uri, List<NameValuePair> nameValuePairs) {
		String responseObj = null;
		LOGGER.info("Client request post URI: "+uri);
		DefaultHttpClient client = new DefaultHttpClient();
		try {		
			
			HttpPost post = new HttpPost(uri);
		
			post.setEntity(new UrlEncodedFormEntity(nameValuePairs));
			HttpResponse response = client.execute(post);
			HttpEntity entity = response.getEntity();
			responseObj = EntityUtils.toString(entity);
			LOGGER.info("Response Code: "+response.getStatusLine().getStatusCode()+ "Response: "+responseObj);
		} catch (Exception e) {
			LOGGER.error("Exception",e);
			LOGGER.error("Exception::while sending post request "+e.getMessage());
		}
		return responseObj;
	}
	
	public String senPostWithParam(String uri,String parameterName,String parameterValue){
		String responseObj = null;
		LOGGER.info("Client request post URI: "+uri);
		try{
		DefaultHttpClient client = new DefaultHttpClient();
		URIBuilder builder = new URIBuilder(uri);
		builder.setParameter(parameterName, parameterValue);

		HttpPost post = new HttpPost(builder.build());
		HttpResponse response = client.execute(post);
		HttpEntity entity = response.getEntity();
		responseObj = EntityUtils.toString(entity);
		LOGGER.info("Response Code: "+response.getStatusLine().getStatusCode()+ "Response: "+responseObj);
	} catch (Exception e) {
		LOGGER.error("Exception",e);
		LOGGER.error("Exception::while sending post request "+e.getMessage());
	}
	return responseObj;
	}
	
	/**
	 * Client request to send get request
	 * @param uri
	 * @return
	 * @throws MyApplicationException
	 */
	public String sendGET(String uri) {
		String responseObj = null;
		LOGGER.info("Client request post URI: "+uri);
		DefaultHttpClient client = new DefaultHttpClient();
		
		HttpGet get = new HttpGet(uri);
		try {		
			HttpResponse response = client.execute(get);
			HttpEntity entity = response.getEntity();
			responseObj = EntityUtils.toString(entity);
			LOGGER.info("Response Code: "+response.getStatusLine().getStatusCode()+ "Response: "+responseObj);
		} catch (IOException e) {
			LOGGER.error("Exception::while sending post request "+e.getMessage());
		}
		return responseObj;
	}

	public static void main(String[] args) {
		try {

			DefaultHttpClient httpClient = new DefaultHttpClient();
			HttpPost postRequest = new HttpPost(
				"https://sapint.apeasternpower.com/rest/services/register");

			StringEntity input = new StringEntity("{\r\n\"REGISTRATIONNO\":\"3008315466\",\r\n\"COMPLAINTDETAILS\":\"DTR Failure\",\r\n\"CALLERNAME\":\"GRAMPANCHAYAT\",\r\n\"CALLERPHONENO\":\"9963154944\",\r\n\"FAILURELOCATION\":\"-\",\r\n\"SECTION_ID\":\"JAGGAMPETA\",\r\n\"REG_DATE\":\"31.08.2020 12:02:15\"\r\n}\r\n");
			input.setContentType("application/json");
			postRequest.setEntity(input);

			HttpResponse response = httpClient.execute(postRequest);

			if (response.getStatusLine().getStatusCode() != 201) {
				throw new RuntimeException("Failed : HTTP error code : "
					+ response.getStatusLine().getStatusCode());
			}

			BufferedReader br = new BufferedReader(
	                        new InputStreamReader((response.getEntity().getContent())));

			String output;
			System.out.println("Output from Server .... \n");
			while ((output = br.readLine()) != null) {
				System.out.println(output);
			}

			httpClient.getConnectionManager().shutdown();

		  } catch (MalformedURLException e) {

			e.printStackTrace();

		  } catch (IOException e) {

			e.printStackTrace();

		  }

		
		
		
		
		String uri = "http://10.10.55.88:8001/EPDCL/CCCComplaintsTracking?COMPLAINT_DAY_ID=1804161323&COMPLAINT_STATUS=COM&DISCOM_AUTHORITY=AAO&UPDATED_DT=18-Apr-2018%2012:35:17&REMARKS=Rectified&loginval=AAOVSPWEST&SEC_NAME=THATICHETLAPALEM&EMP_DESG=EPCCB_1000-287";
		/*List<NameValuePair> nameValuePairs = new ArrayList<NameValuePair>();
		nameValuePairs.add(new BasicNameValuePair("COMPLAINT_DAY_ID", "1804161323"));
		nameValuePairs.add(new BasicNameValuePair("COMPLAINT_STATUS", "COM"));
		nameValuePairs.add(new BasicNameValuePair("DISCOM_AUTHORITY", "AAO"));
		nameValuePairs.add(new BasicNameValuePair("UPDATED_DT", "18-Apr-2018 12:35:17"));
		nameValuePairs.add(new BasicNameValuePair("REMARKS", "Rectified"));
		nameValuePairs.add(new BasicNameValuePair("loginval", "AAOVSPWEST"));
		nameValuePairs.add(new BasicNameValuePair("SEC_NAME", "THATICHETLAPALEM"));
		nameValuePairs.add(new BasicNameValuePair("EMP_DESG", "EPCCB_1000-287"));*/
		
		
		//logger.info(post.sendPost(uri, nameValuePairs));
//		LOGGER.info(post.sendGET(uri));
	}
	
	
	public String sendPostJson(String uri,String inputData) {
		String responseObj = null;
		
		DefaultHttpClient client = new DefaultHttpClient();
		
		//For post
		HttpPost post = new HttpPost(uri);
		//HttpGet post = new HttpGet(uri);
		try {			
			String contentType="application/json";
			StringEntity input = new StringEntity(inputData);
			input.setContentType(contentType);
			post.setEntity(input);
			
			HttpResponse response = client.execute(post);
			LOGGER.info("Response :"+response);
			LOGGER.info("Response Code :"+response.getStatusLine()+" CODE :"+response.getStatusLine().getStatusCode());
			HttpEntity entity = response.getEntity();
			LOGGER.info("Entity :"+entity);
			responseObj = EntityUtils.toString(entity);
			LOGGER.info("Response Obj :"+responseObj);
			
		} catch (Exception e) {
			LOGGER.error("Exception",e);
			LOGGER.error("Exception in sendPostJson "+e.getMessage());
		}
		return responseObj;
	}
	
	public String sendPostJsonWithAuth(String uri,String inputData,String username,String pwd) {
		String responseObj = null;
		
		DefaultHttpClient client = new DefaultHttpClient();
		
		//For post
		HttpPost post = new HttpPost(uri);
		//HttpGet post = new HttpGet(uri);
		try {	
			//System.out.println(username+":"+pwd);
			String contentType="application/json";
			StringEntity input = new StringEntity(inputData);
			input.setContentType(contentType);
			//String credential = Base64.encodeToString( (username+":"+password).getBytes("UTF-8"), Base64.DEFAULT);
			post.setHeader("Authorization", "Basic " + (username+":"+pwd));
			post.setEntity(input);
			
			HttpResponse response = client.execute(post);
			LOGGER.info("Response :"+response);
			LOGGER.info("Response Code :"+response.getStatusLine()+" CODE :"+response.getStatusLine().getStatusCode());
			HttpEntity entity = response.getEntity();
			LOGGER.info("Entity :"+entity);
			responseObj = EntityUtils.toString(entity);
			LOGGER.info("Response Obj :"+responseObj);
			
		} catch (Exception e) {
			LOGGER.error("Exception",e);
			LOGGER.error("Exception in sendPostJson "+e.getMessage());
		}
		return responseObj;
	}
	
	public static String dmsAuthorize(String url,String username,String password){
		
		List<NameValuePair> nameValuePairs = new ArrayList<NameValuePair>();
		nameValuePairs.add(new BasicNameValuePair("username", username));
		nameValuePairs.add(new BasicNameValuePair("password", password));
		DMSHttpClient post = new DMSHttpClient();
		String serviceResponse=null;
		try {
			serviceResponse = post.sendPost(url, nameValuePairs);
			LOGGER.info("dmsAuthorize Service Response: " + serviceResponse);
		} catch (Exception ex) {
			LOGGER.error("Exception::while dmsAuthorize sending post request "+ex.getMessage());
			ex.printStackTrace();
		}
		return serviceResponse;
	}
	
	public static String createFolder(DMSJsonInputVO ivo){
		
		List<NameValuePair> nameValuePairs = new ArrayList<NameValuePair>();
		nameValuePairs.add(new BasicNameValuePair("access_token", ivo.getAccess_token()));
		nameValuePairs.add(new BasicNameValuePair("account_id", ivo.getAccount_id()));
		nameValuePairs.add(new BasicNameValuePair("folder_name", ivo.getFolder_name()));
		nameValuePairs.add(new BasicNameValuePair("is_public", "2"));
		nameValuePairs.add(new BasicNameValuePair("access_password", ivo.getAccess_password()));
		nameValuePairs.add(new BasicNameValuePair("folder_path", ivo.getFolder_path()));
		DMSHttpClient post = new DMSHttpClient();
		String serviceResponse=null;
		try {
			serviceResponse = post.sendPost(ivo.getUrl(), nameValuePairs);
			LOGGER.info("DMS createFolder Response: " + serviceResponse);
		} catch (Exception ex) {
			ex.printStackTrace();
			LOGGER.error("Exception::while DMS createFolder sending post request "+ex.getMessage());
		}
		return serviceResponse;
	}
	public static String uploadFile(DMSJsonInputVO ivo){
		
		List<NameValuePair> nameValuePairs = new ArrayList<NameValuePair>();
		nameValuePairs.add(new BasicNameValuePair("access_token", ivo.getAccess_token()));
		nameValuePairs.add(new BasicNameValuePair("account_id", ivo.getAccount_id()));
		nameValuePairs.add(new BasicNameValuePair("folder_path", ivo.getFolder_path()));
		DMSHttpClient post = new DMSHttpClient();
		String serviceResponse=null;
		try {
			serviceResponse = post.sendPostWithFile(ivo.getUrl(), nameValuePairs,ivo.getFile(),ivo);
			LOGGER.info("DMS createFolder Response: " + serviceResponse);
		} catch (Exception ex) {
			ex.printStackTrace();
			LOGGER.error("Exception::while DMS createFolder sending post request "+ex.getMessage());
		}
		return serviceResponse;
	}
public static String uploadFileNew(DMSJsonInputVONew ivo){
	
	List<NameValuePair> nameValuePairs = new ArrayList<NameValuePair>();
	nameValuePairs.add(new BasicNameValuePair("access_token", ivo.getAccess_token()));
	nameValuePairs.add(new BasicNameValuePair("account_id", ivo.getAccount_id()));
	nameValuePairs.add(new BasicNameValuePair("folder_path", ivo.getFolder_path()));
	DMSHttpClient post = new DMSHttpClient();
	String serviceResponse=null;
	try {
		serviceResponse = post.sendPostWithFileNew(ivo.getUrl(), nameValuePairs,ivo.getFile(),ivo);
		LOGGER.info("DMS createFolder Response: " + serviceResponse);
	} catch (Exception ex) {
		ex.printStackTrace();
		LOGGER.error("Exception::while DMS createFolder sending post request "+ex.getMessage());
	}
	return serviceResponse;
}
	public String sendPostWithFile(String uri, List<NameValuePair> nameValuePairs,CommonsMultipartFile file,DMSJsonInputVO ivo) {
		String responseObj = null;
		LOGGER.info("Client request post URI: "+uri);
		DefaultHttpClient client = new DefaultHttpClient();
		File tempFile=null;
		try {		
			MultipartFile multiFile=(MultipartFile) file;
			HttpPost post = new HttpPost(uri);
			tempFile=convert(multiFile);
			/*HttpEntity entity = MultipartEntityBuilder.create()
					.addPart("upload_file", new FileBody(tempFile)).build();
			
			post.setEntity(entity);
			post.setEntity(new UrlEncodedFormEntity(nameValuePairs));*/
			
			
			MultipartEntityBuilder builder = MultipartEntityBuilder.create();
		    builder.addTextBody("access_token",ivo.getAccess_token());
		    builder.addTextBody("account_id", ivo.getAccount_id());
		    builder.addTextBody("folder_path", ivo.getFolder_path());
		    builder.addBinaryBody(
		      "upload_file", tempFile, ContentType.APPLICATION_OCTET_STREAM, ivo.getFilename());
		 
		    HttpEntity multipart = builder.build();
		    post.setEntity(multipart);
						
			HttpResponse response = client.execute(post);
			HttpEntity entity1 = response.getEntity();
			LOGGER.info("Response :"+response);
			responseObj = EntityUtils.toString(entity1);
			LOGGER.info("Response Code: "+response.getStatusLine().getStatusCode()+ "Response: "+responseObj);
		} catch (Exception e) {
			e.printStackTrace();
			LOGGER.error("Exception",e);
			LOGGER.error("Exception::while send Post With File  request "+e.getMessage());
		}
		try {
			if(tempFile!=null)
				tempFile.delete();
			}catch (Exception e) {}
		return responseObj;
	}
	
	public String sendPostWithFileNew(String uri, List<NameValuePair> nameValuePairs,MultipartFile file,DMSJsonInputVONew ivo) {
		String responseObj = null;
		LOGGER.info("Client request post URI: "+uri);
		DefaultHttpClient client = new DefaultHttpClient();
		File tempFile=null;
		try {		
			MultipartFile multiFile=(MultipartFile) file;
			HttpPost post = new HttpPost(uri);
			tempFile=convert(multiFile);
			/*HttpEntity entity = MultipartEntityBuilder.create()
					.addPart("upload_file", new FileBody(tempFile)).build();
			
			post.setEntity(entity);
			post.setEntity(new UrlEncodedFormEntity(nameValuePairs));*/
			
			
			MultipartEntityBuilder builder = MultipartEntityBuilder.create();
		    builder.addTextBody("access_token",ivo.getAccess_token());
		    builder.addTextBody("account_id", ivo.getAccount_id());
		    builder.addTextBody("folder_path", ivo.getFolder_path());
		    builder.addBinaryBody(
		      "upload_file", tempFile, ContentType.APPLICATION_OCTET_STREAM, ivo.getFilename());
		 
		    HttpEntity multipart = builder.build();
		    post.setEntity(multipart);
						
			HttpResponse response = client.execute(post);
			HttpEntity entity1 = response.getEntity();
			LOGGER.info("Response :"+response);
			responseObj = EntityUtils.toString(entity1);
			LOGGER.info("Response Code: "+response.getStatusLine().getStatusCode()+ "Response: "+responseObj);
		} catch (Exception e) {
			e.printStackTrace();
			LOGGER.error("Exception",e);
			LOGGER.error("Exception::while send Post With File  request "+e.getMessage());
		}
		try {
			if(tempFile!=null)
				tempFile.delete();
			}catch (Exception e) {}
		return responseObj;
	}
	public static File convert(MultipartFile file) throws IOException {
		File convFile = new File(file.getOriginalFilename());
		convFile.createNewFile();
		FileOutputStream fos = new FileOutputStream(convFile);
		fos.write(file.getBytes());
		fos.close();
		return convFile;
	}
	
	public static String sendFastSMS(String smsUrl, String mobile, String message,String templateId) {
		LOGGER.info("SMS URL: "+smsUrl+ "MSG: "+message);
		String res="fail";
		try {
			message = URLEncoder.encode(message,"UTF-8");
			LOGGER.info("message: "+message);
		} catch (UnsupportedEncodingException e) {
			LOGGER.error("Exception while encoding message text "+e.getMessage());
			return "error";
		}
		String smsFullURL = smsUrl+"MOBILE_NO="+mobile+"&SMS_MSG="+message+"&PRIORITY=high&TEMP_ID="+templateId;
		LOGGER.info("SMS complete url: "+smsFullURL);
		try {
			URL obj = new URL(smsFullURL);
			HttpURLConnection con = (HttpURLConnection) obj.openConnection();
	 
			// optional default is GET
			con.setRequestMethod("GET");
	 
			//add request header
			con.setRequestProperty("User-Agent", "Mozilla/5.0");
	 
			int responseCode = con.getResponseCode();
			LOGGER.info("\nSending 'GET' request to URL : " + smsFullURL);
			LOGGER.info("Response Code : " + responseCode);
	 
			BufferedReader in = new BufferedReader(
			        new InputStreamReader(con.getInputStream()));
			String inputLine;
			StringBuffer response = new StringBuffer();
	 
			while ((inputLine = in.readLine()) != null) {
				response.append(inputLine);
			}
			in.close();	 
			//print result
			LOGGER.info(response.toString());
			res="success";
		}catch(Exception ex){
			LOGGER.error("Exception while sending SMS: "+ex.getMessage());
			res="error";
		}
		return res;
	}
	
	public static String downloadFile(DMSJsonInputVO ivo){
		
		List<NameValuePair> nameValuePairs = new ArrayList<NameValuePair>();
		nameValuePairs.add(new BasicNameValuePair("access_token", ivo.getAccess_token()));
		nameValuePairs.add(new BasicNameValuePair("account_id", ivo.getAccount_id()));
		nameValuePairs.add(new BasicNameValuePair("file_id", ivo.getFile_id()));
		DMSHttpClient post = new DMSHttpClient();
		String serviceResponse=null;
		try {
			serviceResponse = post.sendPost(ivo.getUrl(), nameValuePairs);
			LOGGER.info("DMS downloadFile Response: " + serviceResponse);
		} catch (Exception ex) {
			ex.printStackTrace();
			LOGGER.error("Exception::while DMS downloadFile sending post request "+ex.getMessage());
		}
		return serviceResponse;
	}
	
	public String sendPostJsonWithToken(String uri,String inputData,String token) {
		String responseObj = null;
		
		DefaultHttpClient client = new DefaultHttpClient(); //Depends on used
	//	CloseableHttpClient client = HttpClients.createDefault();
		//For post
		//System.out.println(uri);
		//System.out.println(inputData);
		HttpPost post = new HttpPost(uri);
		//HttpGet post = new HttpGet(uri);
		try {			
			post.setHeader(HttpHeaders.AUTHORIZATION, "Bearer " + token);
			String contentType="application/json";
			StringEntity input = new StringEntity(inputData);
			input.setContentType(contentType);
			post.setEntity(input);
			
			HttpResponse response = client.execute(post);
			//LOGGER.info("Response :"+response);
			//LOGGER.info("Response Code :"+response.getStatusLine()+" CODE :"+response.getStatusLine().getStatusCode());
			HttpEntity entity = response.getEntity();
			//LOGGER.info("Entity :"+entity);
			responseObj = EntityUtils.toString(entity);
			//LOGGER.info("Response Obj :"+responseObj);
			
		} catch (Exception e) {
			LOGGER.error("Exception",e);
			//LOGGER.error("Exception in sendPostJson "+e.getMessage());
		}
		return responseObj;
	}
}
