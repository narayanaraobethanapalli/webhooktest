package com.apepdcl.smartmeters.web.vo;


import org.codehaus.jackson.annotate.JsonProperty;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.commons.CommonsMultipartFile;

public class DMSJsonInputVONew {

	@JsonProperty("username")
	private String username;
	
	@JsonProperty("password")
	private String password;
	
	@JsonProperty("access_token")
	private String access_token;
	
	@JsonProperty("account_id")
	private String account_id;
	
	@JsonProperty("folder_name")
	private String folder_name;
	
	@JsonProperty("parent_id")
	private String parent_id;
	
	@JsonProperty("is_public")
	private String is_public;

	@JsonProperty("access_password")
	private String access_password;
	
	@JsonProperty("url")
	private String url;
	
	@JsonProperty("folder_id")
	private String folder_id;
	
	@JsonProperty("file_id")
	private String file_id;
	
	@JsonProperty("folder_path")
	private String folder_path;
	
	@JsonProperty("filename")
	private String filename;
	
	@JsonProperty("file")
	private MultipartFile file;
	
	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getAccess_token() {
		return access_token;
	}

	public void setAccess_token(String access_token) {
		this.access_token = access_token;
	}

	public String getAccount_id() {
		return account_id;
	}

	public void setAccount_id(String account_id) {
		this.account_id = account_id;
	}

	public String getFolder_name() {
		return folder_name;
	}

	public void setFolder_name(String folder_name) {
		this.folder_name = folder_name;
	}

	public String getParent_id() {
		return parent_id;
	}

	public void setParent_id(String parent_id) {
		this.parent_id = parent_id;
	}

	public String getIs_public() {
		return is_public;
	}

	public void setIs_public(String is_public) {
		this.is_public = is_public;
	}

	public String getAccess_password() {
		return access_password;
	}

	public void setAccess_password(String access_password) {
		this.access_password = access_password;
	}

	public String getUrl() {
		return url;
	}

	public void setUrl(String url) {
		this.url = url;
	}

	public MultipartFile getFile() {
		return file;
	}

	public void setFile(MultipartFile file) {
		this.file = file;
	}

	public String getFolder_id() {
		return folder_id;
	}

	public void setFolder_id(String folder_id) {
		this.folder_id = folder_id;
	}

	public String getFile_id() {
		return file_id;
	}

	public void setFile_id(String file_id) {
		this.file_id = file_id;
	}

	public String getFolder_path() {
		return folder_path;
	}

	public void setFolder_path(String folder_path) {
		this.folder_path = folder_path;
	}

	public String getFilename() {
		return filename;
	}

	public void setFilename(String filename) {
		this.filename = filename;
	}
	
}
