package com.apepdcl.smartmeters.web.util;
/**
 * 
 * @author KHAJA
 * @since 26-06-2018
 *
 */

public class CustomEncription {
    private static final String IV =   "00000000000000000000000000000000";
    private static final String SALT = "00000000000000000000000000000000";
    private static final int KEY_SIZE = 128;
    private static final int ITERATION_COUNT = 10000;
    private static final String PASSPHRASE = "eP_SmW@apepdcl";
    
    /**
     * @param PLAIN_TEXT
     * @return
     */
    public static String Encrypt(String PLAIN_TEXT) {
        CustomEncriptionHelper util = new CustomEncriptionHelper(KEY_SIZE, ITERATION_COUNT);
        String encrypt = util.encrypt(SALT, IV, PASSPHRASE, PLAIN_TEXT);        
        return encrypt;
    }
    
   
    /**
     * @param CIPHER_TEXT
     * @return
     */
    public static String  Decrypt(String CIPHER_TEXT) {
        CustomEncriptionHelper util = new CustomEncriptionHelper(KEY_SIZE, ITERATION_COUNT);
        String decrypt = util.decrypt(SALT, IV, PASSPHRASE, CIPHER_TEXT);
        return decrypt;
    }
    
    public static void main(String args[])
    {
    	String PLAIN_TEXT = "Aaa111@";
    	String str="7%2F7HmyLmtkhYkWVSHA9gLQ%3D%3D";
    	String CIPHER_TEXT = Encrypt(PLAIN_TEXT);
    	System.out.println(CIPHER_TEXT);
    	System.out.println(Decrypt(CIPHER_TEXT));
    	System.out.println(Decrypt(str));
    }
}
