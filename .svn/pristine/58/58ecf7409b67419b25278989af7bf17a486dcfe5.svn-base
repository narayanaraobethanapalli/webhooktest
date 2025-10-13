package com.apepdcl.smartmeters.web.entity;

import java.util.Date;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.Id;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

import org.hibernate.annotations.GenericGenerator;

@Entity
@Table(name = "SMARTMETERS.SM_LOGIN_USER")
public class SmLoginUser {
	
	@Id
	@Column(name = "ID")
	private String ID;

	@Column(name = "MOBILE_NUM")	private String MOBILE_NUM;
	@Temporal(TemporalType.TIMESTAMP) @Column(name = "CREATE_DT") private Date CREATE_DT;
	@Temporal(TemporalType.TIMESTAMP) @Column(name = "UPDATE_DT") private Date UPDATE_DT;
	@Temporal(TemporalType.TIMESTAMP) @Column(name = "LOGIN_DT") private Date LOGIN_DT;
	@Temporal(TemporalType.TIMESTAMP) @Column(name = "LOGOUT_DT") private Date LOGOUT_DT;
	@Column(name = "RECORD_STATUS") private String RECORD_STATUS;
	@Column(name = "IP_ADDRESS") private String IP_ADDRESS;
	@Column(name = "LOGIN_COUNT") private String LOGIN_COUNT;
	
	public String getID() {
		return ID;
	}
	public void setID(String iD) {
		ID = iD;
	}
	public String getMOBILE_NUM() {
		return MOBILE_NUM;
	}
	public void setMOBILE_NUM(String mOBILE_NUM) {
		MOBILE_NUM = mOBILE_NUM;
	}
	public Date getCREATE_DT() {
		return CREATE_DT;
	}
	public void setCREATE_DT(Date cREATE_DT) {
		CREATE_DT = cREATE_DT;
	}
	public Date getLOGIN_DT() {
		return LOGIN_DT;
	}
	public void setLOGIN_DT(Date lOGIN_DT) {
		LOGIN_DT = lOGIN_DT;
	}
	public Date getLOGOUT_DT() {
		return LOGOUT_DT;
	}
	public void setLOGOUT_DT(Date lOGOUT_DT) {
		LOGOUT_DT = lOGOUT_DT;
	}
	public String getRECORD_STATUS() {
		return RECORD_STATUS;
	}
	public void setRECORD_STATUS(String rECORD_STATUS) {
		RECORD_STATUS = rECORD_STATUS;
	}
	public String getIP_ADDRESS() {
		return IP_ADDRESS;
	}
	public void setIP_ADDRESS(String iP_ADDRESS) {
		IP_ADDRESS = iP_ADDRESS;
	}
	public Date getUPDATE_DT() {
		return UPDATE_DT;
	}
	public void setUPDATE_DT(Date uPDATE_DT) {
		UPDATE_DT = uPDATE_DT;
	}
	public String getLOGIN_COUNT() {
		return LOGIN_COUNT;
	}
	public void setLOGIN_COUNT(String lOGIN_COUNT) {
		LOGIN_COUNT = lOGIN_COUNT;
	}
	
	
	
	
}
