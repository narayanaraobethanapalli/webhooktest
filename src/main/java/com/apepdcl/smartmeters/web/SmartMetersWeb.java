package com.apepdcl.smartmeters.web;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;
import java.util.TimeZone;

import javax.annotation.PostConstruct;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.EnableAutoConfiguration;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;


@SpringBootApplication
@ComponentScan(basePackages = "com.apepdcl.smartmeters.web")
@EnableJpaRepositories
@EnableAutoConfiguration(exclude = DataSourceAutoConfiguration.class)
public class SmartMetersWeb extends SpringBootServletInitializer  {
		
	@Value("${spring.db.postGRESql.url}")
    private String URL = "";
	@Value("${spring.db.postGRESql.username}")
    private String USER = "";
	@Value("${spring.db.postGRESql.password}")
    private String PASSWORD = "";
    
		public static void main(String[] args) {
			SpringApplication.run(SmartMetersWeb.class, args);
			System.out.println("SmartMetersWeb Started-------------------------");
		}

		@Override
		protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
			return builder.sources(SmartMetersWeb.class);
		}
		
		@PostConstruct
		public void init() {
			
			//Set default JVM timezone, it requires for PostGRESql.
			// timezone from Asia/calcutta  to  Asia/Kolkata
	        TimeZone.setDefault(TimeZone.getTimeZone("Asia/Kolkata"));
	        
	        // Check current JVM timezone
	        System.out.println("JVM Default TimeZone: " + TimeZone.getDefault().getID());
	        //isPostGRESqlConnected();
		}
		
		public void isPostGRESqlConnected() {
			System.out.println("@ SmartMetersWeb > isPostGRESqlConnected.");
	        Properties props = new Properties();
	        props.setProperty("user", USER);
	        props.setProperty("password", PASSWORD);
	        try (Connection connection = DriverManager.getConnection(URL, props)) {
	            System.out.println("# Successfully connected to PostgreSQL!");
	            //System.out.println("Timezone: " + connection.getClientInfo("TimeZone"));
	        } catch (SQLException e) {
	            System.err.println("Connection failed:");
	            System.err.println("SQL State: " + e.getSQLState());
	            System.err.println("Error Code: " + e.getErrorCode());
	            System.err.println("Message: " + e.getMessage());
	            e.printStackTrace();
	        }
		}

}
