package com.apepdcl.smartmeters.web.util;

import java.io.Serializable;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;




@JsonSerialize(include=JsonSerialize.Inclusion.NON_NULL)
public class ResponseObject implements Serializable {

	private static final long serialVersionUID = 1L;

	@JsonProperty("STATUS")
	private boolean status;
	
	@JsonProperty("ERROR_MSG")
	private String errorMsg;

	public boolean isStatus() {
		return status;
	}

	public void setStatus(boolean status) {
		this.status = status;
	}

	public String getErrorMsg() {
		return errorMsg;
	}

	public void setErrorMsg(String errorMsg) {
		this.errorMsg = errorMsg;
	}
	
	
		
	
}
