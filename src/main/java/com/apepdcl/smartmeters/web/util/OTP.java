/**
 * 
 */
package com.apepdcl.smartmeters.web.util;

public class OTP {
	/*
	 * Maximum OTP value
	 */
	private static final int MAX = 999999;
	/*
	 * Minimum OTP value
	 */
	private static final int MIN = 100000;
	
	/**
	 * Helper method to generate random OTP value
	 * @return
	 */
	public static int generateOTP(){
		return (int) Math.round(Math.random() * (MAX - MIN + 1) + MIN);
	}
	
	public static void main(String[] args){
//		System.out.println("OTP::"+OTP.generateOTP());
	}

}
