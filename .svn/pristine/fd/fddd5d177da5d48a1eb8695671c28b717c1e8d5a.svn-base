package com.apepdcl.smartmeters.web.security;

import javax.persistence.EntityManagerFactory;
import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.boot.autoconfigure.jdbc.DataSourceProperties;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.boot.orm.jpa.EntityManagerFactoryBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.core.env.Environment;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.orm.jpa.JpaTransactionManager;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.EnableTransactionManagement;

import com.apepdcl.smartmeters.web.config.BoneCPConfigDB1;



@Configuration
@EnableTransactionManagement
@EnableJpaRepositories(entityManagerFactoryRef = "omsEntityManagerFactory", transactionManagerRef = "omsTransactionManager", basePackages = {"com.apepdcl.smartmeters.web.repository"})

public class OmsConfig {
	 
	@Autowired
    private Environment env;
	
	@Autowired
    private BoneCPConfigDB1 boneDB; 
	
	    @Bean("omsDataSource")
	    public DataSource omsDataSource() {
		  return  boneDB.dataSourceOMS();
	    }

    @Bean(name = "omsEntityManagerFactory")
    public LocalContainerEntityManagerFactoryBean omsEntityManagerFactory(@Qualifier("omsDataSource") DataSource hubDataSource, EntityManagerFactoryBuilder builder) {
        return builder.dataSource(hubDataSource).packages("com.apepdcl.smartmeters.web")
                .build();
    }

   
    @Bean(name = "omsTransactionManager")
    public PlatformTransactionManager omsTransactionManager(@Qualifier("omsEntityManagerFactory") EntityManagerFactory factory) {
        return new JpaTransactionManager(factory);
    }

}
