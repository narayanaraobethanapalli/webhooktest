package com.apepdcl.smartmeters.web.security;

import java.util.HashMap;
import java.util.Map;

import javax.persistence.EntityManagerFactory;
import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.boot.orm.jpa.EntityManagerFactoryBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.context.annotation.PropertySource;
import org.springframework.core.env.Environment;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.orm.jpa.JpaTransactionManager;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.EnableTransactionManagement;

import com.apepdcl.smartmeters.web.config.BoneCPConfigDB1;




@Configuration
@PropertySource({ "classpath:application.properties" })
/*
 * @EnableJpaRepositories( basePackages = "com.apepdcl.ccccrm.repository",
 * entityManagerFactoryRef = "dbEntityManagerFactroy1", transactionManagerRef =
 * "dbTransactionManager1" )
 */
@EnableTransactionManagement
@EnableJpaRepositories(entityManagerFactoryRef = "dbEntityManagerFactroy1", transactionManagerRef = "dbTransactionManager1", basePackages = {"com.apepdcl.smartmeters.web.repository"})
public class PersistenceUserConfiguration {
    @Autowired
    private Environment env;
    
    @Autowired
    private BoneCPConfigDB1 boneDB; 
   
    
    @Primary
    @Bean(name = "dbEntityManagerFactroy1")
    public LocalContainerEntityManagerFactoryBean getServersEntityManager(EntityManagerFactoryBuilder builder,
            @Qualifier("userDataSource") DataSource serversDataSource){
        return builder.dataSource(serversDataSource)
                .packages("com.apepdcl.smartmeters.web")
                //.persistenceUnit("repository")
                //.properties(additionalJpaProperties())
                .build();

    }
    

    Map<String,?> additionalJpaProperties(){
        Map<String,String> map = new HashMap<>();

       // map.put("hibernate.hbm2ddl.auto", "create");
        map.put("hibernate.dialect", env.getProperty("hibernate.dialect"));
        map.put("hibernate.show_sql", "false");

        return map;
    }

//    @Primary
//    @Bean(name = "dbTransactionManager1")
//    public JpaTransactionManager dbTransactionManager1(@Qualifier("dbEntityManagerFactroy1") EntityManagerFactory serversEntityManager){
//        JpaTransactionManager transactionManager = new JpaTransactionManager();
//        transactionManager.setEntityManagerFactory(serversEntityManager);
//
//        return transactionManager;
//    }
    
    @Primary
    @Bean(name = "dbTransactionManager1")
    public PlatformTransactionManager dbTransactionManager1(@Qualifier("dbEntityManagerFactroy1") EntityManagerFactory serversEntityManager){
    	return new JpaTransactionManager(serversEntityManager);
    }
    
    

    @Primary
    @Bean("userDataSource")
    public DataSource userDataSource() {
       return  boneDB.dataSource();
    }
        
 
}