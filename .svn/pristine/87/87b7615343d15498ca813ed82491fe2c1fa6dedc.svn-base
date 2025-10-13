package com.apepdcl.smartmeters.web.security;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.builders.WebSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.authentication.logout.HeaderWriterLogoutHandler;
import org.springframework.security.web.header.writers.ClearSiteDataHeaderWriter;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;

@Configuration
@EnableWebSecurity
public class SecurityConfig extends WebSecurityConfigurerAdapter {

	@Override
	protected void configure(HttpSecurity http) throws Exception {

		//http.headers().frameOptions().sameOrigin();

		http.headers().frameOptions().sameOrigin();
		http.csrf().disable().authorizeRequests()
		.antMatchers("/login", "/smweblogout", "/home**", "/").permitAll()
		.antMatchers("/resources/**", "/static/**", "/assets/**", "**/favicon.ico").permitAll();
//		http.sessionManagement().sessionCreationPolicy(SessionCreationPolicy.IF_REQUIRED).sessionFixation()
//				.migrateSession().invalidSessionUrl("/login").maximumSessions(1).maxSessionsPreventsLogin(true);
		
//		http.csrf().disable().authorizeRequests()
//				.antMatchers("/login", "/logout", "/index**", "/").permitAll()
//				.antMatchers("/resources/**", "/static/**", "/assets/**", "**/favicon.ico").permitAll()
//				.antMatchers("/**").authenticated()
//				.anyRequest().authenticated()
//				.and()
//				.formLogin().loginPage("/login")
//				.usernameParameter("username")
//				.passwordParameter("password").successHandler(authSuccesHandler())
//				.failureHandler(new AuthFailureHandler()) 
//				.and()
//				.logout()
//				.logoutSuccessHandler(new CustomLogoutSuccessHandler())
//				.addLogoutHandler(new HeaderWriterLogoutHandler(new ClearSiteDataHeaderWriter(
//						ClearSiteDataHeaderWriter.Directive.CACHE, ClearSiteDataHeaderWriter.Directive.COOKIES,
//						ClearSiteDataHeaderWriter.Directive.STORAGE)))
//				.deleteCookies("JSESSIONID").invalidateHttpSession(true).clearAuthentication(true)
//				.logoutRequestMatcher(new AntPathRequestMatcher("/logout"));

	}
	
	
	  @Override public void configure(WebSecurity web) throws Exception {
	  web.ignoring().antMatchers("/resources/**"); 
	  }
	 
	
	@Bean
	public AuthSuccessHandler authSuccesHandler() {
		AuthSuccessHandler authSuccesHandler = new AuthSuccessHandler();
		return authSuccesHandler;
	}
}
