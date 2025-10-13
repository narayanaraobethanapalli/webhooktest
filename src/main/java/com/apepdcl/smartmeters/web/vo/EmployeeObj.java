package com.apepdcl.smartmeters.web.vo;

import java.io.Serializable;

import org.json.simple.JSONArray;

public class EmployeeObj implements Serializable{

	private static final long serialVersionUID = 1L;
	
	private String id;
	private String userName;
	private String pwd;
	private String firstName;
	private String lastName;
	private String recordStatus;
	private String userRole;
	private String flag;
	private JSONArray jsonArr;
	
	public String getId() {
		return id;
	}
	public void setId(String id) {
		this.id = id;
	}
	public String getUserName() {
		return userName;
	}
	public void setUserName(String userName) {
		this.userName = userName;
	}
	public String getPwd() {
		return pwd;
	}
	public void setPwd(String pwd) {
		this.pwd = pwd;
	}
	public String getFirstName() {
		return firstName;
	}
	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}
	public String getLastName() {
		return lastName;
	}
	public void setLastName(String lastName) {
		this.lastName = lastName;
	}
	public String getRecordStatus() {
		return recordStatus;
	}
	public void setRecordStatus(String recordStatus) {
		this.recordStatus = recordStatus;
	}
	public String getUserRole() {
		return userRole;
	}
	public void setUserRole(String userRole) {
		this.userRole = userRole;
	}
	public String getFlag() {
		return flag;
	}
	public void setFlag(String flag) {
		this.flag = flag;
	}
	public JSONArray getJsonArr() {
		return jsonArr;
	}
	public void setJsonArr(JSONArray jsonArr) {
		this.jsonArr = jsonArr;
	}
	
	@Override
	public String toString() {
		return "EmployeeObj [id=" + id + ", userName=" + userName + ", pwd=" + pwd + ", firstName=" + firstName
				+ ", lastName=" + lastName + ", recordStatus=" + recordStatus + ", userRole=" + userRole + ", flag="
				+ flag + ", jsonArr=" + jsonArr + "]";
	}
	
	
	
	
}
