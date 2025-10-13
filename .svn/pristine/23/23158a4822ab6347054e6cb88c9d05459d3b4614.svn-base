package com.apepdcl.smartmeters.web.repository;

import java.text.SimpleDateFormat;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;
import javax.persistence.Tuple;
import javax.persistence.TupleElement;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.hibernate.Session;
import org.hibernate.transform.AliasToEntityMapResultTransformer;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Repository;
import org.springframework.util.StringUtils;

import com.apepdcl.smartmeters.web.entity.SmLoginUser;




@Repository
public class SmartMetersRepositoryImpl implements SmartMetersRepository{

	Logger logger = LogManager.getLogger(this.getClass());
	
	@Autowired
	private EntityManagerFactory dbEntityManagerFactroy1;
	
	@Autowired
	@Qualifier("omsEntityManagerFactory")
	private EntityManagerFactory omsEntityManagerFactory;

	@Override
	public String saveSmLoginData(Map<String, Object> compObj) throws Exception {
		logger.info("start saveSmLoginData::" + compObj );
		EntityManager em = null;
		EntityTransaction transaction = null;
		String id = null;
		Query query = null;
		boolean temp=true;
		try {
			em = dbEntityManagerFactroy1.createEntityManager();
			query = em.createQuery("SELECT DISTINCT S.LOGIN_COUNT,S.ID,S.CREATE_DT FROM SmLoginUser S WHERE S.RECORD_STATUS='INACTIVE' AND TRUNC(S.CREATE_DT)=TRUNC(SYSDATE) AND S.MOBILE_NUM=:phno ORDER BY S.CREATE_DT DESC").setParameter("phno", compObj.get("phno").toString());
			List<Object[]> list = query.getResultList();
			if(list!=null) {
				if(list.size()>0) {
					temp=false;
				if(Integer.parseInt(list.get(0)[0].toString())>4) {
					logger.info("saveSmLoginData::Maximum Attempts over::" + compObj.get("phno").toString() );
				}else {
					query = em.createQuery("UPDATE SmLoginUser S SET S.LOGIN_COUNT=(S.LOGIN_COUNT+1),S.UPDATE_DT=SYSDATE WHERE S.RECORD_STATUS='INACTIVE' AND TRUNC(S.CREATE_DT)=TRUNC(SYSDATE) AND S.MOBILE_NUM=:phno ").setParameter("phno", compObj.get("phno").toString());
					transaction = em.getTransaction();
					transaction.begin();
					int c=query.executeUpdate();
					if(c>0) {
						transaction.commit();
						logger.info("saveSmLoginData::updated ::" + compObj.get("phno").toString());
						id = list.get(0)[1].toString();
					} else {
						transaction.rollback();
					}
				}
				}
			}
			
			if(temp) {
			//SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");
				
			SmLoginUser slu = new SmLoginUser();
			slu.setID(UUID.randomUUID().toString());
			slu.setCREATE_DT(new Date());
			slu.setIP_ADDRESS(compObj.get("ipAdd").toString());
			//slu.setLOGIN_DT(new Date());
			slu.setMOBILE_NUM(compObj.get("phno").toString());
			slu.setRECORD_STATUS("INACTIVE");
			slu.setLOGIN_COUNT("1");
			transaction = em.getTransaction();
			transaction.begin();
			id = (String) em.unwrap(Session.class).save(slu);
			if (!id.isEmpty()) {
				transaction.commit();
				logger.info("saveSmLoginData::saved ::" + compObj.get("phno").toString());
			} else {
				id=null;
				transaction.rollback();
			}
			}
		} catch (Exception e) {
			if (transaction != null)
				transaction.rollback();
			logger.error("Exception :saveSmLoginData: value ::" + compObj + " :: At ::" + e);
			e.printStackTrace();
			id=null;
		} finally {
			if (em != null)
				em.close();
		}
		return id;
	}
	
	@Override
	public boolean checkOnlyContactsEmployee(String phno) {
		logger.info("start checkOnlyContactsEmployee::" + phno );
		EntityManager em = null;
		boolean sta = false;
		Query query = null;
		try {
			em = dbEntityManagerFactroy1.createEntityManager();
			query = em.createNativeQuery("select NAME from contact_master1@apepdcl_website WHERE RECORD_STATUS='ACTIVE' AND MOBILE=:phno").setParameter("phno", phno);
			List<Object> list = query.getResultList();
			if(list!=null) {
				if(list.size()>0) {
					if(list.get(0)!=null)
					{
						sta = true;
					}
				}
			}
		} catch (Exception e) {
			logger.error("Exception :checkOnlyContactsEmployee: value ::" + phno + " :: At ::" + e);
			e.printStackTrace();
		} finally {
			if (em != null)
				em.close();
		}
		return sta;
	}
	
	@Override
	public List<Map<String, Object>> getLoadProfilesDataBySC(String scNo) throws Exception {
	    logger.info("start getLoadProfilesDataBySC:: scNo=" + scNo);
	    EntityManager em = null;
	    List<Map<String, Object>> resultList = new java.util.ArrayList<>();

	    try {
	        em = dbEntityManagerFactroy1.createEntityManager();

	        String sql = "SELECT DISTINCT " +
	                     "A.SCNO as SCNO, " +
	                     "A.UKSCNO as UKSCNO, " +
	                     "A.NAME as NAME, " +
	                     "A.CATEGORY as CATEGORY, " +
	                     "A.PHASE as PHASE, " +
	                     "A.CONTRACTED_LOAD as CONTRACTED_LOAD, " +
	                     "C.CIRCLE_NAME as CIRCLE_NAME, " +
	                     "C.ERO_NAME as ERO_NAME, " +
	                     "C.DIVISION_NAME as DIVISION_NAME, " +
	                     "C.SUBDIV_NAME as SUBDIV_NAME, " +
	                     "C.SECTION_NAME as SECTION_NAME " +
	                     "FROM CMTCONSUMER_M A, SMART_METERS_INSTALL_M B, OFFICE_MASTER C " +
	                     "WHERE B.RECORD_STATUS='ACTIVE' " +
	                     "AND B.AMISP='AESL' " +
	                     "AND B.APR_STATUS='APPROVED' " +
	                     "AND A.UKSCNO = B.UKSCNO " +
	                     "AND A.OFFICE_ID = C.SECTION_ID " +
	                     "AND (A.SCNO = :scNo OR B.UKSCNO = :scNo OR B.MTR_SNO = :scNo)";

	        @SuppressWarnings("unchecked")
	        List<Tuple> tuples = em.createNativeQuery(sql, Tuple.class)
	                               .setParameter("scNo", scNo)
	                               .getResultList();

	        for (Tuple t : tuples) {
	            Map<String, Object> row = new java.util.HashMap<>();
	            for (TupleElement<?> elem : t.getElements()) {
	                row.put(elem.getAlias(), t.get(elem));
	            }
	            resultList.add(row);
	        }
	        
	        logger.info("getLoadProfilesDataBySC:: rows fetched=" + resultList.size());
	    } catch (Exception e) {
	        logger.error("Exception :getLoadProfilesDataBySC:: scNo=" + scNo + " :: At ::" + e);
	        throw e;
	    } finally {
	        if (em != null) em.close();
	    }
	    return resultList;
	}
	
	
	@Override
	public List<Map<String, Object>> getloadProfileDataList(Map<String, Object> mapObj) throws Exception {
		/*
	    logger.info("start getLoadProfilesDataBySC:: scNo=" + scNo);
	    EntityManager em = null;
	    List<Map<String, Object>> resultList = new java.util.ArrayList<>();

	    try {
	        em = dbEntityManagerFactroy1.createEntityManager();

	        String sql = "SELECT DISTINCT " +
	                     "A.SCNO as SCNO, " +
	                     "A.UKSCNO as UKSCNO, " +
	                     "A.NAME as NAME, " +
	                     "A.CATEGORY as CATEGORY, " +
	                     "A.PHASE as PHASE, " +
	                     "A.CONTRACTED_LOAD as CONTRACTED_LOAD, " +
	                     "C.CIRCLE_NAME as CIRCLE_NAME, " +
	                     "C.ERO_NAME as ERO_NAME, " +
	                     "C.DIVISION_NAME as DIVISION_NAME, " +
	                     "C.SUBDIV_NAME as SUBDIV_NAME, " +
	                     "C.SECTION_NAME as SECTION_NAME " +
	                     "FROM CMTCONSUMER_M A, SMART_METERS_INSTALL_M B, OFFICE_MASTER C " +
	                     "WHERE B.RECORD_STATUS='ACTIVE' " +
	                     "AND B.AMISP='AESL' " +
	                     "AND B.APR_STATUS='APPROVED' " +
	                     "AND A.UKSCNO = B.UKSCNO " +
	                     "AND A.OFFICE_ID = C.SECTION_ID " +
	                     "AND (A.SCNO = :scNo OR B.UKSCNO = :scNo OR B.MTR_SNO = :scNo)";

	        @SuppressWarnings("unchecked")
	        List<Tuple> tuples = em.createNativeQuery(sql, Tuple.class)
	                               .setParameter("scNo", scNo)
	                               .getResultList();

	        for (Tuple t : tuples) {
	            Map<String, Object> row = new java.util.HashMap<>();
	            for (TupleElement<?> elem : t.getElements()) {
	                row.put(elem.getAlias(), t.get(elem));
	            }
	            resultList.add(row);
	        }

	        logger.info("getLoadProfilesDataBySC:: rows fetched=" + resultList.size());
	    } catch (Exception e) {
	        logger.error("Exception :getLoadProfilesDataBySC:: scNo=" + scNo + " :: At ::" + e);
	        throw e;
	    } finally {
	        if (em != null) em.close();
	    }
	    return resultList;
	    */
	    return null;
	}

	@Override
	public boolean updateSmLoginData(Map<String, Object> compObj) throws Exception {
		logger.info("start UpdateSmLoginData::" + compObj );
		EntityManager em = null;
		EntityTransaction transaction = null;
		boolean sta = false;
		Query query = null;
		String qry="";
		try {
			if(compObj.get("type").toString().equals("login"))
				qry="UPDATE SmLoginUser S SET S.LOGIN_DT=SYSDATE,S.UPDATE_DT=SYSDATE,S.RECORD_STATUS='ACTIVE' WHERE S.RECORD_STATUS='INACTIVE' AND TRUNC(S.CREATE_DT)=TRUNC(SYSDATE) AND S.MOBILE_NUM=:phno AND S.ID=:id ";
			else if(compObj.get("type").toString().equals("logout"))
				qry="UPDATE SmLoginUser S SET S.LOGOUT_DT=SYSDATE,S.UPDATE_DT=SYSDATE WHERE S.RECORD_STATUS='ACTIVE' AND TRUNC(S.CREATE_DT)=TRUNC(SYSDATE) AND S.LOGIN_DT IS NOT NULL AND S.MOBILE_NUM=:phno AND S.ID=:id";
			
			em = dbEntityManagerFactroy1.createEntityManager();
			query = em.createQuery(qry).setParameter("phno", compObj.get("phno").toString()).setParameter("id", compObj.get("id").toString());
			transaction = em.getTransaction();
			transaction.begin();
			int c=query.executeUpdate();
			if(c>0) {
				transaction.commit();
				logger.info("UpdateSmLoginData::updated ::" + compObj.get("phno").toString());
				sta = true;
			} else {
				transaction.rollback();
			}
		}catch (Exception e) {
			if (transaction != null)
				transaction.rollback();
			logger.error("Exception :UpdateSmLoginData: value ::" + compObj + " :: At ::" + e);
			e.printStackTrace();
			sta = false;
		} finally {
			if (em != null)
				em.close();
		}
		return sta;
	}
	
	@Override
	@SuppressWarnings({ "deprecation", "unchecked" })
	public List<Map<String, Object>> getOfficeMasterDropDownDataList(Map<String, String> reqMap) throws Exception {
		List<Map<String, Object>> list=null;
		EntityManager em = null;
    	try {
			String qry="";
			
			if(reqMap.get("keyType").equals("CIRCLES"))
				qry = " SELECT DISTINCT CIRCLE_NAME AS SEL_NAME,CIRCLE_ID AS SEL_ID FROM OFFICE_MASTER ORDER BY 1 ";
			else if(reqMap.get("keyType").equals("DIVISIONS"))
				qry = " SELECT DISTINCT DIVISION_NAME AS SEL_NAME,DIVISION_ID AS SEL_ID FROM OFFICE_MASTER WHERE CIRCLE_ID=:selVal ORDER BY 1 ";
			else if(reqMap.get("keyType").equals("SUBDIVISIONS"))
				qry = " SELECT DISTINCT SUBDIV_NAME AS SEL_NAME,SUBDIV_ID AS SEL_ID FROM OFFICE_MASTER WHERE DIVISION_ID=:selVal ORDER BY 1 ";
			else if(reqMap.get("keyType").equals("SECTIONS"))
				qry = " SELECT DISTINCT SECTION_NAME AS SEL_NAME,SECTION_ID AS SEL_ID FROM OFFICE_MASTER WHERE SUBDIV_ID=:selVal ORDER BY 1 ";
			else if(reqMap.get("keyType").equals("SUBSTATIONS"))
				qry = " SELECT DISTINCT A.SUB_STATION_NAME AS SEL_NAME,A.ID AS SEL_ID FROM SUBSTATION_M A, FEEDER_FLD_M B WHERE B.SSID=A.ID AND B.RECORD_STATUS='ACTIVE' AND B.OFFICE_ID=:selVal ORDER BY 1";
			else if(reqMap.get("keyType").equals("FEEDERS"))
				qry = " SELECT DISTINCT B.FEEDER_NAME||'~'||B.FEEDER_NUMBER AS SEL_NAME,B.FEEDER_NUMBER AS SEL_ID FROM SUBSTATION_M A, FEEDER_FLD_M B WHERE B.SSID=A.ID AND B.RECORD_STATUS='ACTIVE' AND B.SSID=:selVal ORDER BY 1";
			else if(reqMap.get("keyType").equals("ERO"))
				qry="SELECT DISTINCT ERO_NAME AS SEL_NAME,ERO_ID AS SEL_ID FROM OFFICE_MASTER WHERE CIRCLE_ID=:selVal ORDER BY 1";
			
			em = dbEntityManagerFactroy1.createEntityManager();
			Query query= em.createNativeQuery(qry);
			if(reqMap.get("keyType").equals("CIRCLES")) {
				list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else {
				list=query.setParameter("selVal", reqMap.get("selVal")).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}
			System.out.println("selVal::"+reqMap.get("selVal")+"::"+list.size());
		} catch (Exception e) {
			logger.error("Exception :getOfficeMasterDropDownDataList: value ::"+reqMap.get("selVal")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}finally {
			if (em != null)
				em.close();
		}
		return (list != null && !list.isEmpty()) ? list : null;
   }
	
	
	@SuppressWarnings("unchecked")
	@Override
	public List<Map<String, Object>> getSmartMeterValidationsReportData(Map<String, String> reqMap) {
		
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterValidationsReportData");
		EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		String monthYear = reqMap.get("monthYear").toString();
		
		
    	try {
    		
    		
            if(reqMap.get("circle").equals("ALL") && reqMap.get("activeRadio").equals("circle")) { 
            	cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, ";
    			cond2="";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME) ORDER BY 1 ";
    			selectedCondition = "first";
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("activeRadio").equals("division")) { // circle - division
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";

    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("activeRadio").equals("subDivision")) { // circle - division - subdivision
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("activeRadio").equals("section")) { // circle - division - subdivision - section
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			
    		}else if( reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL") && reqMap.get("activeRadio").equals("ero")) { //ero
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    		}
            
            
            
            
           if(reqMap.get("activeRadio").equals("division") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle:123 && division:ALL - division
    			
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("circle").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle - division - subdivision - section
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL")) { //ero
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";

    		} 


            
    		if(reqMap.get("activeRadio").equals("circle") && !reqMap.get("circle").equals("ALL")) { // circle with id
    			//System.out.println("@ getSmartMeterValidationsReportData > COND 10 :");
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, ";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3="GROUP BY ROLLUP(CIRCLE_NAME) ORDER BY 1";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("division") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division
    			
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "third";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision")  && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision

    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "fourth";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision - section

    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal AND SECTION_ID=:sectionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			sectionVal=reqMap.get("section");
    			selectedCondition = "fifth";
    			
    		}else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && !reqMap.get("ero").equals("ALL")) { //ero

    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND ERO_ID=:eroVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			selectedCondition = "ero";
    			
    		} 
    		
    		
    		
    		
    		if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && !reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "circleDivisionNotAllSubDivisonAll";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("circle").equals("ALL") && reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") ) { // circle - division - subdivision - section
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "circleDivisionSubDivisonNotAllSectionAll";
    		}
   		    		
    		
    		String qry = ""+cond1
    				+ " NVL(SUM(CASE WHEN vee_rule ='Improper MD kW Date' THEN 1 END ),0) AS Improper_MD_kW, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='Improper MD kVa Date' THEN 1 END ),0) AS Improper_MD_kVa, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='Abnormal Low Consumption' THEN 1 END ),0) AS Abnormal_Low_Consumption, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='Net Meter Export Reading Zero Validation' THEN 1 END ),0) AS Net_Meter_Export_Reading, "
    				+ " NVL(SUM(CASE WHEN CATEGORY NOT IN  ('2004-03','2004-02','2004-04','2004-05','2004-06','2004-07','2004-08','2004-09','2004-10') AND GOVT_TYPE='NON-GOVT' AND  vee_rule ='Abnormal High Consumption' THEN 1 END ),0) AS Abnormal_High_Consumption, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='Zero Consumption for Last 3 Month' THEN 1 END ),0) AS Zero_Consumption3, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='Zero Consumption' THEN 1 END ),0) AS Zero_Consumption, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='MD > SL' THEN 1 END ),0) AS MD_GT_SL, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='kWh unmatched with TOD kWh' THEN 1 END ),0) AS Wh_unmatched_TOD_kWh, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='MD> SL - Last 6 Months' THEN 1 END ),0) AS MD_GT_SL_Last6, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='MD> SL - Last 9 Months' THEN 1 END ),0) AS MD_GT_SL_Last9, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='PF > -0.8 and < 0.8' THEN 1 END ),0) AS PF_WRONG, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='Negative Consumption (kWh)' THEN 1 END ),0) AS Neg_Consu, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='kVAh unmatched with TOD kVAh' THEN 1 END ),0) AS kVAh_unmatched_TOD, "
    				+ " NVL(SUM(CASE WHEN vee_rule ='PF >1' THEN 1 END ),0) AS PFGT1 "
    				+ " from SMART_METERS_BILLDATA PARTITION (p"+monthYear+") A, "
    				+ " (SELECT UKSCNO,SCNO,OFFICE_ID,GOVT_TYPE,CATEGORY FROM adani_sm) B ,"
    				+ " OFFICE_MASTER C "
    				+ " WHERE Amisp ='AESL' AND A.UKSCNO = B.UKSCNO  AND B.OFFICE_ID= C.SECTION_ID  and A.RECORD_STATUS='ACTIVE' "
    				+ cond2
    				+ cond3;
    		
    		//System.out.println("@#$ qry>"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
			if(reqMap.get("circle").equals("ALL")) {
				list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("second".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("third".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fourth".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fifth".equals(selectedCondition)){
				
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal)
						.setParameter("sectionVal", sectionVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			}else if("ero".equals(selectedCondition)){
				
    			circleVal=reqMap.get("circle");
    			eroVal=reqMap.get("ero");
				list=query.setParameter("circleVal", circleVal).setParameter("eroVal", eroVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}
			
             if("circleDivisionNotAllSubDivisonAll".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			 }else if("circleDivisionSubDivisonNotAllSectionAll".equals(selectedCondition)){
					list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();	
		     }
			
    		//list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		//System.out.println("@ getSmartMeterValidationsReportData > list size : "+list.size());
    		
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterValidationsReportData: value ::"+reqMap.get("section_id")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<Map<String, Object>> getSmartMeterDcRcData(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterDcRcData");
		EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		
    	try {
    		
    		
            if(reqMap.get("circle").equals("ALL") && reqMap.get("activeRadio").equals("circle")) { 
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2="";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			selectedCondition = "first";
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("activeRadio").equals("division")) { // circle - division
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";

    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("activeRadio").equals("subDivision")) { // circle - division - subdivision
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("activeRadio").equals("section")) { // circle - division - subdivision - section
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			
    		}else if( reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL") && reqMap.get("activeRadio").equals("ero")) { //ero
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    		}
            
            
            
            
           if(reqMap.get("activeRadio").equals("division") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle:123 && division:ALL - division
    			
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("circle").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle - division - subdivision - section
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL")) { //ero
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";

    		} 


            
           
    		if(reqMap.get("activeRadio").equals("circle") && !reqMap.get("circle").equals("ALL")) { // circle with id
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3="GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("division") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division
    			
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "third";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision")  && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision

    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "fourth";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision - section

    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal AND SECTION_ID=:sectionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			sectionVal=reqMap.get("section");
    			selectedCondition = "fifth";
    			
    		}else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && !reqMap.get("ero").equals("ALL")) { //ero

    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND ERO_ID=:eroVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			selectedCondition = "ero";
    			
    		} 
    		
    		
    		
    		
    		if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && !reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(C.DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "circleDivisionNotAllSubDivisonAll";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("circle").equals("ALL") && reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") ) { // circle - division - subdivision - section
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "circleDivisionSubDivisonNotAllSectionAll";
    		}

    		
    		String qry=""+cond1
    				//+ "SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME, "

    				+ " SUM(CASE WHEN DC_REQUEST_DT IS NOT NULL THEN 1 END) AS DISCONNECTION_TRIGGERED, "
    				+ " SUM(CASE WHEN (DISCONNECTION_DT IS NOT NULL) or (RECONNECTION_DT is not null AND DISCONNECTION_DT IS  NULL)  THEN 1 END) AS DISCONNECTED, "
    				+ " SUM(CASE WHEN DC_REQUEST_DT IS NOT NULL THEN 1 END) -  SUM(CASE WHEN (DISCONNECTION_DT IS NOT NULL) or (RECONNECTION_DT is not null AND DISCONNECTION_DT IS  NULL)  THEN 1 END) AS BAL_TO_DISCONNECT,"
    				+ " SUM(CASE WHEN RC_REQUEST_DT IS NOT NULL THEN 1 END) AS RECONNECTION_TRIGGERED, "
    				+ " SUM(CASE WHEN RECONNECTION_DT IS NOT NULL THEN 1 END) AS RECONNECTED, "
    				+ " SUM(CASE WHEN RC_REQUEST_DT IS NOT NULL THEN 1 END) - SUM(CASE WHEN RECONNECTION_DT IS NOT NULL THEN 1 END) AS BAL_TO_RECONNECT, "
    				+ " SUM(CASE WHEN RC_COMPLAINT_ID IS NOT NULL THEN 1 END) AS RECONNECT_COMPLAINT_RAISED, "
    				+ " SUM(CASE WHEN RC_COMPLAINT_ID IS NOT NULL AND RECONNECTION_DT IS NOT NULL  THEN 1 END) AS RECONNECT_COMPLAINT_CLOSED, "
    				+ " SUM(CASE WHEN DC_COMPLAINT_ID IS NOT NULL THEN 1 END) AS DISCONNECT_COMPLAINT_RAISED, "
    				+ " SUM(CASE WHEN DC_COMPLAINT_ID IS NOT NULL AND DISCONNECTION_DT IS NOT NULL THEN 1 END) AS DISCONNECT_COMPLAINT_CLOSED "
    				+ " FROM SMART_DC_RC_DETAILS A, CMTCONSUMER_M B, OFFICE_MASTER C "
    				+ " WHERE C.SECTION_ID = B.OFFICE_ID AND A.UKSCNO = B.UKSCNO AND TO_CHAR(CREATE_DT,'mm-yyyy') >= '06-2025' AND A.RECORD_STATUS ='ACTIVE' "
    				+ cond2
    				//+ "--AND (CIRCLE_ID='\"+Circle+\"' OR 'ALL'='\"+Circle+\"') "
    				//+ " GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 "
    				+ cond3;
    		
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
			if(reqMap.get("circle").equals("ALL")) {
				list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("second".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("third".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fourth".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fifth".equals(selectedCondition)){
				
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal)
						.setParameter("sectionVal", sectionVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			}else if("ero".equals(selectedCondition)){
				
    			circleVal=reqMap.get("circle");
    			eroVal=reqMap.get("ero");
				list=query.setParameter("circleVal", circleVal).setParameter("eroVal", eroVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}
			
             if("circleDivisionNotAllSubDivisonAll".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			 }else if("circleDivisionSubDivisonNotAllSectionAll".equals(selectedCondition)){
					list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();	
		     }
			
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterDcRcData: value ::"+reqMap.get("section_id")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}
	
	@Override
	public List<Map<String, Object>> getvoltageMissingServicesCTReport(Map<String, String> reqMap) {
	    List<Map<String, Object>> list = new ArrayList<>();
	    EntityManager entityManager = null;

	    
	    String selectCond = "";
	    String filterCondition = "";
	    
	    String activeRadio = reqMap.getOrDefault("activeRadio", "");
	    String circle = reqMap.getOrDefault("circle", "");
	    String division = reqMap.getOrDefault("division", "");
	    String subdivision = reqMap.getOrDefault("subdivision", "");
	    String section = reqMap.getOrDefault("section", "");
	    String month = reqMap.getOrDefault("month", "");


	    try {
	    	
	    	
	    	if("section".equals(activeRadio)) {
	    		selectCond = " circle_name,circle_id,division_name,division_id,subdiv_name,subdiv_id,section_name,section_id ";
	    	}
	    	else if("subDivision".equals(activeRadio)) {
	    		selectCond = " circle_name,circle_id,division_name,division_id,subdiv_name,subdiv_id ";
	    	}
	    	else if("division".equals(activeRadio)) {
	    		selectCond = " circle_name,circle_id,division_name,division_id ";
	    	}
	    	else {
	    		selectCond = " circle_name,circle_id ";
	    	}
	    	
	    	if(!"ALL".equals(section)) {
    			filterCondition = " AND section_id = :section";
    		}
    		else if(!"ALL".equals(subdivision)) {
    			filterCondition = " AND subdiv_id = :subdivision";
    		}
    		else if(!"ALL".equals(division)) {
    			filterCondition = " AND division_id = :division";
    		}
    		else if(!"ALL".equals(circle)) {
    			filterCondition = " AND circle_id = :circle";
    		}
	    	
	    	

	        String qry = "select "+ selectCond+ " \r\n"
	        		+ ", sum(VOLT_SCS)VOLT_SCS, sum(CURR_SCS) curr_scs from(\r\n"
	        		+ "SELECT circle_name,circle_id,division_name,division_id,subdiv_name,subdiv_id,section_name,section_id,count(distinct cons_id) volt_scs, null as curr_scs  FROM SMARTMETERS.VOLT_MISSING_LT@DATA_ANALYTIC a, office_master b\r\n"
	        		+ "where a.office_id=section_id and to_char(ts,'MON-YYYY')= :month   \r\n"
	        		+filterCondition+ " \r\n"
	        		+ "group by circle_name,circle_id,division_name,division_id,subdiv_name,subdiv_id,section_name,section_id\r\n"
	        		+ "union all\r\n"
	        		+ "SELECT circle_name,circle_id,division_name,division_id,subdiv_name,subdiv_id,section_name,section_id,0 volt_scs, count(distinct cons_id) as curr_scs  FROM SMARTMETERS.CURRENT_MISSING_LT@DATA_ANALYTIC a, office_master b\r\n"
	        		+ "where a.office_id=section_id and to_char(ts,'MON-YYYY')= :month  \r\n"
	        		+filterCondition+ " \r\n"
	        		+ "group by circle_name,circle_id,division_name,division_id,subdiv_name,subdiv_id,section_name,section_id)\r\n"
	        		+ "group by "+selectCond+" \r\n"
	        		+ "ORDER BY 1,2,3,4 ";

	        entityManager = omsEntityManagerFactory.createEntityManager();
	        Query query = entityManager.createNativeQuery(qry, Tuple.class);

	        query.setParameter("month", month);
	        
	        if(!"ALL".equals(section)) {
	        	query.setParameter("section", section);
    		}
    		else if(!"ALL".equals(subdivision)) {
    			query.setParameter("subdivision", subdivision);
    		}
    		else if(!"ALL".equals(division)) {
    			query.setParameter("division", division);
    		}
    		else if(!"ALL".equals(circle)) {
    			query.setParameter("circle", circle);
    		}

	        List<Tuple> rows = query.getResultList();
	        for (Tuple row : rows) {
	            Map<String, Object> map = new HashMap<>();

	            if ("section".equals(activeRadio)) {
	                map.put("circle_name", row.get("circle_name"));
	                map.put("circle_id", row.get("circle_id"));
	                map.put("division_name", row.get("division_name"));
	                map.put("division_id", row.get("division_id"));
	                map.put("subdiv_name", row.get("subdiv_name"));
	                map.put("subdiv_id", row.get("subdiv_id"));
	                map.put("section_name", row.get("section_name"));
	                map.put("section_id", row.get("section_id"));
	            } else if ("subDivision".equals(activeRadio)) {
	                map.put("circle_name", row.get("circle_name"));
	                map.put("circle_id", row.get("circle_id"));
	                map.put("division_name", row.get("division_name"));
	                map.put("division_id", row.get("division_id"));
	                map.put("subdiv_name", row.get("subdiv_name"));
	                map.put("subdiv_id", row.get("subdiv_id"));
	            } else if ("division".equals(activeRadio)) {
	                map.put("circle_name", row.get("circle_name"));
	                map.put("circle_id", row.get("circle_id"));
	                map.put("division_name", row.get("division_name"));
	                map.put("division_id", row.get("division_id"));
	            } else {
	                map.put("circle_name", row.get("circle_name"));
	                map.put("circle_id", row.get("circle_id"));
	            }

	            map.put("volt_scs", row.get("VOLT_SCS"));
	            map.put("curr_scs", row.get("CURR_SCS"));
	            list.add(map);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (entityManager != null) entityManager.close();
	    }
	    return list;
	}
	@Override
	public List<Map<String, Object>> getvoltageMissingServicesCTCountReport(Map<String, String> reqMap) {
		List<Map<String, Object>> list = new ArrayList<>();
		EntityManager entityManager = null;
		
		
		String selectCond = "";
		String filterCondition = "";
		
		String circle = reqMap.getOrDefault("circle", "");
		String division = reqMap.getOrDefault("division", "");
		String subdivision = reqMap.getOrDefault("subdivision", "");
		String section = reqMap.getOrDefault("section", "");
		String month = reqMap.getOrDefault("month", "");
		
		
		try {
			

			if(!"".equals(section)) {
				filterCondition = " AND section_id = :section";
			}
			else if(!"".equals(subdivision)) {
				filterCondition = " AND subdiv_id = :subdivision";
			}
			else if(!"".equals(division)) {
				filterCondition = " AND division_id = :division";
			}
			else if(!"".equals(circle)) {
				filterCondition = " AND circle_id = :circle";
			}
			
			
			
			String qry = "SELECT circle_name,division_name,subdiv_name,section_name,B.SCNO AS SCNO,B.NAME AS NAME,CAT_TYPE AS CATEGORY,CONTRACTED_LOAD,COUNT(*) NO_OF_SLOTS\r\n"
					+ "FROM SMARTMETERS.VOLT_MISSING_LT@DATA_ANALYTIC A ,CMTCONSUMER_M B,OFFICE_MASTER C,NCTCATEGORY_M D\r\n"
					+ "WHERE CONS_ID=B.ID AND C.SECTION_ID=A.OFFICE_ID AND TO_CHAR(TS,'MON-YYYY')= :month\r\n"
					+ "AND CATEGORY=D.ID \r\n"
					+filterCondition
					+ " GROUP BY circle_name,division_name,subdiv_name,section_name,B.SCNO,B.NAME,CAT_TYPE, CONTRACTED_LOAD ORDER BY 1,2,3,4,5";
			
			entityManager = omsEntityManagerFactory.createEntityManager();
			Query query = entityManager.createNativeQuery(qry, Tuple.class);
			
			query.setParameter("month", month);
			
			if(!"".equals(section)) {
				query.setParameter("section", section);
			}
			else if(!"".equals(subdivision)) {
				query.setParameter("subdivision", subdivision);
			}
			else if(!"".equals(division)) {
				query.setParameter("division", division);
			}
			else if(!"".equals(circle)) {
				query.setParameter("circle", circle);
			}
			
			List<Tuple> rows = query.getResultList();
			for (Tuple row : rows) {
				Map<String, Object> map = new HashMap<>();
				
				map.put("CIRCLE_NAME", row.get("CIRCLE_NAME"));
				map.put("DIVISION_NAME", row.get("DIVISION_NAME"));
				map.put("SUBDIV_NAME", row.get("SUBDIV_NAME"));
				map.put("SECTION_NAME", row.get("SECTION_NAME"));
				map.put("SCNO", row.get("SCNO"));
				map.put("NAME", row.get("NAME"));
				map.put("CATEGORY", row.get("CATEGORY"));
				map.put("CONTRACTED_LOAD", row.get("CONTRACTED_LOAD"));
				map.put("NO_OF_SLOTS", row.get("NO_OF_SLOTS"));
				
				list.add(map);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			if (entityManager != null) entityManager.close();
		}
		return list;
	}
	
	@Override
	public List<Map<String, Object>> getCurrentMissingServicesCTCountReport(Map<String, String> reqMap) {
		List<Map<String, Object>> list = new ArrayList<>();
		EntityManager entityManager = null;
		
		
		String selectCond = "";
		String filterCondition = "";
		
		String circle = reqMap.getOrDefault("circle", "");
		String division = reqMap.getOrDefault("division", "");
		String subdivision = reqMap.getOrDefault("subdivision", "");
		String section = reqMap.getOrDefault("section", "");
		String month = reqMap.getOrDefault("month", "");
		
		
		try {
			

			if(!"".equals(section)) {
				filterCondition = " AND section_id = :section";
			}
			else if(!"".equals(subdivision)) {
				filterCondition = " AND subdiv_id = :subdivision";
			}
			else if(!"".equals(division)) {
				filterCondition = " AND division_id = :division";
			}
			else if(!"".equals(circle)) {
				filterCondition = " AND circle_id = :circle";
			}
			
			
			String qry = "SELECT circle_name,division_name,subdiv_name,section_name,B.SCNO AS SCNO,B.NAME AS NAME,CAT_TYPE AS CATEGORY,CONTRACTED_LOAD,COUNT(*) NO_OF_SLOTS\r\n"
					+ "FROM SMARTMETERS.CURRENT_MISSING_LT@DATA_ANALYTIC A ,CMTCONSUMER_M B,OFFICE_MASTER C,NCTCATEGORY_M D\r\n"
					+ "WHERE CONS_ID=B.ID AND C.SECTION_ID=A.OFFICE_ID AND TO_CHAR(TS,'MON-YYYY')= :month\r\n"
					+ "AND CATEGORY=D.ID \r\n"
					+filterCondition
					+ " GROUP BY circle_name,division_name,subdiv_name,section_name,B.SCNO,B.NAME,CAT_TYPE, CONTRACTED_LOAD ORDER BY 1,2,3,4,5";
			
			entityManager = omsEntityManagerFactory.createEntityManager();
			Query query = entityManager.createNativeQuery(qry, Tuple.class);
			
			query.setParameter("month", month);
			
			if(!"".equals(section)) {
				query.setParameter("section", section);
			}
			else if(!"".equals(subdivision)) {
				query.setParameter("subdivision", subdivision);
			}
			else if(!"".equals(division)) {
				query.setParameter("division", division);
			}
			else if(!"".equals(circle)) {
				query.setParameter("circle", circle);
			}
			
			List<Tuple> rows = query.getResultList();
			for (Tuple row : rows) {
				Map<String, Object> map = new HashMap<>();
				
				map.put("CIRCLE_NAME", row.get("CIRCLE_NAME"));
				map.put("DIVISION_NAME", row.get("DIVISION_NAME"));
				map.put("SUBDIV_NAME", row.get("SUBDIV_NAME"));
				map.put("SECTION_NAME", row.get("SECTION_NAME"));
				map.put("SCNO", row.get("SCNO"));
				map.put("NAME", row.get("NAME"));
				map.put("CATEGORY", row.get("CATEGORY"));
				map.put("CONTRACTED_LOAD", row.get("CONTRACTED_LOAD"));
				map.put("NO_OF_SLOTS", row.get("NO_OF_SLOTS"));
				
				list.add(map);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			if (entityManager != null) entityManager.close();
		}
		return list;
	}

	@Override
	public List<Map<String, Object>> getvoltageMissingCTSlots(Map<String, String> reqMap) {
	    List<Map<String, Object>> list = new ArrayList<>();
	    EntityManager entityManager = null;

	    String scNo = reqMap.getOrDefault("scNo", "");
	    String month = reqMap.getOrDefault("month", "");

	    try {
	    	String qry = "SELECT " +
	    	        "TO_CHAR(TS,'DD-MM-YYYY HH24:MI:SS') AS TS, " +
	    	        "CAST(SCNO AS VARCHAR2(50)) AS SCNO, " + 
	    	        "CAST(V_R AS NUMBER) AS V_R, " +
	    	        "CAST(V_Y AS NUMBER) AS V_Y, " +
	    	        "CAST(V_B AS NUMBER) AS V_B, " +
	    	        "CAST(I_R AS NUMBER) AS I_R, " +
	    	        "CAST(I_Y AS NUMBER) AS I_Y, " +
	    	        "CAST(I_B AS NUMBER) AS I_B " +
	    	        "FROM SMARTMETERS.VOLT_MISSING_LT@DATA_ANALYTIC " +
	    	        "WHERE SCNO = :scNo " +
	    	        "AND TO_CHAR(TS,'MON-YYYY') = :month " +
	    	        "ORDER BY TS";


	        entityManager = omsEntityManagerFactory.createEntityManager();

	        Query query = entityManager.createNativeQuery(qry, Tuple.class);
	        query.setParameter("month", month);
	        query.setParameter("scNo", scNo);

	        List<Tuple> rows = query.getResultList();
	        for (Tuple row : rows) {
	            Map<String, Object> map = new HashMap<>();

	            map.put("TS", row.get("TS"));
	            map.put("SCNO", row.get("SCNO"));
	            map.put("V_R", row.get("V_R"));
	            map.put("V_Y", row.get("V_Y"));
	            map.put("V_B", row.get("V_B"));
	            map.put("I_R", row.get("I_R"));
	            map.put("I_Y", row.get("I_Y"));
	            map.put("I_B", row.get("I_B"));

	            list.add(map);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (entityManager != null) {
	            entityManager.close();
	        }
	    }
	    return list;
	}

	@Override
	public List<Map<String, Object>> getCurrentMissingCTSlots(Map<String, String> reqMap) {
	    List<Map<String, Object>> list = new ArrayList<>();
	    EntityManager entityManager = null;

	    String scNo = reqMap.getOrDefault("scNo", "");
	    String month = reqMap.getOrDefault("month", "");

	    try {
	    	String qry = "SELECT " +
	    	        "TO_CHAR(TS,'DD-MM-YYYY HH24:MI:SS') AS TS, " +
	    	        "CAST(SCNO AS VARCHAR2(50)) AS SCNO, " + 
	    	        "CAST(V_R AS NUMBER) AS V_R, " +
	    	        "CAST(V_Y AS NUMBER) AS V_Y, " +
	    	        "CAST(V_B AS NUMBER) AS V_B, " +
	    	        "CAST(I_R AS NUMBER) AS I_R, " +
	    	        "CAST(I_Y AS NUMBER) AS I_Y, " +
	    	        "CAST(I_B AS NUMBER) AS I_B " +
	    	        "FROM SMARTMETERS.CURRENT_MISSING_LT@DATA_ANALYTIC " +
	    	        "WHERE SCNO = :scNo " +
	    	        "AND TO_CHAR(TS,'MON-YYYY') = :month " +
	    	        "ORDER BY TS";


	        entityManager = omsEntityManagerFactory.createEntityManager();

	        Query query = entityManager.createNativeQuery(qry, Tuple.class);
	        query.setParameter("month", month);
	        query.setParameter("scNo", scNo);

	        List<Tuple> rows = query.getResultList();
	        for (Tuple row : rows) {
	            Map<String, Object> map = new HashMap<>();

	            map.put("TS", row.get("TS"));
	            map.put("SCNO", row.get("SCNO"));
	            map.put("V_R", row.get("V_R"));
	            map.put("V_Y", row.get("V_Y"));
	            map.put("V_B", row.get("V_B"));
	            map.put("I_R", row.get("I_R"));
	            map.put("I_Y", row.get("I_Y"));
	            map.put("I_B", row.get("I_B"));

	            list.add(map);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (entityManager != null) {
	            entityManager.close();
	        }
	    }
	    return list;
	}

	@SuppressWarnings({ "deprecation", "unchecked" })
	@Override
	public List<Map<String, Object>> getSmartMeterDcRcSubReport(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterDcRcData");
		EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		String complaintType = "";
		
		
    	try {
    		

          if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_DISCONNECT")) { 
				/* cond1=" AND DC_REQUEST_DT IS NOT NULL AND DISCONNECTION_DT IS  NULL "; */
               //cond1=" AND DC_REQUEST_DT IS NOT NULL  and  DISCONNECTION_DT is null and RECONNECTION_DT is not null  ";
        	  cond1=" AND DC_REQUEST_DT IS NOT NULL  AND  DISCONNECTION_DT IS NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2=" AND CIRCLE_NAME=:circleVal ";
  			  selectedCondition = "first";
  			
  		  }else if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_RECONNECT") ) { 
  			
  			  cond1=" AND RC_REQUEST_DT IS NOT NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2=" AND CIRCLE_NAME=:circleVal ";
  			  selectedCondition = "first";
  			
  		  }
          
          
          if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_DISCONNECT")) { 
				/* cond1=" AND DC_REQUEST_DT IS NOT NULL AND DISCONNECTION_DT IS  NULL "; */
        	  //cond1=" AND DC_REQUEST_DT IS NOT NULL  and  DISCONNECTION_DT is null and RECONNECTION_DT is not null  "; 
        	  cond1=" AND DC_REQUEST_DT IS NOT NULL  AND  DISCONNECTION_DT IS NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2=" AND DIVISION_NAME=:divisionVal ";
  			  selectedCondition = "second";
  			
  		  }else if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_RECONNECT") ) { 
  			
  			  cond1=" AND RC_REQUEST_DT IS NOT NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2=" AND DIVISION_NAME=:divisionVal ";
  			  selectedCondition = "second";
  			
  		  }
          

          if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_DISCONNECT")) { 
				/* cond1=" AND DC_REQUEST_DT IS NOT NULL AND DISCONNECTION_DT IS  NULL "; */
        	  //cond1=" AND DC_REQUEST_DT IS NOT NULL  and  DISCONNECTION_DT is null and RECONNECTION_DT is not null  ";
        	  cond1=" AND DC_REQUEST_DT IS NOT NULL  AND  DISCONNECTION_DT IS NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2="  AND SUBDIV_NAME=:subDivisionVal ";
  			  selectedCondition = "third";
  			
  		  }else if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_RECONNECT") ) { 
  			
  			  cond1=" AND RC_REQUEST_DT IS NOT NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2=" AND SUBDIV_NAME=:subDivisionVal  ";
  			  selectedCondition = "third";
  			
  		  }
          
          
          if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_DISCONNECT")) { 
				/* cond1=" AND DC_REQUEST_DT IS NOT NULL AND DISCONNECTION_DT IS  NULL "; */
        	   //cond1=" AND DC_REQUEST_DT IS NOT NULL  and  DISCONNECTION_DT is null and RECONNECTION_DT is not null  ";
        	  cond1=" AND DC_REQUEST_DT IS NOT NULL  AND  DISCONNECTION_DT IS NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2="  AND SECTION_NAME=:sectionVal ";
  			  selectedCondition = "fourth";
  			
  		  }else if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_RECONNECT") ) { 
  			
  			  cond1=" AND RC_REQUEST_DT IS NOT NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2=" AND SECTION_NAME=:sectionVal ";
  			  selectedCondition = "fourth";
  			
  		  }
          
          
          if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_DISCONNECT")) { 
        	  
				/* cond1=" AND DC_REQUEST_DT IS NOT NULL AND DISCONNECTION_DT IS  NULL "; */
        	  //cond1=" AND DC_REQUEST_DT IS NOT NULL  and  DISCONNECTION_DT is null and RECONNECTION_DT is not null  ";
        	  cond1=" AND DC_REQUEST_DT IS NOT NULL  AND  DISCONNECTION_DT IS NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2="  AND ERO_NAME=:eroVal ";
  			  selectedCondition = "fifth";
  			
  		  }else if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("BAL_TO_RECONNECT") ) { 
  			
  			  cond1=" AND RC_REQUEST_DT IS NOT NULL AND RECONNECTION_DT IS  NULL ";
        	  cond2=" AND ERO_NAME=:eroVal ";
  			  selectedCondition = "fifth";
  			
  		  }
          
          
	
    		String qry = " SELECT CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,ERO_NAME,B.UKSCNO,B.SCNO,B.NAME CONSUMER,MTR_SNO,ACTION,TO_CHAR(CREATE_DT,'dd-mm-yyyy') as CREATE_DT, TO_CHAR(DC_REQUEST_DT,'dd-mm-yyyy') as DC_REQUEST_DT "
    				+ " FROM SMART_DC_RC_DETAILS A, CMTCONSUMER_M B, OFFICE_MASTER C  WHERE C.SECTION_ID = B.OFFICE_ID AND "
    				+ " A.UKSCNO = B.UKSCNO AND TO_CHAR(CREATE_DT,'mm-yyyy') >= '06-2025' AND A.RECORD_STATUS ='ACTIVE' "
    				//+ " AND DC_REQUEST_DT IS NOT NULL AND DISCONNECTION_DT IS  NULL "
    				+ cond1
    				//+ " AND  DIVISION_NAME='NIDADAVOLE';";
    				+ cond2;
    		
    		System.out.println("@sql qry:"+qry);
    		
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    	
    		
    		circleVal = reqMap.get("circleName").toString();
    		divisionVal = reqMap.get("divisionName").toString();
    		subDivisionVal=reqMap.get("subDivisionName").toString();
    	    sectionVal=reqMap.get("sectionName").toString();
    	    eroVal=reqMap.get("eroName").toString();
    	    
    	    System.out.println("@eroVal qry val:"+eroVal);
    	    System.out.println("@circleVal VAL:"+circleVal);
    		
    		if("first".equals(selectedCondition)) {
    			
    			list=query.setParameter("circleVal", circleVal)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}
    		
    		
    		if("second".equals(selectedCondition)) {
    			
    			list=query.setParameter("divisionVal", divisionVal)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}
    		
    		if("third".equals(selectedCondition)) {
    			
    			list=query.setParameter("subDivisionVal", subDivisionVal) 
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}
    		
    		
    		if("fourth".equals(selectedCondition)) {
    			
    			list=query.setParameter("sectionVal", sectionVal) 
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}		
    		
    		if("fifth".equals(selectedCondition)) {
    			
    			list=query.setParameter("eroVal", eroVal) 
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}	
    					
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterDcRcData: value ::"+reqMap.get("section_id")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@SuppressWarnings({ "deprecation", "unchecked" })
	@Override
	public List<Map<String, Object>> getSmartMeterRcData(Map<String, String> reqMap) {
		
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterDcRcData");
		EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String condRc="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		String reportTypeValue1="";
		String reportTypeValue2="";
		String value ="";
		
		
    	try {
    		
    		
    		if("RC".equalsIgnoreCase(reqMap.get("reportType").toString())) {
    			
    			reportTypeValue1="RC_REQUEST_DT";
    			reportTypeValue2="RECONNECTION_DT";
    			condRc=" and disconnection_dt is not null ";
    			
    			value=" AND RC_REQUEST_DT IS NOT NULL "
    					+ " AND RECONNECTION_DT IS NULL "
    					+ " AND TO_CHAR(CREATE_DT,'mm-yyyy') >= '06-2025' ";
    			
    			
    			
    		}else if("DC".equalsIgnoreCase(reqMap.get("reportType").toString())) {
    			
    			reportTypeValue1="DC_REQUEST_DT";
    			reportTypeValue2="DISCONNECTION_DT";
    			
    			value =" AND DC_REQUEST_DT IS NOT NULL "
    					+ " AND DISCONNECTION_DT IS NULL "
    					+ " AND RECONNECTION_DT IS NULL "
    					+ " AND TO_CHAR(CREATE_DT,'mm-yyyy') >= '06-2025' ";
    		}
    		
    		
            if(reqMap.get("circle").equals("ALL") && reqMap.get("activeRadio").equals("circle")) { 
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2="";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			selectedCondition = "first";
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("activeRadio").equals("division")) { // circle - division
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";

    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("activeRadio").equals("subDivision")) { // circle - division - subdivision
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("activeRadio").equals("section")) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			
    		}
    		else if( reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL") && reqMap.get("activeRadio").equals("ero")) { //ero
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    		}
            
            
            
            
           if(reqMap.get("activeRadio").equals("division") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle:123 && division:ALL - division
    			
        	    cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("section") && reqMap.get("section").equals("ALL")  && reqMap.get("subdivision").equals("ALL") && reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")   ) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}
    		else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL")) { //ero
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";

    		} 


            
           
    		if(reqMap.get("activeRadio").equals("circle") && !reqMap.get("circle").equals("ALL")) { // circle with id
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3="GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("division") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division
    			
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "third";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision")  && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "fourth";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision - section

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal AND SECTION_ID=:sectionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			sectionVal=reqMap.get("section");
    			selectedCondition = "fifth";
    			
    		}
    		else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && !reqMap.get("ero").equals("ALL")) { //ero

    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND ERO_ID=:eroVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			selectedCondition = "ero";
    			
    		} 
    		
    		
    		
    		
    		if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && !reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "circleDivisionNotAllSubDivisonAll";
    			
    		}else if(reqMap.get("activeRadio").equals("section") && reqMap.get("section").equals("ALL")  && reqMap.get("subdivision").equals("ALL") && reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")   ) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		} else if(reqMap.get("activeRadio").equals("section") && reqMap.get("section").equals("ALL")  && reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")   ) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "circleDivisionNotAllSubDivisonAll";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && reqMap.get("section").equals("ALL")  && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")  ) { // circle - division - subdivision - section
    			cond1="SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME,";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "circleDivisionSubDivisonNotAllSectionAll";
    			
    		}
	
    		
    		String qry=""+cond1
    				//+ "SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    				//+ " CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, "
    				+ " COUNT(UKSCNO)TOT, "
    				+ " COUNT(CASE WHEN DAYS='0' THEN UKSCNO END) TO_DAY, "
    				+ " COUNT(CASE WHEN DAYS BETWEEN '1' AND '2' THEN UKSCNO END) DAYS_1_2, "
    				+ " COUNT(CASE WHEN DAYS BETWEEN '3' AND '5' THEN UKSCNO END) DAYS_3_5, "
    				+ " COUNT(CASE WHEN DAYS BETWEEN '6' AND '10' THEN UKSCNO END) DAYS_6_10, "
    				+ " COUNT(CASE WHEN DAYS>10 THEN UKSCNO END) ABOVE_10DAYS "
    				+ " FROM ( "
    				+ " SELECT CIRCLE_NAME,CIRCLE_ID,C.DIVISION_NAME,DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,ERO_NAME,ERO_ID,SECTION_NAME,SECTION_ID,SEC_CODE ,A.UKSCNO,"+reportTypeValue1+","
    				+ " CASE WHEN TRUNC("+reportTypeValue1+")=TRUNC(SYSDATE) THEN 0 ELSE TRUNC(SYSDATE)-TRUNC("+reportTypeValue1+") END DAYS "
    				+ " FROM SMART_DC_RC_DETAILS B,CMTCONSUMER_M A,OFFICE_MASTER C "
    				+ " WHERE B.RECORD_STATUS='ACTIVE' AND B.UKSCNO=A.UKSCNO AND OFFICE_ID=SECTION_ID "
    				//+ " AND "+reportTypeValue1+" IS NOT NULL AND "+reportTypeValue2+" IS NULL "+ condRc
    				+ value
    				+ " ) "
    				+ cond2
    				//+ " GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4,5 ";
    				+ cond3;
    		
    		System.out.println("@# getSmartMeterRcData > qry > "+qry);
    		
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
			if(reqMap.get("circle").equals("ALL")) {
				list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("second".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("third".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fourth".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fifth".equals(selectedCondition)){
				
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal)
						.setParameter("sectionVal", sectionVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			}else if("ero".equals(selectedCondition)){
				
    			circleVal=reqMap.get("circle");
    			eroVal=reqMap.get("ero");
				list=query.setParameter("circleVal", circleVal).setParameter("eroVal", eroVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}
			
             if("circleDivisionNotAllSubDivisonAll".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			 }else if("circleDivisionSubDivisonNotAllSectionAll".equals(selectedCondition)){
					list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();	
		     }
    		
    		 list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterRcData: value :: :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getSmartMeterReconnectionDaysSubData(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterDcRcData");
		EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		String reportTypeValue1="";
		String reportTypeValue2="";
		String value="";
		String dcDateforRcOptional=" ";
		
    	try {
    		          
    		if("RC".equalsIgnoreCase(reqMap.get("reportType").toString())) {
    			
    			reportTypeValue1="RC_REQUEST_DT";
    			reportTypeValue2="RECONNECTION_DT";
    			value= " AND RC_REQUEST_DT IS NOT NULL AND RECONNECTION_DT IS NULL AND TO_CHAR(CREATE_DT,'mm-yyyy') >= '06-2025' ";
    			dcDateforRcOptional=" TO_CHAR(DC_REQUEST_DT,'dd-mm-yyyy') AS DC_REQUEST_DT, ";
    			
    		}else if("DC".equalsIgnoreCase(reqMap.get("reportType").toString())) {
    			
    			reportTypeValue1="DC_REQUEST_DT";
    			reportTypeValue2="DISCONNECTION_DT";
    			value=" AND DC_REQUEST_DT IS NOT NULL AND DISCONNECTION_DT IS NULL AND RECONNECTION_DT IS NULL  AND TO_CHAR(CREATE_DT,'mm-yyyy') >= '06-2025' ";
    		}
    		
    		
           /* **************** CIRCLE  */
    		
            if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("TOT")) { 
    			
          	  cond1=" AND CIRCLE_NAME=:circleVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  //cond2= " WHERE  DAYS>10 ";
    			
    		  }else if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("TO_DAY")) { 
    			
          	  cond1=" AND CIRCLE_NAME=:circleVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS='0' ";
    			
    		  }
            
            if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("DAYS_1_2")) { 
      			
          	  cond1=" AND CIRCLE_NAME=:circleVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '1' AND '2'";
    			
    		  }else if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("DAYS_3_5")) { 
    			
          	  cond1=" AND CIRCLE_NAME=:circleVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '3' AND '5' ";
    			
    		  }
            
            if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("DAYS_6_10")) { 
      			
          	  cond1=" AND CIRCLE_NAME=:circleVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '6' AND '10' ";
    			
    		  }else if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("ABOVE_10DAYS")) { 
    			
          	  cond1=" AND CIRCLE_NAME=:circleVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS > 10 ";
    			
    		  }

    		
      	  /* **************** DIVISION  */
    		
            if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("TOT")) { 
    			
          	  cond1=" AND DIVISION_NAME=:divisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  //cond2= " WHERE  DAYS>10 ";
    			
    		  }else if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("TO_DAY")) { 
    			
          	  cond1=" AND DIVISION_NAME=:divisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS='0' ";
    			
    		  }
            
            if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("DAYS_1_2")) { 
      			
          	  cond1=" AND DIVISION_NAME=:divisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '1' AND '2'";
    			
    		  }else if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("DAYS_3_5")) { 
    			
          	  cond1=" AND DIVISION_NAME=:divisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '3' AND '5' ";
    			
    		  }
            
            if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("DAYS_6_10")) { 
      			
          	  cond1=" AND DIVISION_NAME=:divisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '6' AND '10' ";
    			
    		  }else if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("ABOVE_10DAYS")) { 
    			
          	  cond1=" AND DIVISION_NAME=:divisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS > 10 ";
    			
    		  }
            
            
            
      	  /* **************** SUB DIVISION  */
    		
            if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("TOT")) { 
    			
          	  cond1=" AND SUBDIV_NAME=:subDivisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  //cond2= " WHERE  DAYS>10 ";
    			
    		  }else if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("TO_DAY")) { 
    			
          	  cond1=" AND SUBDIV_NAME=:subDivisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS='0' ";
    			
    		  }
            
            if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("DAYS_1_2")) { 
      			
          	  cond1=" AND SUBDIV_NAME=:subDivisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '1' AND '2'";
    			
    		  }else if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("DAYS_3_5")) { 
    			
          	  cond1=" AND SUBDIV_NAME=:subDivisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '3' AND '5' ";
    			
    		  }
            
            if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("DAYS_6_10")) { 
      			
          	  cond1=" AND SUBDIV_NAME=:subDivisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS BETWEEN '6' AND '10' ";
    			
    		  }else if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("ABOVE_10DAYS")) { 
    			
          	  cond1=" AND SUBDIV_NAME=:subDivisionVal ";
          	  		//+ "AND SECTION_NAME=:sectionVal ";
          	  cond2= " WHERE  DAYS > 10 ";
    			
    		  }
            
            
    	  /* **************** SECTION  */
    		
          if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("TOT")) { 
  			
        	  cond1=" AND SECTION_NAME=:sectionVal ";
        	  //cond2= " WHERE  DAYS>10 ";
  			
  		  }else if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("TO_DAY")) { 
  			
        	  cond1=" AND SECTION_NAME=:sectionVal ";
        	  cond2= " WHERE  DAYS='0' ";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("DAYS_1_2")) { 
    			
        	  cond1=" AND SECTION_NAME=:sectionVal ";
        	  cond2= " WHERE  DAYS BETWEEN '1' AND '2'";
  			
  		  }else if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("DAYS_3_5")) { 
  			
        	  cond1=" AND SECTION_NAME=:sectionVal ";
        	  cond2= " WHERE  DAYS BETWEEN '3' AND '5' ";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("DAYS_6_10")) { 
    			
        	  cond1=" AND SECTION_NAME=:sectionVal ";
        	  cond2= " WHERE  DAYS BETWEEN '6' AND '10' ";
  			
  		  }else if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("ABOVE_10DAYS")) { 
  			
        	  cond1=" AND SECTION_NAME=:sectionVal ";
        	  cond2= " WHERE  DAYS > 10 ";
  			
  		  }
          
    	  /* **************** ERO  */
  		
          if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("TOT")) { 
  			
        	  cond1=" AND ERO_NAME=:eroVal ";
        	  //cond2= " WHERE  DAYS>10 ";
  			
  		  }else if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("TO_DAY")) { 
  			
        	  cond1=" AND ERO_NAME=:eroVal ";
        	  cond2= " WHERE  DAYS='0' ";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("DAYS_1_2")) { 
    			
        	  cond1=" AND ERO_NAME=:eroVal ";
        	  cond2= " WHERE  DAYS BETWEEN '1' AND '2'";
  			
  		  }else if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("DAYS_3_5")) { 
  			
        	  cond1=" AND ERO_NAME=:eroVal ";
        	  cond2= " WHERE  DAYS BETWEEN '3' AND '5' ";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("DAYS_6_10")) { 
    			
        	  cond1=" AND ERO_NAME=:eroVal ";
        	  cond2= " WHERE  DAYS BETWEEN '6' AND '10' ";
  			
  		  }else if( reqMap.get("activeRadio").equals("ero") &&  reqMap.get("category").equalsIgnoreCase("ABOVE_10DAYS")) { 
  			
        	  cond1=" AND ERO_NAME=:eroVal ";
        	  cond2= " WHERE  DAYS > 10 ";
  			
  		  }
          
    		
    		String qry = " SELECT * FROM ( "
    				+ "    SELECT CIRCLE_NAME,C.DIVISION_NAME,SUBDIV_NAME,ERO_NAME,SECTION_NAME, SCNO,A.UKSCNO,A.NAME CONSUMER,BILLING_STATUS,TO_CHAR("+reportTypeValue1+",'dd-mm-yyyy') AS "+reportTypeValue1+", "
    				+ dcDateforRcOptional
    				+ "    CASE WHEN TRUNC("+reportTypeValue1+")=TRUNC(SYSDATE) THEN 0 ELSE TRUNC(SYSDATE)-TRUNC("+reportTypeValue1+") END DAYS "
    				+ "    FROM SMART_DC_RC_DETAILS B,CMTCONSUMER_M A,OFFICE_MASTER C "
    				+ "    WHERE B.RECORD_STATUS='ACTIVE' AND B.UKSCNO=A.UKSCNO AND OFFICE_ID=SECTION_ID "
    				//+ "    AND "+reportTypeValue1+" IS NOT NULL AND "+reportTypeValue2+" IS NULL "
    				//+ "    AND SECTION_NAME='S.RAYAVARAM'"
    				+ value
    				+ cond1
    				+ " ) "
    				//+ "    WHERE  DAYS>10 "
    				+ cond2 ;
    		
    		System.out.println("@sql qry:"+qry);
    		
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
    		circleVal=reqMap.get("circleName").toString();
    		divisionVal=reqMap.get("divisionName").toString();
    		subDivisionVal=reqMap.get("subDivisionName").toString();
    	    sectionVal=reqMap.get("sectionName").toString();
    	    eroVal=reqMap.get("eroName").toString();
    	    
    		
    	    if(reqMap.get("activeRadio").equals("circle")) {
    	    	
    	    	list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    	    	
    	    }else if(reqMap.get("activeRadio").equals("division")) {
    	    	
    	    	list=query.setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    	    	
    	    }if(reqMap.get("activeRadio").equals("subDivision")) {
    	    	
    	    	list=query.setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    	    	
    	    }else if(reqMap.get("activeRadio").equals("section")) {
    	    	
    	    	list=query.setParameter("sectionVal", sectionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    	    	
    	    }else if(reqMap.get("activeRadio").equals("ero")) {
    	    	
    	    	list=query.setParameter("eroVal", eroVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    	    }
    		
			
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterDcRcData: value ::"+reqMap.get("section_id")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getSmartMeterComplaintsData(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterDcRcData");
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		
    	try {
    		
    		
    		String fromDate = reqMap.get("fromDate").toString();
    		String toDate = reqMap.get("toDate").toString();
    		
            if(reqMap.get("circle").equals("ALL") && reqMap.get("activeRadio").equals("circle")) { 
    			cond1=" SELECT NVL(B.CIRCLE_NAME,'ZTOTAL') AS CIRCLE_NAME, NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			cond2="";
    			cond3=" GROUP BY ROLLUP(B.CIRCLE_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2 "; 
    					
    			selectedCondition = "first";
    			
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("activeRadio").equals("division")) { // circle - division
    			cond1=" SELECT  NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3 ";

    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("activeRadio").equals("subDivision")) { // circle - division - subdivision
    			
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			cond3="GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4 ";
    			
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("activeRadio").equals("section")) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4,5 ";
    			
    		}else if( reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL") && reqMap.get("activeRadio").equals("ero")) { //ero
    			
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT,";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3  ";
    		}
            
            
            
            
           if(reqMap.get("activeRadio").equals("division") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle:123 && division:ALL - division
    			
        	   cond1=" SELECT  NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME, "
   					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
        	   
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3 ";
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			
    			cond3="GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4 ";
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("circle").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle - division - subdivision - section

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4,5 ";
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL")) { //ero
    			
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT,";
    			
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3  ";
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";

    		} 


            
           
    		if(reqMap.get("activeRadio").equals("circle") && !reqMap.get("circle").equals("ALL")) { // circle with id

    			cond1=" SELECT NVL(B.CIRCLE_NAME,'ZTOTAL') AS CIRCLE_NAME, NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			cond2=" AND CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(B.CIRCLE_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2 "; 
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("division") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division
    			
    			cond1=" SELECT  NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3 ";
    			
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "third";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision")  && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision


    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal ";
    			
    			cond3="GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4 ";
    			
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "fourth";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision - section

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal AND SECTION_ID=:sectionVal ";

    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4,5 ";
    			
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			sectionVal=reqMap.get("section");
    			selectedCondition = "fifth";
    			
    		}else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && !reqMap.get("ero").equals("ALL")) { //ero

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT,";
    			
    			cond2=" AND CIRCLE_ID=:circleVal AND ERO_ID=:eroVal";
    			
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3  ";
    			
    			selectedCondition = "ero";
    			
    		} 
    		
    		
    		
    		
    		if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && !reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			
    			cond3="GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4 ";
    			
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "circleDivisionNotAllSubDivisonAll";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("circle").equals("ALL") && reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") ) { // circle - division - subdivision - section

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, "
    					+ " NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, ";
    			
    			cond2=" AND CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal";
    			
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,COMPLAINT_SUB_TYPE_DESC) ORDER BY 1,2,3,4,5 ";

    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "circleDivisionSubDivisonNotAllSectionAll";
    		}

    		
    		
    		String qry =""+cond1
    				//+ "SELECT NVL(B.CIRCLE_NAME,'ZTOTAL') AS CIRCLE_NAME, NVL(COMPLAINT_SUB_TYPE_DESC,'TOTAL') AS COMPLAINT_TYPE,COUNT(COMPLAINT_DAY_ID) AS REG_TOT, "
    				+ " COUNT(CASE WHEN RECTIFIED_ON <= DISCOM_ETR AND COMPLAINT_STATUS IN ('CLS','COM','NOTRES') THEN COMPLAINT_DAY_ID ELSE NULL END) REC_WRT, "
    				+ " COUNT(CASE WHEN RECTIFIED_ON > DISCOM_ETR AND COMPLAINT_STATUS IN ('CLS','COM','NOTRES') THEN COMPLAINT_DAY_ID ELSE NULL END) REC_BRT, "
    				+ " COUNT(CASE WHEN  COMPLAINT_STATUS IN ('CLS','COM','NOTRES') THEN COMPLAINT_DAY_ID ELSE NULL END) REC_TOT, "
    				
    				+ " CASE WHEN  (COUNT(CASE WHEN RECTIFIED_ON <= DISCOM_ETR AND COMPLAINT_STATUS IN ('CLS','COM','NOTRES') "
    				+ " THEN COMPLAINT_DAY_ID ELSE NULL END))>0 THEN  ROUND((COUNT(CASE WHEN RECTIFIED_ON <= DISCOM_ETR AND COMPLAINT_STATUS IN ('CLS','COM','NOTRES') "
    				+ " THEN COMPLAINT_DAY_ID ELSE NULL END))/COUNT(CASE WHEN  COMPLAINT_STATUS IN ('CLS','COM','NOTRES') THEN COMPLAINT_DAY_ID ELSE NULL END)*100,2) "
    				+ " ELSE 0 END  AS PERC_WRT, "
    				
    				+ " COUNT(CASE WHEN COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') THEN COMPLAINT_DAY_ID ELSE NULL END) PEN_WRT, "
    				+ " COUNT(CASE WHEN COMPLAINT_STATUS IN ('BRT') THEN COMPLAINT_DAY_ID ELSE NULL END) PEN_BRT, "
    				+ " COUNT(CASE WHEN COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') THEN COMPLAINT_DAY_ID ELSE NULL END) PEN_TOT "
    				+ " FROM CSC_NSC.CM_COMPLAINT A,OFFICE_MASTER B ,CSC_NSC.cm_complaint_type C  WHERE COMPLAINT_TYPE='15' "
    				+ " AND A.SEC_NAME=B.SECTION_NAME  AND COMPLAINT_SUB_TYPE =  COMPLAINT_SUB_TYPE_CD AND C.AREA_TYPE= 'URBAN' "
    				//+ " AND TRUNC(COMPLAINT_REG_DT) BETWEEN :fromDate  AND  :toDate "
    				+ " AND (COMPLAINT_REG_DT) BETWEEN TO_DATE(:fromDate,'DD/MM/YYYY') AND  TO_DATE(:toDate ,'DD/MM/YYYY') "
    				//+ " GROUP BY ROLLUP(B.CIRCLE_NAME,COMPLAINT_SUB_TYPE_DESC) "
    				+ cond2
    				+ cond3;
    		
    		System.out.println("@sql qry:"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
			if(reqMap.get("circle").equals("ALL")) {
				list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("second".equals(selectedCondition)){
				list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("third".equals(selectedCondition)){
				list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fourth".equals(selectedCondition)){
				list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fifth".equals(selectedCondition)){
				
				list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal)
						.setParameter("sectionVal", sectionVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			}else if("ero".equals(selectedCondition)){
				
    			circleVal=reqMap.get("circle");
    			eroVal=reqMap.get("ero");
				list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).setParameter("eroVal", eroVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}
			
             if("circleDivisionNotAllSubDivisonAll".equals(selectedCondition)){
				list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			 }else if("circleDivisionSubDivisonNotAllSectionAll".equals(selectedCondition)){
					list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();	
		     }
			
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterDcRcData: value ::"+reqMap.get("section_id")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getSmartMeterComplaintsSubData(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterDcRcData");
		EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		String complaintType = "";
		
		
    	try {
    		

    		
    	  /*
    		 **************** CIRCLE
    	  */
          if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal ";
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "first";
  			
  		  }else if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";  
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "first-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal ";
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "first";
  			
  		  }else if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "first-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal ";
        	  cond3= " AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "first";
  			
  		  }else if( reqMap.get("activeRadio").equals("circle") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";  
  			  cond3=" AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "first-first";
  			
  		  }
          
          
    	  /*
    		 **************** DIVISION
    	  */
          if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal ";
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "second";
  			
  		  }else if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";  
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "second-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal "; 
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "second";
  			
  		  }else if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal "; 
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType "; 
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "second-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal "; 
        	  cond3= " AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "second";
  			
  		  }else if( reqMap.get("activeRadio").equals("division") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";  
  			  cond3= " AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "second-first";
  			
  		  }
    		
    	 
    	  /*
    		 **************** SUB-DIVISION
    	  */
          if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal ";
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "third";
  			
  		  }else if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";  
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "third-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal ";  
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "third";
  			
  		  }else if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType "; 
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "third-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal "; 		
        	  cond3= " AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "third";
  			
  		  }else if( reqMap.get("activeRadio").equals("subDivision") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal "; 
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";  
  			  cond3= " AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "third-first";
  			
  		  }
          
          
    	  /*
    		 **************** SECTION
    	  */
          if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal AND SECTION_NAME=:sectionVal ";
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "fourth";
  			
  		  }else if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("PEN_TOT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal AND SECTION_NAME=:sectionVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";  
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT') ";
  			  selectedCondition = "fourth-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal AND SECTION_NAME=:sectionVal "; 
        	  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "fourth";
  			
  		  }else if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("PEN_WRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal AND SECTION_NAME=:sectionVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";   
  			  cond3= " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2') ";
  			  selectedCondition = "fourth-first";
  			
  		  }
          
          if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT")  && reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal AND SECTION_NAME=:sectionVal ";
        	  cond3= " AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "fourth";
  			
  		  }else if( reqMap.get("activeRadio").equals("section") &&  reqMap.get("category").equalsIgnoreCase("PEN_BRT") && !reqMap.get("complaintType").equalsIgnoreCase("TOTAL")) { 
  			
  			  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUBDIV_NAME=:subDivisionVal AND SECTION_NAME=:sectionVal ";
  			  cond2=" AND COMPLAINT_SUB_TYPE_DESC =:complaintType ";   
  			  cond3= " AND COMPLAINT_STATUS IN ('BRT') ";
  			  selectedCondition = "fourth-first";
  			
  		  }
          
          
    		String qry = " SELECT COMPLAINT_DAY_ID, to_char(COMPLAINT_REG_DT,'dd-mm-yyyy') as COMPLAINT_REG_DT,CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,C.AREA_TYPE,SCNO,UKSCNO,COMPLAINANT_NAME, "
    				+ " COMPLAINT_STATUS,COMPLAINT_SUB_TYPE_DESC,REMARKS, "
    				+ " DECODE (COMPLAINT_STATUS ,'PWA','Pending for AE Approval','PWD','Pending with AESL','ESC1','Under Esclation','ESC2','Under Esclation','BRT','Beyond Resolve Time') COMPLAINT_STATUS_SCDESC "
    				+ " FROM CSC_NSC.CM_COMPLAINT A,OFFICE_MASTER B ,CSC_NSC.CM_COMPLAINT_TYPE C  WHERE COMPLAINT_TYPE='15' "
    				+ " AND A.SEC_NAME=B.SECTION_NAME  AND COMPLAINT_SUB_TYPE =  COMPLAINT_SUB_TYPE_CD AND C.AREA_TYPE= 'URBAN' "
    				//+ "--AND TRUNC(COMPLAINT_REG_DT)=TRUNC(SYSDATE) "
    				//+ " AND TRUNC(COMPLAINT_REG_DT) BETWEEN :fromDate AND :toDate"
    				+ " AND (COMPLAINT_REG_DT) BETWEEN TO_DATE(:fromDate,'DD/MM/YYYY') AND  TO_DATE(:toDate ,'DD/MM/YYYY') "
    				//+ " AND CIRCLE_NAME='VIZIANAGARAM' "
    				+ cond1 + " " +cond2
    				//+ "--AND COMPLAINT_SUB_TYPE_DESC = 'Smart Reconnection Command Triggered Not Reconnected' "
    				//+ " AND COMPLAINT_STATUS IN ('PWA','PWD','ESC1','ESC2','BRT')";
    				+" "+ cond3;
    		
    		System.out.println("@sql qry:"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
    		String fromDate = reqMap.get("fromDate").toString();
    		String toDate = reqMap.get("toDate").toString();
    		
    		circleVal = reqMap.get("circleName").toString();
    		divisionVal = reqMap.get("divisionName").toString();
    		subDivisionVal=reqMap.get("subDivisionName").toString();
    	    sectionVal=reqMap.get("sectionName").toString();
    		
    		complaintType = reqMap.get("complaintType").toString();

    		    		
    		
    		if("first".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("first-first".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal).setParameter("complaintType", complaintType)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}
    		
    		
    		if("second".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal)
    					 .setParameter("divisionVal", divisionVal)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("second-first".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal)
    					.setParameter("divisionVal", divisionVal).setParameter("complaintType", complaintType)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}
    		
    		
    		if("third".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal)
    					 .setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal) 
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("third-first".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal)
    					.setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal) 
    					.setParameter("complaintType", complaintType)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}
    		
    		
    		if("fourth".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal)
    					 .setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).setParameter("sectionVal", sectionVal) 
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("fourth-first".equals(selectedCondition)) {
    			
    			list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).setParameter("circleVal", circleVal)
    					.setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).setParameter("sectionVal", sectionVal)  
    					.setParameter("complaintType", complaintType)
    					.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}
    		
    		//list=query.setParameter("fromDate", fromDate).setParameter("toDate", toDate).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterDcRcData: value ::"+reqMap.get("section_id")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getFdrDtrNewChargeReportData(Map<String, String> reqMap) {
		
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMeterDcRcData");
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		
    	try {
    		
    		
            if(reqMap.get("circle").equals("ALL") && reqMap.get("activeRadio").equals("circle")) { 
    			cond1=" SELECT NVL(CIRCLE_NAME,'ZTOTAL') AS CIRCLE_NAME, ";
    			cond2="";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME) ORDER BY 1 ";
    			selectedCondition = "first";
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("activeRadio").equals("division")) { // circle - division
    			cond1=" SELECT  NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME, ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";

    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("activeRadio").equals("subDivision")) { // circle - division - subdivision
    			
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			
    		}else if(reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL") && reqMap.get("section").equals("ALL") && reqMap.get("activeRadio").equals("section")) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			
    		}
    		else if( reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL") && reqMap.get("activeRadio").equals("ero")) { //ero
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME, ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    		}
            
            
            
            
           if(reqMap.get("activeRadio").equals("division") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") ) { // circle:123 && division:ALL - division
    			
        	   cond1=" SELECT  NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("section") && reqMap.get("section").equals("ALL")  && reqMap.get("subdivision").equals("ALL") && reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")   ) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}
    		else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && reqMap.get("ero").equals("ALL")) { //ero
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";

    		} 


            
           
    		if(reqMap.get("activeRadio").equals("circle") && !reqMap.get("circle").equals("ALL")) { // circle with id
    			cond1=" SELECT NVL(CIRCLE_NAME,'ZTOTAL') AS CIRCLE_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME) ORDER BY 1 ";
    			
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		}else if(reqMap.get("activeRadio").equals("division") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division
    			
    			cond1=" SELECT  NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME) ORDER BY 1,2 ";
    			
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "third";
    			
    		}else if(reqMap.get("activeRadio").equals("subDivision")  && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "fourth";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && !reqMap.get("section").equals("ALL") && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")) { // circle - division - subdivision - section

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, ";
    			
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal AND SECTION_ID=:sectionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			sectionVal=reqMap.get("section");
    			selectedCondition = "fifth";
    			
    		}
    		else if( reqMap.get("activeRadio").equals("ero") && !reqMap.get("circle").equals("ALL") && !reqMap.get("ero").equals("ALL")) { //ero

    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(ERO_NAME,'zCIRCLE_TOT') END ERO_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND ERO_ID=:eroVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,ERO_NAME) ORDER BY 1,2 ";
    			
    			selectedCondition = "ero";
    			
    		} 
    		
    		
    		
    		
    		if(reqMap.get("activeRadio").equals("subDivision") && !reqMap.get("circle").equals("ALL") && !reqMap.get("division").equals("ALL") && reqMap.get("subdivision").equals("ALL")  ) { // circle - division - subdivision
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME) ORDER BY 1,2,3 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "circleDivisionNotAllSubDivisonAll";
    			
    		}else if(reqMap.get("activeRadio").equals("section") && reqMap.get("section").equals("ALL")  && reqMap.get("subdivision").equals("ALL") && reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")   ) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			selectedCondition = "second";
    			
    		} else if(reqMap.get("activeRadio").equals("section") && reqMap.get("section").equals("ALL")  && reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")   ) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal ";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			selectedCondition = "circleDivisionNotAllSubDivisonAll";
    			
    		}else if(reqMap.get("activeRadio").equals("section")  && reqMap.get("section").equals("ALL")  && !reqMap.get("subdivision").equals("ALL") && !reqMap.get("division").equals("ALL") && !reqMap.get("circle").equals("ALL")  ) { // circle - division - subdivision - section
    			cond1=" SELECT NVL(CIRCLE_NAME,'zGRAND_TOT') CIRCLE_NAME, CASE WHEN CIRCLE_NAME IS NULL THEN '-' ELSE NVL(DIVISION_NAME,'zCIRCLE_TOT') END DIVISION_NAME,CASE WHEN NVL(DIVISION_NAME,'zCIRCLE_TOT')='zCIRCLE_TOT' THEN '-' ELSE NVL(SUBDIV_NAME,'zDIVISION_TOTAL') END SUBDIV_NAME,CASE WHEN NVL(SUBDIV_NAME,'zDIVISION_TOTAL')='zDIVISION_TOTAL' THEN '-' ELSE NVL(SECTION_NAME,'zSubdivi_total') END  SECTION_NAME, ";
    			cond2=" WHERE CIRCLE_ID=:circleVal AND DIVISION_ID=:divisionVal AND SUBDIV_ID=:subDivisionVal";
    			cond3=" GROUP BY ROLLUP(CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME) ORDER BY 1,2,3,4 ";
    			circleVal=reqMap.get("circle");
    			divisionVal=reqMap.get("division");
    			subDivisionVal=reqMap.get("subdivision");
    			selectedCondition = "circleDivisionSubDivisonNotAllSectionAll";
    			
    		}


    		
    		String qry=
    				
    				//" SELECT NVL(CIRCLE_NAME,'ZTOTAL') AS CIRCLE_NAME, "
    				//+ " COUNT(L1_STATUS) AS L1,COUNT(L2_STATUS) AS L2,COUNT(L3_STATUS) AS L3,COUNT(CHK_MEASURE_STATUS) CHECK_MEASURED  
    				" "+cond1
    				+ " COUNT(DTR_MASTER_ID) TOTAL,"
    				+ " COUNT(L1_STATUS) AS L1, COUNT(L2_STATUS) AS L2,"
    				+ " COUNT( CASE WHEN L2_STATUS is not null and L3_STATUS  is not null THEN DTR_MASTER_ID END) AS L3, "
    				+ " COUNT(CHK_MEASURE_STATUS) CHECK_MEASURED,"
    				+ " COUNT( CASE WHEN L2_STATUS is not null and L3_STATUS  is  null THEN DTR_MASTER_ID END) L3_BLC "
    				+ " FROM ( SELECT DISTINCT  CIRCLE_NAME,CIRCLE_ID,DIVISION_NAME,DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,ERO_NAME,ERO_ID,SECTION_NAME,SECTION_ID,a.dtr_id,A.DTR_MASTER_ID,FEEDER_CODE,A.NEW_MTR_INSTALLATION_DATETIME,A.NEW_MTR_MSN,A.NEW_MTR_MAKE, "
    				+ " CONTR_STATUS L1_STATUS,SUPERV_STATUS L2_STATUS ,B.APR_STATUS L3_STATUS,CHK_MEASURE_STATUS "
    				+ " FROM  FDR_DTR_NEWCHARGE_RAW  A,FDR_DTR_NEWCHARGE B,CSC_NSC.TOTAL_FEEDER_M C,OFFICE_MASTER D "
    				+ " WHERE  A.RECORD_STATUS='ACTIVE'  AND C.RECORD_STATUS='ACTIVE' "
    				+ " AND  B.RECORD_STATUS(+)='ACTIVE' "
    				+ " AND C.OFFICE_ID=D.SECTION_ID "
    				+ " AND A.DTR_MASTER_ID=B.DTR_MASTER_ID(+)  AND A.DTR_MASTER_ID IS NOT NULL "
    				+ " and c.id = a.dtr_master_id) "
    				+ cond2
    				//+ " GROUP BY ROLLUP(CIRCLE_NAME) ORDER BY 1"
    				+ cond3 ;
    		
    		System.out.println("@# getSmartMeterRcData > qry > "+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
			if(reqMap.get("circle").equals("ALL")) {
				list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("second".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("third".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fourth".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("fifth".equals(selectedCondition)){
				
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal)
						.setParameter("sectionVal", sectionVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
				
			}else if("ero".equals(selectedCondition)){
				
    			circleVal=reqMap.get("circle");
    			eroVal=reqMap.get("ero");
				list=query.setParameter("circleVal", circleVal).setParameter("eroVal", eroVal).
						unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}
			
             if("circleDivisionNotAllSubDivisonAll".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			 }else if("circleDivisionSubDivisonNotAllSectionAll".equals(selectedCondition)){
					list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();	
		     }
    		
    		 list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterRcData: value :: :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getFdrDtrNewChargeSubReport(Map<String, String> reqMap) {
        System.out.println("@ SmartMeterRepositoryImpl > getFdrDtrNewChargeSubReport");
        EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		
    	try {
    		          
          
    	  /*
    		 **************** SECTION
    	  */
    		
    	  // reqMap.get("activeRadio").equals("section") &&
    		
          if(reqMap.get("activeRadio").equals("circle") && reqMap.get("category").equalsIgnoreCase("L1")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND CONTR_STATUS IS NOT NULL ";
        	  selectedCondition="circle";
        	  
  		  }else if( reqMap.get("activeRadio").equals("circle") && reqMap.get("category").equalsIgnoreCase("L2")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal   AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="circle";
        	  
  		  }else if(reqMap.get("activeRadio").equals("circle") && reqMap.get("category").equalsIgnoreCase("L3")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal   AND B.APR_STATUS IS NOT NULL ";
        	  selectedCondition="circle";
        	  
  		  }else if(reqMap.get("activeRadio").equals("circle") &&reqMap.get("category").equalsIgnoreCase("CHECK_MEASURED")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal   AND CHK_MEASURE_STATUS IS NOT NULL ";
        	  selectedCondition="circle";
        	  
  		  }else if(reqMap.get("activeRadio").equals("circle") &&reqMap.get("category").equalsIgnoreCase("L3_BLC")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal  AND B.APR_STATUS IS  NULL AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="circle";
  		  }
          
          
          if(reqMap.get("activeRadio").equals("division") && reqMap.get("category").equalsIgnoreCase("L1")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND CONTR_STATUS IS NOT NULL ";
        	  selectedCondition="division";
        	  
  		  }else if( reqMap.get("activeRadio").equals("division") && reqMap.get("category").equalsIgnoreCase("L2")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="division";
        	  
  		  }else if(reqMap.get("activeRadio").equals("division") && reqMap.get("category").equalsIgnoreCase("L3")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND B.APR_STATUS IS NOT NULL ";
        	  selectedCondition="division";
        	  
  		  }else if(reqMap.get("activeRadio").equals("division") &&reqMap.get("category").equalsIgnoreCase("CHECK_MEASURED")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND CHK_MEASURE_STATUS IS NOT NULL ";
        	  selectedCondition="division";
        	  
  		  }else if(reqMap.get("activeRadio").equals("division") &&reqMap.get("category").equalsIgnoreCase("L3_BLC")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal  AND B.APR_STATUS IS  NULL AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="division";
  		  }
          
          
          if(reqMap.get("activeRadio").equals("subDivision") && reqMap.get("category").equalsIgnoreCase("L1")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND CONTR_STATUS IS NOT NULL ";
        	  selectedCondition="subDivision";
        	  
  		  }else if( reqMap.get("activeRadio").equals("subDivision") && reqMap.get("category").equalsIgnoreCase("L2")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="subDivision";
        	  
  		  }else if(reqMap.get("activeRadio").equals("subDivision") && reqMap.get("category").equalsIgnoreCase("L3")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal   AND B.APR_STATUS IS NOT NULL ";
        	  selectedCondition="subDivision";
        	  
  		  }else if(reqMap.get("activeRadio").equals("subDivision") &&reqMap.get("category").equalsIgnoreCase("CHECK_MEASURED")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND CHK_MEASURE_STATUS IS NOT NULL ";
        	  selectedCondition="subDivision";
        	  
  		  }else if(reqMap.get("activeRadio").equals("subDivision") &&reqMap.get("category").equalsIgnoreCase("L3_BLC")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND B.APR_STATUS IS  NULL AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="subDivision";
  		  }
          
          
          if(reqMap.get("activeRadio").equals("section") && reqMap.get("category").equalsIgnoreCase("L1")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND SECTION_NAME=:sectionVal  AND CONTR_STATUS IS NOT NULL ";
        	  selectedCondition="section";
        	  
  		  }else if( reqMap.get("activeRadio").equals("section") && reqMap.get("category").equalsIgnoreCase("L2")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND SECTION_NAME=:sectionVal  AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="section";
        	  
  		  }else if(reqMap.get("activeRadio").equals("section") && reqMap.get("category").equalsIgnoreCase("L3")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND SECTION_NAME=:sectionVal  AND B.APR_STATUS IS NOT NULL ";
        	  selectedCondition="section";
        	  
  		  }else if(reqMap.get("activeRadio").equals("section") &&reqMap.get("category").equalsIgnoreCase("CHECK_MEASURED")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND SECTION_NAME=:sectionVal AND CHK_MEASURE_STATUS IS NOT NULL ";
        	  selectedCondition="section";
        	  
  		  }else if(reqMap.get("activeRadio").equals("section") &&reqMap.get("category").equalsIgnoreCase("L3_BLC")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND DIVISION_NAME=:divisionVal AND SUBDIV_NAME=:subDivisionVal  AND SECTION_NAME=:sectionVal AND B.APR_STATUS IS  NULL AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="section";
        	  
  		  }
          
          
          if(reqMap.get("activeRadio").equals("ero") && reqMap.get("category").equalsIgnoreCase("L1")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND ERO_NAME=:eroVal  AND CONTR_STATUS IS NOT NULL ";
        	  selectedCondition="ero";
        	  
  		  }else if( reqMap.get("activeRadio").equals("ero") && reqMap.get("category").equalsIgnoreCase("L2")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND ERO_NAME=:eroVal  AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="ero";
        	  
  		  }else if(reqMap.get("activeRadio").equals("ero") && reqMap.get("category").equalsIgnoreCase("L3")) { 
    			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND ERO_NAME=:eroVal AND B.APR_STATUS IS NOT NULL ";
        	  selectedCondition="ero";
        	  
  		  }else if(reqMap.get("activeRadio").equals("ero") &&reqMap.get("category").equalsIgnoreCase("CHECK_MEASURED")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND ERO_NAME=:eroVal AND CHK_MEASURE_STATUS IS NOT NULL ";
        	  selectedCondition="ero";
        	  
  		  }else if(reqMap.get("activeRadio").equals("ero") &&reqMap.get("category").equalsIgnoreCase("L3_BLC")) { 
  			
        	  cond1=" AND CIRCLE_NAME=:circleVal AND ERO_NAME=:eroVal AND B.APR_STATUS IS  NULL AND SUPERV_STATUS IS NOT NULL ";
        	  selectedCondition="ero";
  		  }
          

    		
    		String qry = " SELECT DISTINCT  CIRCLE_NAME,DIVISION_NAME,ERO_NAME,SECTION_NAME,SUBDIV_NAME,a.dtr_id,"
    				+ " FEEDER_CODE,TO_CHAR(A.NEW_MTR_INSTALLATION_DATETIME,'dd-mm-yyyy') AS NEW_MTR_INSTALLATION_DATETIME,A.NEW_MTR_MSN,A.NEW_MTR_MAKE, "
    				+ " CONTR_STATUS L1_STATUS,SUPERV_STATUS L2_STATUS ,NVL(B.APR_STATUS,'PENDING') L3_STATUS,CHK_MEASURE_STATUS "
    				+ " FROM  FDR_DTR_NEWCHARGE_RAW  A,FDR_DTR_NEWCHARGE B,CSC_NSC.TOTAL_FEEDER_M C,OFFICE_MASTER D "
    				+ " WHERE  A.RECORD_STATUS='ACTIVE'  AND C.RECORD_STATUS='ACTIVE' "
    				+ " AND  B.RECORD_STATUS(+)='ACTIVE' "
    				+ " AND C.OFFICE_ID=D.SECTION_ID "
    				+ " AND A.DTR_MASTER_ID=B.DTR_MASTER_ID(+)  AND A.DTR_MASTER_ID IS NOT NULL "
    				+ " and c.id = a.dtr_master_id "
    				+ cond1;
    		
    		
    		System.out.println("@sql qry:"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
    		circleVal=reqMap.get("circleName").toString();
    		divisionVal=reqMap.get("divisionName").toString();
    		subDivisionVal=reqMap.get("subDivisionName").toString();
    		sectionVal=reqMap.get("sectionName").toString();
    		eroVal=reqMap.get("ero").toString();
    		
    		System.out.println("@ circleVal :"+circleVal);
    		System.out.println("@ divisionVal :"+divisionVal);
    		System.out.println("@ subDivisionVal :"+subDivisionVal);
    		System.out.println("@ sectionVal :"+sectionVal);
    		System.out.println("@ eroVal :"+eroVal);
    		
    		System.out.println("@ selectedCondition :"+selectedCondition);
    		    		
    		if("circle".equalsIgnoreCase(selectedCondition)) {
    			
    			list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("division".equalsIgnoreCase(selectedCondition)) {
    			
    			list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("subDivision".equalsIgnoreCase(selectedCondition)) {
    			
    			list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("section".equalsIgnoreCase(selectedCondition)) {
    			
    			list=query.setParameter("circleVal", circleVal).setParameter("divisionVal", divisionVal).setParameter("subDivisionVal", subDivisionVal).setParameter("sectionVal", sectionVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			
    		}else if("ero".equalsIgnoreCase(selectedCondition)) {
    			
    			list=query.setParameter("circleVal", circleVal).setParameter("eroVal", eroVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}
    		
			
		} catch (Exception e) {
			logger.error("Exception :getFdrDtrNewChargeSubReport: value ::"+reqMap.get("circleVal")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getSmartMetersMrtReport(Map<String, String> reqMap) {
		
		System.out.println("@ SmartMeterRepositoryImpl > getSmartMetersMrtReport");
		EntityManager entityManager = null;
		
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		
    	try {
    		
    		
            if(reqMap.get("activeRadio").equals("circle") && reqMap.get("circle").equals("ALL") ) { 
                cond1="";
    			selectedCondition = "first";
    			
    		}else if(reqMap.get("activeRadio").equals("circle") && !reqMap.get("circle").equals("ALL") ) { 
    			cond1="WHERE CIRCLE_NAME=:circleVal ";
    			selectedCondition = "second";
    			circleVal=reqMap.get("circle").toString();
    			System.out.println("#circleVal:"+circleVal);
    		}
            

    		
    		String qry=" SELECT NVL(CIRCLE_NAME,'ZTOTAL') AS CIRCLE_NAME,COUNT(1) TOT_SCS,COUNT(CASE WHEN MTR_PASEEDIT!='N/A' THEN 1 END ) PASSEDIT, "
    				+ " COUNT(CASE WHEN MTR_PASEEDIT='N/A' THEN 1 END ) BLC "
    				+ " FROM SMARTMETERS.SM_TO_SM_MRT_T "
    				//+ "--WHERE (CIRCLE_NAME='ANAKAPALLI' OR 'ALL'='ANAKAPALLI' )\r\n"
    				//+ "--WHERE CIRCLE_NAME='ANAKAPALLI' AND DIVISION_NAME='ANAKAPALLI' \r\n"
    				+cond1
    				+ " GROUP BY ROLLUP(CIRCLE_NAME) "
    				+ " ORDER BY 1 ";
    		
    		System.out.println("@# getSmartMetersMrtReport > qry > "+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
    		
    		
			if("first".equals(selectedCondition)) {
				list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else if("second".equals(selectedCondition)){
				list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}

    		 //list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			
		} catch (Exception e) {
			logger.error("Exception :getSmartMeterRcData: value :: :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getSmartMetersMrtSubReport(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getFdrDtrNewChargeSubReport");
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		
    	try {
    		          
    		
    	  System.out.println("#CATEGORY:"+reqMap.get("category"));
    		
          if("TOT_SCS".equals(reqMap.get("category"))) { 
        	  
        	  cond1="";

  		  }else if("PASSEDIT".equals(reqMap.get("category"))) { 
        	  
        	  cond1=" MTR_PASEEDIT!='N/A' AND ";

  		  }else if("BLC".equals(reqMap.get("category"))) { 
        	  
        	  cond1=" MTR_PASEEDIT='N/A' AND ";

  		  }
          		
    		String qry = " SELECT sm.*,TO_CHAR(INST_DT,'dd-mm-yyyy')as INST_DATE "
    				+ " FROM  SMARTMETERS.SM_TO_SM_MRT_T sm "
    				+ " WHERE "
    				+ cond1
    				+ " CIRCLE_NAME=:circleVal ";
    		
    		System.out.println("@sql qry:"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
    		circleVal=reqMap.get("circleName").toString();
			/*
			 * divisionVal=reqMap.get("divisionName").toString();
			 * subDivisionVal=reqMap.get("subDivisionName").toString();
			 * sectionVal=reqMap.get("sectionName").toString();
			 * eroVal=reqMap.get("ero").toString();
			 */
    		
    		list=query.setParameter("circleVal", circleVal).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();

    		
			
		} catch (Exception e) {
			logger.error("Exception :getFdrDtrNewChargeSubReport: value ::"+reqMap.get("circleVal")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}
	
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisList(Map<String, Object> dataObj) throws Exception {
	    logger.info("start getServiceConnectionAnalysisList:: dataObj=" + dataObj);
	    EntityManager em = null;
	    List<Map<String, Object>> finalList = new ArrayList<>();

	    String date = ((String) dataObj.get("month")).toUpperCase();
	    String voltageType = (String) dataObj.get("voltageType");
	    String phase = (String) dataObj.get("phase");
	    
	    String circle = (String) dataObj.get("circle");
	    String division = (String) dataObj.get("division");
	    String subdivision = (String) dataObj.get("subdivision");
	    	    
	    try {
	        em = dbEntityManagerFactroy1.createEntityManager();

	        String whereCon = "";
	        String passCon = "";
	        
	        
			if (StringUtils.hasText(subdivision) ) {
				whereCon = " AND B.SUBDIV_ID = :whereName";
                passCon = "SECTION_ID, SECTION_NAME";
			}
			else if (StringUtils.hasText(division) ) {
				 whereCon = " AND B.DIVISION_ID = :whereName";
	             passCon = "SUBDIV_ID, SUBDIV_NAME";
			}
			else if(StringUtils.hasText(circle) ) {
				whereCon = " AND B.CIRCLE_ID = :whereName";
                passCon = "DIVISION_ID, DIVISION_NAME";
			}
			else {
				whereCon = "";
                passCon = "CIRCLE_ID, CIRCLE_NAME";
			}

	        String currentMonth = new SimpleDateFormat("MMM-yyyy", Locale.ENGLISH)
	                .format(new java.util.Date())
	                .toUpperCase();

	        String sql = "";

	        // Low Voltage 3 Phase - Current month
	        if (phase.equals("3") && voltageType.equalsIgnoreCase("Low") && date.equals(currentMonth)) {
	            sql = "SELECT " + passCon + ", " +
	                  "COUNT(CASE WHEN NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.25) THEN SCNO ELSE NULL END) AS SCS_UPTO_25, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.25) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.5) THEN SCNO ELSE NULL END) AS SCS_50, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.5) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.75) THEN SCNO ELSE NULL END) AS SCS_75, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.75) THEN SCNO ELSE NULL END) AS SCS_ABOVE75, COUNT(*) AS TOT_SCS " +
	                  "FROM ( " +
	                  " SELECT B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, " +
	                  "        B.SECTION_NAME, B.SECTION_ID, SCNO, COUNT(TS) NOOFSLOTS, " +
	                  "        (TO_CHAR(SYSDATE-1,'DD')*48) AS NUM_SLOTS_TILL_DATE " +
	                  " FROM smartmeters.LOWVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B " +
	                  " WHERE A.OFFICE_ID = B.SECTION_ID AND TS_MONTH = :date " + whereCon +
	                  " GROUP BY B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, " +
	                  "          SUBDIV_ID, B.SECTION_NAME, B.SECTION_ID, SCNO " +
	                  ") GROUP BY " + passCon + " ORDER BY 2";
	        }
	        // Low Voltage 3 Phase - Previous month
	        else if (phase.equals("3") && voltageType.equalsIgnoreCase("Low") && !date.equals(currentMonth)) {
	            sql = "SELECT " + passCon + ", " +
	                  "COUNT(CASE WHEN NOOFSLOTS <= (NUM_SLOTS * 0.25) THEN SCNO ELSE NULL END) AS SCS_UPTO_25, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.25) AND NOOFSLOTS <= (NUM_SLOTS * 0.5) THEN SCNO ELSE NULL END) AS SCS_50, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.5) AND NOOFSLOTS <= (NUM_SLOTS * 0.75) THEN SCNO ELSE NULL END) AS SCS_75, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.75) THEN SCNO ELSE NULL END) AS SCS_ABOVE75, COUNT(*) AS TOT_SCS " +
	                  "FROM ( " +
	                  " SELECT B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, " +
	                  "        B.SECTION_NAME, B.SECTION_ID, SCNO, COUNT(TS) NOOFSLOTS, " +
	                  "        (TO_CHAR(LAST_DAY(TO_DATE(:date,'MON-YYYY')),'DD')*48) AS NUM_SLOTS " +
	                  " FROM smartmeters.LOWVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B " +
	                  " WHERE A.OFFICE_ID = B.SECTION_ID AND TS_MONTH = :date " + whereCon +
	                  " GROUP BY B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, " +
	                  "          SUBDIV_ID, B.SECTION_NAME, B.SECTION_ID, SCNO " +
	                  ") GROUP BY " + passCon + " ORDER BY 2";
	        }
	        /*
	        // Low Voltage 1 Phase - Current month
	        else if (phase.equals("1") && voltageType.equalsIgnoreCase("Low") && date.equals(currentMonth)) {
	            sql = "SELECT " + passCon + ", " +
	                  "COUNT(CASE WHEN NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.25) THEN SCNO ELSE NULL END) AS SCS_UPTO_25, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.25) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.5) THEN SCNO ELSE NULL END) AS SCS_50, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.5) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.75) THEN SCNO ELSE NULL END) AS SCS_75, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.75) THEN SCNO ELSE NULL END) AS SCS_ABOVE75, COUNT(*) AS TOT_SCS " +
	                  "FROM ( " +
	                  " SELECT B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, " +
	                  "        B.SECTION_NAME, B.SECTION_ID, SCNO, COUNT(TS) NOOFSLOTS, " +
	                  "        (TO_CHAR(SYSDATE-1,'DD')*48) AS NUM_SLOTS_TILL_DATE " +
	                  " FROM smartmeters.LOWVOLTAGE_SC_SP@DATA_ANALYTIC A, OFFICE_MASTER B " +
	                  " WHERE A.OFFICE_ID = B.SECTION_ID AND TS_MONTH = :date " + whereCon +
	                  " GROUP BY B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, " +
	                  "          SUBDIV_ID, B.SECTION_NAME, B.SECTION_ID, SCNO " +
	                  ") GROUP BY " + passCon + " ORDER BY 2";
	            
	        }
	        // Low Voltage 1 Phase - Previous month
	        else if (phase.equals("1") && voltageType.equalsIgnoreCase("Low") && !date.equals(currentMonth)) {
	        	
	            sql = "SELECT " + passCon + ", " +
	                  "COUNT(CASE WHEN NOOFSLOTS <= (NUM_SLOTS * 0.25) THEN SCNO ELSE NULL END) AS SCS_UPTO_25, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.25) AND NOOFSLOTS <= (NUM_SLOTS * 0.5) THEN SCNO ELSE NULL END) AS SCS_50, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.5) AND NOOFSLOTS <= (NUM_SLOTS * 0.75) THEN SCNO ELSE NULL END) AS SCS_75, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.75) THEN SCNO ELSE NULL END) AS SCS_ABOVE75, COUNT(*) AS TOT_SCS " +
	                  "FROM ( " +
	                  " SELECT B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, " +
	                  "        B.SECTION_NAME, B.SECTION_ID, SCNO, COUNT(TS) NOOFSLOTS, " +
	                  "        (TO_CHAR(LAST_DAY(TO_DATE(:date,'MON-YYYY')),'DD')*48) AS NUM_SLOTS " +
	                  " FROM smartmeters.LOWVOLTAGE_SC_SP@DATA_ANALYTIC A, OFFICE_MASTER B " +
	                  " WHERE A.OFFICE_ID = B.SECTION_ID AND TS_MONTH = :date " + whereCon +
	                  " GROUP BY B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, " +
	                  "          SUBDIV_ID, B.SECTION_NAME, B.SECTION_ID, SCNO " +
	                  ") GROUP BY " + passCon + " ORDER BY 2";
	            
	        }
	        */
	        // High Voltage 3 Phase - Current month
	        else if (phase.equals("3") && voltageType.equalsIgnoreCase("High") && date.equals(currentMonth)) {
	            sql = "SELECT " + passCon + ", " +
	                  "COUNT(CASE WHEN NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.25) THEN SCNO ELSE NULL END) AS SCS_UPTO_25, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.25) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.5) THEN SCNO ELSE NULL END) AS SCS_50, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.5) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.75) THEN SCNO ELSE NULL END) AS SCS_75, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.75) THEN SCNO ELSE NULL END) AS SCS_ABOVE75, COUNT(*) AS TOT_SCS " +
	                  "FROM ( " +
	                  " SELECT B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, " +
	                  "        B.SECTION_NAME, B.SECTION_ID, SCNO, COUNT(TS) NOOFSLOTS, " +
	                  "        (TO_CHAR(SYSDATE-1,'DD')*48) AS NUM_SLOTS_TILL_DATE " +
	                  " FROM smartmeters.OVERVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B " +
	                  " WHERE A.OFFICE_ID = B.SECTION_ID AND TS_MONTH = :date " + whereCon +
	                  " GROUP BY B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, " +
	                  "          SUBDIV_ID, B.SECTION_NAME, B.SECTION_ID, SCNO " +
	                  ") GROUP BY " + passCon + " ORDER BY 2";
	        }
	        // High Voltage 3 Phase - Previous month
	        else if (phase.equals("3") && voltageType.equalsIgnoreCase("High") && !date.equals(currentMonth)) {
	            sql = "SELECT " + passCon + ", " +
	                  "COUNT(CASE WHEN NOOFSLOTS <= (NUM_SLOTS * 0.25) THEN SCNO ELSE NULL END) AS SCS_UPTO_25, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.25) AND NOOFSLOTS <= (NUM_SLOTS * 0.5) THEN SCNO ELSE NULL END) AS SCS_50, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.5) AND NOOFSLOTS <= (NUM_SLOTS * 0.75) THEN SCNO ELSE NULL END) AS SCS_75, " +
	                  "COUNT(CASE WHEN NOOFSLOTS > (NUM_SLOTS * 0.75) THEN SCNO ELSE NULL END) AS SCS_ABOVE75, COUNT(*) AS TOT_SCS " +
	                  "FROM ( " +
	                  " SELECT B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, " +
	                  "        B.SECTION_NAME, B.SECTION_ID, SCNO, COUNT(TS) NOOFSLOTS, " +
	                  "        (TO_CHAR(LAST_DAY(TO_DATE(:date,'MON-YYYY')),'DD')*48) AS NUM_SLOTS " +
	                  " FROM smartmeters.OVERVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B " +
	                  " WHERE A.OFFICE_ID = B.SECTION_ID AND TS_MONTH = :date " + whereCon +
	                  " GROUP BY B.CIRCLE_NAME, B.CIRCLE_ID, B.DIVISION_NAME, B.DIVISION_ID, SUBDIV_NAME, " +
	                  "          SUBDIV_ID, B.SECTION_NAME, B.SECTION_ID, SCNO " +
	                  ") GROUP BY " + passCon + " ORDER BY 2";
	        }
	        
	        Query query = em.createNativeQuery(sql, Tuple.class);
	        query.setParameter("date", date);
	        if (StringUtils.hasText(subdivision)) {
	            query.setParameter("whereName", subdivision);
	        }
	        else if (StringUtils.hasText(division)) {
	            query.setParameter("whereName", division);
	        }
	        else if (StringUtils.hasText(circle)) {
	            query.setParameter("whereName", circle);
	        }

	        @SuppressWarnings("unchecked")
	        List<Tuple> tuples = query.getResultList();

	        for (Tuple t : tuples) {
	            Map<String, Object> mapObj = new HashMap<>();
	            
	            
	            if (StringUtils.hasText(subdivision)) {
	                mapObj.put("CIR_ID", t.get("SECTION_ID"));
	                mapObj.put("CIR_NAME", t.get("SECTION_NAME"));
	            }
	            else if (StringUtils.hasText(division)) {
	                mapObj.put("CIR_ID", t.get("SUBDIV_ID"));
	                mapObj.put("CIR_NAME", t.get("SUBDIV_NAME"));
	            }
	            else if (StringUtils.hasText(circle)) {
	                mapObj.put("CIR_ID", t.get("DIVISION_ID"));
	                mapObj.put("CIR_NAME", t.get("DIVISION_NAME"));
	            }
	            else {
	                mapObj.put("CIR_ID", t.get("CIRCLE_ID"));
	                mapObj.put("CIR_NAME", t.get("CIRCLE_NAME"));
	            }
	            mapObj.put("SCS_UPTO_25", t.get("SCS_UPTO_25"));
	            mapObj.put("SCS_50", t.get("SCS_50"));
	            mapObj.put("SCS_75", t.get("SCS_75"));
	            mapObj.put("SCS_ABOVE75", t.get("SCS_ABOVE75"));
	            mapObj.put("TOT_SCS", t.get("TOT_SCS"));
	            finalList.add(mapObj);
	        }

	        logger.info("getServiceConnectionAnalysisList:: rows fetched=" + finalList.size());

	    } catch (Exception e) {
	        logger.error("Exception in getServiceConnectionAnalysisList", e);
	        throw e;
	    } finally {
	        if (em != null) em.close();
	    }
	    return finalList;
	}
	
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisSlotsListDayWise(Map<String, Object> dataObj) throws Exception {
	    EntityManager em = null;
	    List<Map<String, Object>> finalList = new ArrayList<>();
	    String sql1 = "";

	    String date = ((String) dataObj.get("month")).toUpperCase();
	    String scNo = (String) dataObj.get("scNo");
	    String voltageType = (String) dataObj.get("voltageType");
	    String phase = (String) dataObj.get("phase");
	    
	    String division = (String) dataObj.get("division");
	    String subdivision = (String) dataObj.get("subdivision");
	    String section = (String) dataObj.get("section");
	   
	    try {
	        em = dbEntityManagerFactroy1.createEntityManager();

	        String whereCon = "";
	        
	        String tableName = "  "; 
			if("3".contentEquals(phase) && voltageType.equalsIgnoreCase("High")) {
				tableName = " smartmeters.OVERVOLTAGE_SC_TP@DATA_ANALYTIC ";
				
			}
			else if("3".contentEquals(phase) && voltageType.equalsIgnoreCase("Low")) {
				tableName = " smartmeters.LOWVOLTAGE_SC_TP@DATA_ANALYTIC ";
			}
			else if("1".contentEquals(phase) && voltageType.equalsIgnoreCase("High")) {
				tableName = " smartmeters.OVERVOLTAGE_SC_SP@DATA_ANALYTIC ";
				
			}
			else if("1".contentEquals(phase) && voltageType.equalsIgnoreCase("Low")) {
				tableName = " smartmeters.LOWVOLTAGE_SC_SP@DATA_ANALYTIC ";
			}
		

			sql1 = "SELECT SCNO,TO_CHAR(TS,'DD-MM-YYYY') TS_DT,COUNT(*) NOOF_SLOTS FROM "+tableName+" WHERE TS_MONTH=:month AND  SCNO=:scNo \r\n"
					+ "GROUP BY SCNO,TO_CHAR(TS,'DD-MM-YYYY') \r\n"
					+ "ORDER BY 2";

	        Query query = em.createNativeQuery(sql1, Tuple.class);
	        query.setParameter("month", date);
	        query.setParameter("scNo", scNo);

	        @SuppressWarnings("unchecked")
	        List<Tuple> tuples = query.getResultList();

	        for (Tuple t : tuples) {
	            Map<String, Object> mapObj = new HashMap<>();
	            mapObj.put("SCNO", t.get("SCNO"));
	            mapObj.put("TS_DT", t.get("TS_DT"));
	            mapObj.put("NOOF_SLOTS", t.get("NOOF_SLOTS"));
	            
	            finalList.add(mapObj);
	        }
	    } catch (Exception e) {
	        throw e;
	    } finally {
	        if (em != null && em.isOpen()) em.close();
	    }

	    return finalList;
	}
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisSlotsListDetails(Map<String, Object> dataObj) throws Exception {
		EntityManager em = null;
		List<Map<String, Object>> finalList = new ArrayList<>();
		String sql1 = "";
		
		String date = ((String) dataObj.get("month")).toUpperCase();
		String scNo = (String) dataObj.get("scNo");
		String voltageType = (String) dataObj.get("voltageType");
		String phase = (String) dataObj.get("phase");
		String slotType = (String) dataObj.get("slotType");
		
		String division = (String) dataObj.get("division");
		String subdivision = (String) dataObj.get("subdivision");
		String section = (String) dataObj.get("section");
		
		try {
			em = dbEntityManagerFactroy1.createEntityManager();
			
			String whereCon = "";
			
			String tableName = "  "; 
			if("3".contentEquals(phase) && voltageType.equalsIgnoreCase("High")) {
				tableName = " smartmeters.OVERVOLTAGE_SC_TP@DATA_ANALYTIC ";
				
			}
			else if("3".contentEquals(phase) && voltageType.equalsIgnoreCase("Low")) {
				tableName = " smartmeters.LOWVOLTAGE_SC_TP@DATA_ANALYTIC ";
			}
			else if("1".contentEquals(phase) && voltageType.equalsIgnoreCase("High")) {
				tableName = " smartmeters.OVERVOLTAGE_SC_SP@DATA_ANALYTIC ";
				
			}
			else if("1".contentEquals(phase) && voltageType.equalsIgnoreCase("Low")) {
				tableName = " smartmeters.LOWVOLTAGE_SC_SP@DATA_ANALYTIC ";
			}
			
			String dateCond = " AND TS_MONTH=:date "; 
			if(!"Total".equalsIgnoreCase(slotType)) {
				dateCond = " and TO_CHAR(TS,'DD-MM-YYYY') = :date ";
			}
			
			
			sql1 = " SELECT TO_CHAR(TS,'DD-MM-YYYY HH24:MI:SS') AS TS,ROUND(V_R,2)V_R,ROUND(V_Y,2)V_Y,ROUND(V_B,2)V_B,ROUND(I_R,2) I_R,ROUND(I_Y,2)I_Y,ROUND(I_B,2)I_B FROM \r\n"+tableName
					+ " WHERE SCNO=:scNo \r\n"+dateCond
					+ " ORDER BY TS ";
			
			Query query = em.createNativeQuery(sql1, Tuple.class);
			query.setParameter("date", date);
			query.setParameter("scNo", scNo);
			
			@SuppressWarnings("unchecked")
			List<Tuple> tuples = query.getResultList();
			
			for (Tuple t : tuples) {
				Map<String, Object> mapObj = new HashMap<>();
				
				mapObj.put("TS", t.get("TS"));
				mapObj.put("V_R", t.get("V_R"));
				mapObj.put("V_Y", t.get("V_Y"));
				mapObj.put("V_B", t.get("V_B"));
				mapObj.put("I_R", t.get("I_R"));
				mapObj.put("I_Y", t.get("I_Y"));
				mapObj.put("I_B", t.get("I_B"));
				
				finalList.add(mapObj);
			}
		} catch (Exception e) {
			throw e;
		} finally {
			if (em != null && em.isOpen()) em.close();
		}
		
		return finalList;
	}
	
	
	@Override
	public List<Map<String, Object>> getServiceConnectionAnalysisSlotsList(Map<String, Object> dataObj) throws Exception {
	    EntityManager em = null;
	    List<Map<String, Object>> finalList = new ArrayList<>();
	    String sql1 = "";

	    String date = ((String) dataObj.get("month")).toUpperCase();
	    String circle = (String) dataObj.get("circle");
	    String division = (String) dataObj.get("division");
	    String subdivision = (String) dataObj.get("subdivision");
	    String section = (String) dataObj.get("section");
	    String voltageType = (String) dataObj.get("voltageType");
	    String phase = (String) dataObj.get("phase");
	    String typeCon = (String) dataObj.get("viewType");

	    try {
	        em = dbEntityManagerFactroy1.createEntityManager();

	        String whereCon = "";
	        
	        
	        if (StringUtils.hasText(section) ) {
	        	whereCon = " AND B.SECTION_ID=:whereName";
			}
	        else if (StringUtils.hasText(subdivision) ) {
	        	whereCon = " AND B.SUBDIV_ID=:whereName";
	        }
			else if (StringUtils.hasText(division) ) {
				 whereCon = " AND B.DIVISION_ID=:whereName";
			}
			else if(StringUtils.hasText(circle) ) {
				whereCon = " AND B.CIRCLE_ID=:whereName";
			}
			
	        String valueCon = "";
	        if ("SCS_UPTO_25".equalsIgnoreCase(typeCon)) {
	            valueCon = " WHERE NOOFSLOTS<= (NUM_SLOTS_TILL_DATE * 0.25) ";
	        } else if ("SCS_50".equalsIgnoreCase(typeCon)) {
	            valueCon = " WHERE NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.25) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.5) ";
	        } else if ("SCS_75".equalsIgnoreCase(typeCon)) {
	            valueCon = " WHERE NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.5)  AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.75) ";
	        } else if ("SCS_ABOVE75".equalsIgnoreCase(typeCon)) {
	            valueCon = " WHERE NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.75) ";
	        } else if ("TOT_SCS".equalsIgnoreCase(typeCon)) {
	            valueCon = "";
	        }

	        String currentMonth = new SimpleDateFormat("MMM-yyyy", Locale.ENGLISH).format(new java.util.Date()).toUpperCase();

	        if (phase.equals("3") && date.equals(currentMonth) && voltageType.equalsIgnoreCase("Low")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,COUNT(TS) NOOFSLOTS,"
	                    + "(TO_CHAR(SYSDATE-1,'DD')*48) AS NUM_SLOTS_TILL_DATE FROM smartmeters.LOWVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        } else if (phase.equals("3") && !date.equals(currentMonth) && voltageType.equalsIgnoreCase("Low")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,COUNT(TS) NOOFSLOTS,"
	                    + "(TO_CHAR(LAST_DAY(TO_DATE(TS_MONTH, 'MM/YY')),'dd')) * 48 AS NUM_SLOTS_TILL_DATE FROM smartmeters.LOWVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        } else if (phase.equals("3") && date.equals(currentMonth) && voltageType.equalsIgnoreCase("High")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,COUNT(TS) NOOFSLOTS,"
	                    + "(TO_CHAR(SYSDATE-1,'DD')*48) AS NUM_SLOTS_TILL_DATE FROM smartmeters.OVERVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        } else if (phase.equals("3") && !date.equals(currentMonth) && voltageType.equalsIgnoreCase("High")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,COUNT(TS) NOOFSLOTS,"
	                    + "(TO_CHAR(LAST_DAY(TO_DATE(TS_MONTH, 'MM/YY')),'dd')) * 48 AS NUM_SLOTS_TILL_DATE FROM smartmeters.OVERVOLTAGE_SC_TP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        } else if (phase.equals("1") && date.equals(currentMonth) && voltageType.equalsIgnoreCase("Low")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,SUM(NOOF_SLOTS) NOOFSLOTS,"
	                    + "(TO_CHAR(SYSDATE-1,'DD')*48) AS NUM_SLOTS_TILL_DATE FROM smartmeters.LOWVOLTAGE_SC_SP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        } else if (phase.equals("1") && !date.equals(currentMonth) && voltageType.equalsIgnoreCase("Low")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,SUM(NOOF_SLOTS) NOOFSLOTS,"
	                    + "(TO_CHAR(LAST_DAY(TO_DATE(TS_MONTH, 'MM/YY')),'dd')) * 48 AS NUM_SLOTS_TILL_DATE FROM smartmeters.LOWVOLTAGE_SC_SP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        } else if (phase.equals("1") && date.equals(currentMonth) && voltageType.equalsIgnoreCase("High")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,SUM(NOOF_SLOTS) NOOFSLOTS,"
	                    + "(TO_CHAR(SYSDATE-1,'DD')*48) AS NUM_SLOTS_TILL_DATE FROM smartmeters.OVERVOLTAGE_SC_SP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        } else if (phase.equals("1") && !date.equals(currentMonth) && voltageType.equalsIgnoreCase("High")) {
	            sql1 = "SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, CATEGORY, LOAD_UNIT, PHASE, CONTRACTED_LOAD, NOOFSLOTS FROM("
	                    + "SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,NAME,CATEGORY,CONTRACTED_LOAD,LOAD_UNIT,PHASE,SUM(NOOF_SLOTS) NOOFSLOTS,"
	                    + "(TO_CHAR(LAST_DAY(TO_DATE(TS_MONTH, 'MM/YY')),'dd')) * 48 AS NUM_SLOTS_TILL_DATE FROM smartmeters.OVERVOLTAGE_SC_SP@DATA_ANALYTIC A, OFFICE_MASTER B, CMTCONSUMER_M C "
	                    + "WHERE A.OFFICE_ID=B.SECTION_ID AND A.SCNO=C.SCNO AND TS_MONTH=:month " + whereCon
	                    + " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,C.SCNO,TS_MONTH,NAME,CATEGORY,LOAD_UNIT,PHASE,CONTRACTED_LOAD) "
	                    + valueCon;
	        }

	        Query query = em.createNativeQuery(sql1, Tuple.class);
	        query.setParameter("month", date);
	        
	        if (StringUtils.hasText(section)) {
	            query.setParameter("whereName", section);
	        }
	        else if (StringUtils.hasText(subdivision)) {
	            query.setParameter("whereName", subdivision);
	        }
	        else if (StringUtils.hasText(division)) {
	            query.setParameter("whereName", division);
	        }
	        else if (StringUtils.hasText(circle)) {
	            query.setParameter("whereName", circle);
	        }

	        @SuppressWarnings("unchecked")
	        List<Tuple> tuples = query.getResultList();

	        for (Tuple t : tuples) {
	            Map<String, Object> mapObj = new HashMap<>();
	            mapObj.put("CIRCLE_NAME", t.get("CIRCLE_NAME"));
	            mapObj.put("CIRCLE_ID", t.get("CIRCLE_ID"));
	            mapObj.put("DIVISION_NAME", t.get("DIVISION_NAME"));
	            mapObj.put("SUBDIV_NAME", t.get("SUBDIV_NAME"));
	            mapObj.put("SECTION_NAME", t.get("SECTION_NAME"));
	            mapObj.put("SCNO", t.get("SCNO"));
	            mapObj.put("NAME", t.get("NAME"));
	            mapObj.put("CATEGORY", t.get("CATEGORY"));
	            mapObj.put("LOAD_UNIT", t.get("LOAD_UNIT"));
	            mapObj.put("PHASE", t.get("PHASE"));
	            mapObj.put("CONTRACTED_LOAD", t.get("CONTRACTED_LOAD"));
	            mapObj.put("NOOFSLOTS", t.get("NOOFSLOTS"));
	            finalList.add(mapObj);
	        }
	    } catch (Exception e) {
	        throw e;
	    } finally {
	        if (em != null && em.isOpen()) em.close();
	    }

	    return finalList;
	}


	@Override
	public List<Map<String, Object>> getDailyConsumptionNegCountReport(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getDailyConsumptionNegCountReport");
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		
		String date="";
		String active = "";
		
    	try {
    		         
    		circleVal=reqMap.get("circleName").toString();
    		
    		
    		if(circleVal != null ) {
    			
        		if(circleVal.length() != 0) {
        			
        			cond1=" AND CIRCLE_NAME=:circleName ";
        			active="cond1";
        		}
    			
    		}
    		
    		//String qry1 = "select circle_name,scno From SMARTMETERS.DAILY_CONSUMPTION_NEGCOUNT@DATA_ANALYTIC where month =:date "+cond1;
    		
    		String qry =" SELECT CIRCLE_NAME, DIVISION_NAME, SUBDIV_NAME, SECTION_NAME, SCNO, NAME, OFFICE_ID, MSN, PHASE, "
    				+ " INST_DT, L3_APPROVE_DT, PREV_MTH_DT, PRES_MTH_DT,TOT_NEGTIVE, "
    				+ " CASE WHEN NVL(DAY1_UNITS,'0')<0   THEN NVL(DAY1_UNITS,'0')    ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY2_UNITS,'0')<0  THEN NVL( DAY2_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY3_UNITS,'0')<0  THEN NVL( DAY3_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY4_UNITS,'0')<0  THEN NVL( DAY4_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY5_UNITS,'0')<0  THEN NVL( DAY5_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY6_UNITS,'0')<0  THEN NVL( DAY6_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY7_UNITS,'0')<0  THEN NVL( DAY7_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY8_UNITS,'0')<0  THEN NVL( DAY8_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY9_UNITS,'0')<0  THEN NVL( DAY9_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY10_UNITS,'0')<0 THEN NVL( DAY10_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY11_UNITS,'0')<0 THEN NVL( DAY11_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY12_UNITS,'0')<0 THEN NVL( DAY12_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY13_UNITS,'0')<0 THEN NVL( DAY13_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY14_UNITS,'0')<0 THEN NVL( DAY14_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY15_UNITS,'0')<0 THEN NVL( DAY15_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY16_UNITS,'0')<0 THEN NVL( DAY16_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY17_UNITS,'0')<0 THEN NVL( DAY17_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY18_UNITS,'0')<0 THEN NVL( DAY18_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY19_UNITS,'0')<0 THEN NVL( DAY19_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY20_UNITS,'0')<0 THEN NVL( DAY20_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY21_UNITS,'0')<0 THEN NVL( DAY21_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY22_UNITS,'0')<0 THEN NVL( DAY22_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY23_UNITS,'0')<0 THEN NVL( DAY23_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY24_UNITS,'0')<0 THEN NVL( DAY24_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY25_UNITS,'0')<0 THEN NVL( DAY25_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY26_UNITS,'0')<0 THEN NVL( DAY26_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY27_UNITS,'0')<0 THEN NVL( DAY27_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY28_UNITS,'0')<0 THEN NVL( DAY28_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY29_UNITS,'0')<0 THEN NVL( DAY29_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY30_UNITS,'0')<0 THEN NVL( DAY30_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY31_UNITS,'0')<0 THEN NVL( DAY31_UNITS,'0')   ELSE 0 END AS NEG_CONS, "
    				+ " CASE WHEN NVL(DAY1_UNITS,'0')>0   THEN NVL(DAY1_UNITS,'0')    ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY2_UNITS,'0')>0  THEN NVL( DAY2_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY3_UNITS,'0')>0  THEN NVL( DAY3_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY4_UNITS,'0')>0  THEN NVL( DAY4_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY5_UNITS,'0')>0  THEN NVL( DAY5_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY6_UNITS,'0')>0  THEN NVL( DAY6_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY7_UNITS,'0')>0  THEN NVL( DAY7_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY8_UNITS,'0')>0  THEN NVL( DAY8_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY9_UNITS,'0')>0  THEN NVL( DAY9_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY10_UNITS,'0')>0 THEN NVL( DAY10_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY11_UNITS,'0')>0 THEN NVL( DAY11_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY12_UNITS,'0')>0 THEN NVL( DAY12_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY13_UNITS,'0')>0 THEN NVL( DAY13_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY14_UNITS,'0')>0 THEN NVL( DAY14_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY15_UNITS,'0')>0 THEN NVL( DAY15_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY16_UNITS,'0')>0 THEN NVL( DAY16_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY17_UNITS,'0')>0 THEN NVL( DAY17_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY18_UNITS,'0')>0 THEN NVL( DAY18_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY19_UNITS,'0')>0 THEN NVL( DAY19_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY20_UNITS,'0')>0 THEN NVL( DAY20_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY21_UNITS,'0')>0 THEN NVL( DAY21_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY22_UNITS,'0')>0 THEN NVL( DAY22_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY23_UNITS,'0')>0 THEN NVL( DAY23_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY24_UNITS,'0')>0 THEN NVL( DAY24_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY25_UNITS,'0')>0 THEN NVL( DAY25_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY26_UNITS,'0')>0 THEN NVL( DAY26_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY27_UNITS,'0')>0 THEN NVL( DAY27_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY28_UNITS,'0')>0 THEN NVL( DAY28_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY29_UNITS,'0')>0 THEN NVL( DAY29_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY30_UNITS,'0')>0 THEN NVL( DAY30_UNITS,'0')   ELSE 0 END + "
    				+ " CASE WHEN NVL( DAY31_UNITS,'0')>0 THEN NVL( DAY31_UNITS,'0')   ELSE 0 END  as POST_CONS, "
    				+ " NVL(DAY1_UNITS,'0') + "
    				+ " NVL( DAY2_UNITS,'0') + "
    				+ " NVL( DAY3_UNITS,'0') + "
    				+ " NVL( DAY4_UNITS,'0') + "
    				+ " NVL( DAY5_UNITS,'0') + "
    				+ " NVL( DAY6_UNITS,'0') + "
    				+ " NVL( DAY7_UNITS,'0') + "
    				+ " NVL( DAY8_UNITS,'0') + "
    				+ " NVL( DAY9_UNITS,'0') + "
    				+ " NVL( DAY10_UNITS,'0')+ "
    				+ " NVL( DAY11_UNITS,'0')+ "
    				+ " NVL( DAY12_UNITS,'0')+ "
    				+ " NVL( DAY13_UNITS,'0')+ "
    				+ " NVL( DAY14_UNITS,'0')+ "
    				+ " NVL( DAY15_UNITS,'0')+ "
    				+ " NVL( DAY16_UNITS,'0')+ "
    				+ " NVL( DAY17_UNITS,'0')+ "
    				+ " NVL( DAY18_UNITS,'0')+ "
    				+ " NVL( DAY19_UNITS,'0')+ "
    				+ " NVL( DAY20_UNITS,'0')+ "
    				+ " NVL( DAY21_UNITS,'0')+ "
    				+ " NVL( DAY22_UNITS,'0')+ "
    				+ " NVL( DAY23_UNITS,'0')+ "
    				+ " NVL( DAY24_UNITS,'0')+ "
    				+ " NVL( DAY25_UNITS,'0')+ "
    				+ " NVL( DAY26_UNITS,'0')+ "
    				+ " NVL( DAY27_UNITS,'0')+ "
    				+ " NVL( DAY28_UNITS,'0')+ "
    				+ " NVL( DAY29_UNITS,'0')+ "
    				+ " NVL( DAY30_UNITS,'0')+ "
    				+ " NVL( DAY31_UNITS,'0') as tot_cons "
    		        + " From SMARTMETERS.DAILY_CONSUMPTION_NEGCOUNT@DATA_ANALYTIC where month =:date "+cond1;
    		
    		System.out.println("@sql qry:"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
    		date=reqMap.get("date").toString();
    		
    		
    		if(active.equals("cond1")) {
    			list=query.setParameter("date", date).setParameter("circleName", circleVal)
        				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}else {
        		list=query.setParameter("date", date)
        				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}
	
		} catch (Exception e) {
			logger.error("Exception :getDailyConsumptionNegCountReport: value ::"+reqMap.get("circleVal")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getSmStreetLightsOrGovtDetailsOnClickServiceNo(Map<String, Object> reqMap) {
		
		System.out.println("@ SmartMeterRepositoryImpl > getSmStreetLightsOrGovtDetailsOnClickServiceNo");
		
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		String catCondVal="";
		
		String monthYear="";
		String active = "";
		String activeRadio = "";
		String category = "";
		
		String condTable = "";
		String cond0 = "";
		String catCond = "";
		String columnCond="";

		
    	try {
    		         
    		activeRadio=reqMap.get("activeRadio").toString();
    		
    		if("circle".equalsIgnoreCase(activeRadio)) {
    			circleVal=reqMap.get("circleName").toString();
        		if(circleVal != null) {
            		if(circleVal.length() != 0) {
            			cond1=" AND CIRCLE_NAME=:circleName AND TS_MTH =:monthYear ";
            			active="cond1";
            		}
        		}
    		}
    		
    		if("division".equalsIgnoreCase(activeRadio)) {
    			divisionVal=reqMap.get("divisionName").toString();
        		if(divisionVal != null) {
            		if(divisionVal.length() != 0) {
            			cond1=" AND DIVISION_NAME=:divisionName AND TS_MTH =:monthYear ";
            			active="cond2";
            		}
        		}
    		}
    		
    		if("subDivision".equalsIgnoreCase(activeRadio)) {
    			subDivisionVal=reqMap.get("subDivisionName").toString();
        		if(subDivisionVal != null) {
            		if(subDivisionVal.length() != 0) {
            			cond1=" AND SUBDIV_NAME=:subDivisionName AND TS_MTH =:monthYear ";
            			active="cond3";
            		}
        		}
    		}
    		
    		if("section".equalsIgnoreCase(activeRadio)) {
    			sectionVal=reqMap.get("sectionName").toString();
        		if(sectionVal != null) {
            		if(sectionVal.length() != 0) {
            			cond1=" AND SECTION_NAME=:sectionName AND TS_MTH =:monthYear ";
            			active="cond4";
            		}
        		}
    		}
    		
    		if("ero".equalsIgnoreCase(activeRadio)) {
    			eroVal=reqMap.get("eroName").toString();
        		if(eroVal != null) {
            		if(eroVal.length() != 0) {
            			cond1=" AND ERO_NAME=:eroName AND TS_MTH =:monthYear ";
            			active="cond5";
            		}
        		}
    		}

    		if("S".equalsIgnoreCase(reqMap.get("category").toString())) {
    			
    			condTable=" SMARTMETERS.STREET_LIGHTS_SCS_OUTLIERS@DATA_ANALYTIC A, ";
    			cond0=" AND NVL(SLOT2_7_17,0) > 0 ";
    			
    		}else if("G".equalsIgnoreCase(reqMap.get("category").toString())) {
    			
    			condTable=" SMARTMETERS.GOVT_SERVICES_OUTLIERS@DATA_ANALYTIC A,";
    			cond0=" AND NVL(SLOT1_0_8,0)+NVL(SLOT3_20_24,0) > 0 ";
    			columnCond=" ,ORG_NAME, DEPT_NAME ";

    		}
    		
    		
    		if(!"ALL".equalsIgnoreCase(reqMap.get("cat").toString()) && "S".equalsIgnoreCase(reqMap.get("category").toString())) {
    			
    			catCond=" AND CAT=:cat";
    			catCondVal = reqMap.get("cat").toString();
    			
    			
    		}else if(!"ALL".equalsIgnoreCase(reqMap.get("cat").toString()) && "G".equalsIgnoreCase(reqMap.get("category").toString())) {
    			
    			catCond=" AND DEPT_NAME=:cat";
    			catCondVal = reqMap.get("cat").toString();
    		}
    		
    		//String qry1 = "select circle_name,scno From SMARTMETERS.DAILY_CONSUMPTION_NEGCOUNT@DATA_ANALYTIC where month =:date "+cond1;
    		
    		String qry =" SELECT DISTINCT CIRCLE_NAME, ERO_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,SCNO, SCCAT, CAT, CONTRACTED_LOAD, LOAD_TYPE, PHASE, MSN "+columnCond
    				+ " FROM "+condTable+" OFFICE_MASTER B "
    				+ " WHERE A.OFFICE_ID = B.SECTION_ID "+cond0+" "+catCond+" "+cond1;
    		
    		System.out.println("@sql qry:"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
    		monthYear=reqMap.get("monthYear").toString();
    		
    		
    		if(active.equals("cond1")) {
    			
    			if(!"ALL".equalsIgnoreCase(reqMap.get("cat").toString())) {
    				list=query.setParameter("monthYear", monthYear).setParameter("circleName", circleVal).setParameter("cat", catCondVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}else {
        			list=query.setParameter("monthYear", monthYear).setParameter("circleName", circleVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}
    			
    		}else if(active.equals("cond2")) {
    			
    			if(!"ALL".equalsIgnoreCase(reqMap.get("cat").toString())) {
    				list=query.setParameter("monthYear", monthYear).setParameter("circleName", circleVal).setParameter("cat", catCondVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}else{
        			list=query.setParameter("monthYear", monthYear).setParameter("divisionName", divisionVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}

    			
    		}else if(active.equals("cond3")) {
    			
    			if(!"ALL".equalsIgnoreCase(reqMap.get("cat").toString())) {
    				list=query.setParameter("monthYear", monthYear).setParameter("circleName", circleVal).setParameter("cat", catCondVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}else {
        			list=query.setParameter("monthYear", monthYear).setParameter("subDivisionName", subDivisionVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}

    			
    		}else if(active.equals("cond4")) {
    			
    			if(!"ALL".equalsIgnoreCase(reqMap.get("cat").toString())) {
    				list=query.setParameter("monthYear", monthYear).setParameter("circleName", circleVal).setParameter("cat", catCondVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}else{
        			list=query.setParameter("monthYear", monthYear).setParameter("sectionName", sectionVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}

    			
    		}else if(active.equals("cond5")) {
    			
    			if(!"ALL".equalsIgnoreCase(reqMap.get("cat").toString())) {
    				list=query.setParameter("monthYear", monthYear).setParameter("circleName", circleVal).setParameter("cat", catCondVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}else {
        			list=query.setParameter("monthYear", monthYear).setParameter("eroName", eroVal)
            				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    			}

    		}else {
    			
        		list=query.setParameter("monthYear", monthYear)
        				.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		}
    		
    		
    		
    		//list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
	
		} catch (Exception e) {
			logger.error("Exception :getSmStreetLightsOrGovtDetailsOnClickServiceNo: value ::"+reqMap.get("circleVal")+" :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getDtrSaidiSaifiReport(Map<String, String> reqMap) {
		System.out.println("@ SmartMeterRepositoryImpl > getDtrSaidiSaifiReport");
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		
		String date="";
		
		String activeRadio = ""; 
		String selection = "";
		String orderby = "";
		String feedersel = "";
		String todatenew = "";
		String fromdatenew = "";
		String ledgermnth = "";
		String circleInner = "";
		
    	try {
    		 
    		
    		activeRadio=reqMap.get("activeRadio").toString();
     		circleVal=reqMap.get("circle").toString();

     		System.out.println("@ SmartMeterRepositoryImpl > getDtrSaidiSaifiReport > activeRadio :"+activeRadio);
     		System.out.println("@ SmartMeterRepositoryImpl > getDtrSaidiSaifiReport > circleVal :"+circleVal);

    		if (activeRadio.contentEquals("circle")) {
    		    selection = "";
    		    orderby = "ORDER BY  CIRCLE_NAME";
    		    feedersel = "";
    		} else if (activeRadio.contentEquals("division")) {
    		    selection = ",DIVISION_NAME";
    		    orderby = "ORDER BY CIRCLE_NAME,DIVISION_NAME";
    		    feedersel = ",'' DIVISION_NAME";
    		} else if (activeRadio.contentEquals("subDivision")) {
    		    selection = ",DIVISION_NAME,SUB_DIVISION_NAME";
    		    orderby = "ORDER BY CIRCLE_NAME,DIVISION_NAME,SUB_DIVISION_NAME";
    		    feedersel = ",'' DIVISION_NAME,'' SUB_DIVISION_NAME";
    		} else if (activeRadio.contentEquals("section")) {
    		    selection = ",DIVISION_NAME,SUB_DIVISION_NAME, SECTION_NAME";
    		    orderby = "ORDER BY CIRCLE_NAME,DIVISION_NAME,SUB_DIVISION_NAME,SECTION_NAME";
    		    feedersel = ",'' DIVISION_NAME,'' SUB_DIVISION_NAME,'' SECTION_NAME";
    		} else if (activeRadio.contentEquals("dtr")) {
    		    feedersel = ",'' DIVISION_NAME,'' SUB_DIVISION_NAME,'' SECTION_NAME,'' DTR_LOCATION,'' DTR_STRUCTURE_CODE";
    		    selection = ",DIVISION_NAME,SUB_DIVISION_NAME, SECTION_NAME, DTR_LOCATION,DTR_STRUCTURE_CODE";
    		    orderby = "ORDER BY CIRCLE_NAME,DIVISION_NAME,SUB_DIVISION_NAME,SECTION_NAME,DTR_LOCATION, DTR_STRUCTURE_CODE";
    		}
    		
    		

    		fromdatenew = reqMap.get("fromDate").toString();
    		todatenew = reqMap.get("toDate").toString();
    		ledgermnth = "08/2025";
    		
    		if(circleVal != null ) {
        		if(circleVal.equals("ALL")) {
        			   circleInner = "";
        		}else{
        			circleInner = "WHERE CIRCLE_ID='"+circleVal+"'";
        		}
    		}
    		
    		
    		
    		String qry = " SELECT 'ZAPEPDCL' CIRCLE_NAME, SUM(TOT_DTR) AS TOT_DTR, SUM(DTR_ITRS) AS DTR_ITRS, SUM(ITR_SEC) AS ITR_SEC, SUM(INTR_CONS) AS INTR_CONS, SUM(TOTAL_CONS) AS TOTAL_CONS, "
					+ " ROUND(SUM(SAIFI)/SUM(TOTAL_CONS),2) AS SAIFI, "
					+ " TO_CHAR(TRUNC((SUM(SAIDI)/SUM(TOTAL_CONS))/3600),'FM9900')||':'||TO_CHAR(TRUNC(MOD((SUM(SAIDI)/SUM(TOTAL_CONS)),3600)/60),'FM00')||':'||TO_CHAR(TRUNC(MOD((SUM(SAIDI)/SUM(TOTAL_CONS)),60)),'FM00') AS SAIDI, "
					+ " TO_CHAR(TRUNC(NVL(SUM(SAIDI)/NULLIF((SUM(INTR_CONS)),0),0)/3600),'FM9900')||':'||TO_CHAR(TRUNC(MOD(NVL(SUM(SAIDI)/NULLIF((SUM(INTR_CONS)),0),0),3600)/60),'FM00')||':'||  "
					+ " TO_CHAR(TRUNC(MOD(NVL(SUM(SAIDI)/NULLIF((SUM(INTR_CONS)),0),0),60)),'FM00') AS CAIDI, ROUND(NVL(SUM(DTR_ITRS)/NULLIF((SUM(INTR_CONS)),0),0),3) AS CAIFI, ROUND((SUM(MAIFI_N)/SUM(TOTAL_CONS)),2) AS MAIFI, "
					+ " TO_CHAR(TRUNC(((86400-(SUM(ITR_SEC)/SUM(TOT_DTR))/DAYS))/3600),'FM9900')||':'|| TO_CHAR(TRUNC(MOD(((86400-(SUM(ITR_SEC)/SUM(TOT_DTR))/DAYS)),3600)/60),'FM00')||':'|| "
					+ " TO_CHAR(TRUNC(MOD(((86400-(SUM(ITR_SEC)/SUM(TOT_DTR))/DAYS)),60)),'FM00') AS SUPP_HRS " +feedersel
					+ " FROM ( "
					+ " SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUB_DIVISION_NAME, SECTION_NAME, DTR_STRUCTURE_CODE,DTR_LOCATION, TOT_DTR, DTR_ITRS, ITR_SEC, TOTAL_CONS, INTR_CONS, "
					+ " (DTR_ITRS*INTR_CONS) AS SAIFI, (ITR_SEC*INTR_CONS) AS SAIDI, (MOM_ITRS*INTR_CONS) AS MAIFI_N, "
					+ " (SELECT to_date('" + todatenew + "', 'DD-MON-YYYY') - to_date('" + fromdatenew
					+ " ', 'DD-MON-YYYY') FROM DUAL) AS DAYS "
					+ " FROM ( "
					+ " SELECT CIRCLE_NAME,CIRCLE_ID, DIVISION_NAME, SUB_DIVISION_NAME, SECTION_NAME, DTR_STRUCTURE_CODE, DTR_LOCATION, SUM(TOT_DTR) AS TOT_DTR, "
					+ " SUM(DTR_ITRS) AS DTR_ITRS, SUM(ITR_SEC) AS ITR_SEC, SUM(MOM_ITRS) AS MOM_ITRS, SUM(MOM_SEC) AS MOM_SEC, "
					+ " SUM(TOTAL_CONS) AS TOTAL_CONS, SUM(INTR_CONS) AS INTR_CONS FROM ( "
					+ " SELECT CIR_NAME AS CIRCLE_NAME, CIR_ID AS CIRCLE_ID, DIV_NAME DIVISION_NAME, SUB_NAME SUB_DIVISION_NAME, SEC_NAME AS SECTION_NAME, "
					+ " T.DTR_STRUCTURE_CODE,DTR_LOCATION, "
					+ " COUNT(*) AS TOT_DTR, 0 AS DTR_ITRS, 0 AS ITR_SEC, 0 AS MOM_ITRS,  0 AS MOM_SEC, SUM(DISTINCT NOSCS) AS TOTAL_CONS, 0 AS INTR_CONS "
					+ " FROM FDR_DTR_NEWCHARGE@DATA_ANALYTIC F, DTR_MAPPING_M T, (SELECT LEDGER_MTH, DTR_STRUCTURE_CODE, NOSCS from dtr_saidisaifi_allscs) S,EPCCB_OH E "
					+ " WHERE DTR_ID=T.DTR_STRUCTURE_CODE AND F.DTR_ID=S.DTR_STRUCTURE_CODE  AND S.LEDGER_MTH='"+ledgermnth+"'"
					+ " AND SEC_ID=SECTION_ID "
					+ " GROUP BY CIR_NAME,CIR_ID,DIV_NAME,SUB_NAME,SEC_NAME, T.DTR_STRUCTURE_CODE,DTR_LOCATION "
					+ " UNION ALL "
					+ " SELECT CIR_NAME AS CIRCLE_NAME, CIR_ID AS CIRCLE_ID, DIV_NAME DIVISION_NAME, SUB_NAME SUB_DIVISION_NAME, SEC_NAME AS SECTION_NAME, "
					+ " T.DTR_STRUCTURE_CODE,DTR_LOCATION, 0 AS TOT_DTR,   COUNT(CASE WHEN E.SECONDS_DIFFERENCE>=300 THEN 1 ELSE NULL END) AS DTR_ITRS, "
					+ " SUM(CASE WHEN E.SECONDS_DIFFERENCE>=300 THEN E.SECONDS_DIFFERENCE ELSE 0 END) AS ITR_SEC, "
					+ " COUNT(CASE WHEN E.SECONDS_DIFFERENCE<300 THEN 1 ELSE NULL END) AS MOM_ITRS, "
					+ " SUM(CASE WHEN E.SECONDS_DIFFERENCE<300 THEN E.SECONDS_DIFFERENCE ELSE 0 END) AS MOM_SEC, 0 AS TOTAL_CONS, SUM(DISTINCT NOSCS) AS INTR_CONS "
					+ " FROM FDR_DTR_NEWCHARGE@DATA_ANALYTIC F,EVENTS_DAYWISE_HDTR E, EPCCB_OH E, DTR_MAPPING_M T, (SELECT LEDGER_MTH, DTR_STRUCTURE_CODE, NOSCS from dtr_saidisaifi_allscs) S "
					+ " WHERE  NEW_MTR_MSN=E.METER_ID AND DTR_ID=T.DTR_STRUCTURE_CODE AND T.DTR_STRUCTURE_CODE=S.DTR_STRUCTURE_CODE AND SEC_ID=SECTION_ID AND TRUNC(E.EVENT_OCCUR) BETWEEN ' "
					+  fromdatenew + "' AND '" + todatenew + "' AND S.LEDGER_MTH='" + ledgermnth + "' "
					+ " GROUP BY CIR_NAME,CIR_ID,DIV_NAME,SUB_NAME,SEC_NAME, T.DTR_STRUCTURE_CODE,DTR_LOCATION) "
					+ " GROUP BY CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUB_DIVISION_NAME, SECTION_NAME, DTR_STRUCTURE_CODE, DTR_LOCATION) " + circleInner
					+ " )GROUP BY 'ZAPEPDCL', DAYS  "
					+ " UNION ALL "
					+ " SELECT CIRCLE_NAME,  SUM(TOT_DTR) AS TOT_DTR, SUM(DTR_ITRS) AS DTR_ITRS, SUM(ITR_SEC) AS ITR_SEC, SUM(INTR_CONS) AS INTR_CONS, SUM(TOTAL_CONS) AS TOTAL_CONS, "
					+ " ROUND(SUM(SAIFI)/SUM(TOTAL_CONS),2) AS SAIFI, "
					+ " TO_CHAR(TRUNC((SUM(SAIDI)/SUM(TOTAL_CONS))/3600),'FM9900')||':'||TO_CHAR(TRUNC(MOD((SUM(SAIDI)/SUM(TOTAL_CONS)),3600)/60),'FM00')||':'||TO_CHAR(TRUNC(MOD((SUM(SAIDI)/SUM(TOTAL_CONS)),60)),'FM00') AS SAIDI, "
					+ " TO_CHAR(TRUNC(NVL(SUM(SAIDI)/NULLIF((SUM(INTR_CONS)),0),0)/3600),'FM9900')||':'||TO_CHAR(TRUNC(MOD(NVL(SUM(SAIDI)/NULLIF((SUM(INTR_CONS)),0),0),3600)/60),'FM00')||':'||  "
					+ " TO_CHAR(TRUNC(MOD(NVL(SUM(SAIDI)/NULLIF((SUM(INTR_CONS)),0),0),60)),'FM00') AS CAIDI, ROUND(NVL(SUM(DTR_ITRS)/NULLIF((SUM(INTR_CONS)),0),0),3) AS CAIFI, ROUND((SUM(MAIFI_N)/SUM(TOTAL_CONS)),2) AS MAIFI, "
					+ " TO_CHAR(TRUNC(((86400-(SUM(ITR_SEC)/SUM(TOT_DTR))/DAYS))/3600),'FM9900')||':'|| TO_CHAR(TRUNC(MOD(((86400-(SUM(ITR_SEC)/SUM(TOT_DTR))/DAYS)),3600)/60),'FM00')||':'|| "
					+ " TO_CHAR(TRUNC(MOD(((86400-(SUM(ITR_SEC)/SUM(TOT_DTR))/DAYS)),60)),'FM00') AS SUPP_HRS " +selection
					+ " FROM ( "
					+ " SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUB_DIVISION_NAME, SECTION_NAME, DTR_STRUCTURE_CODE,DTR_LOCATION, TOT_DTR, DTR_ITRS, ITR_SEC, TOTAL_CONS, INTR_CONS, "
					+ " (DTR_ITRS*INTR_CONS) AS SAIFI, (ITR_SEC*INTR_CONS) AS SAIDI, (MOM_ITRS*INTR_CONS) AS MAIFI_N, "
					+ " (SELECT to_date('" + todatenew + "', 'DD-MON-YYYY') - to_date('" + fromdatenew
					+ " ', 'DD-MON-YYYY') FROM DUAL) AS DAYS "
					+ " FROM ( "
					+ " SELECT CIRCLE_NAME,CIRCLE_ID, DIVISION_NAME, SUB_DIVISION_NAME, SECTION_NAME, DTR_STRUCTURE_CODE,DTR_LOCATION, SUM(TOT_DTR) AS TOT_DTR, SUM(DTR_ITRS) AS DTR_ITRS, "
					+ " SUM(ITR_SEC) AS ITR_SEC, SUM(MOM_ITRS) AS MOM_ITRS, SUM(MOM_SEC) AS MOM_SEC, SUM(TOTAL_CONS) AS TOTAL_CONS, SUM(INTR_CONS) AS INTR_CONS FROM ( "
					+ " SELECT CIR_NAME AS CIRCLE_NAME, CIR_ID AS CIRCLE_ID, DIV_NAME DIVISION_NAME, SUB_NAME SUB_DIVISION_NAME, SEC_NAME AS SECTION_NAME, "
					+ " T.DTR_STRUCTURE_CODE,DTR_LOCATION, "
					+ " COUNT(*) AS TOT_DTR, 0 AS DTR_ITRS, 0 AS ITR_SEC, 0 AS MOM_ITRS,  0 AS MOM_SEC, SUM(DISTINCT NOSCS) AS TOTAL_CONS, 0 AS INTR_CONS "
					+ " FROM FDR_DTR_NEWCHARGE@DATA_ANALYTIC F, DTR_MAPPING_M T, (SELECT LEDGER_MTH, DTR_STRUCTURE_CODE, NOSCS from dtr_saidisaifi_allscs) S,EPCCB_OH E "
					+ " WHERE DTR_ID=T.DTR_STRUCTURE_CODE AND F.DTR_ID=S.DTR_STRUCTURE_CODE  AND S.LEDGER_MTH='"
					+  ledgermnth + "' "
					+ " AND SEC_ID=SECTION_ID "
					+ " GROUP BY CIR_NAME,CIR_ID,DIV_NAME,SUB_NAME,SEC_NAME, T.DTR_STRUCTURE_CODE,DTR_LOCATION "
					+ " UNION ALL "
					+ " SELECT CIR_NAME AS CIRCLE_NAME, CIR_ID AS CIRCLE_ID, DIV_NAME DIVISION_NAME, SUB_NAME SUB_DIVISION_NAME, SEC_NAME AS SECTION_NAME, "
					+ " T.DTR_STRUCTURE_CODE,DTR_LOCATION, 0 AS TOT_DTR,   COUNT(CASE WHEN E.SECONDS_DIFFERENCE>=300 THEN 1 ELSE NULL END) AS DTR_ITRS, "
					+ " SUM(CASE WHEN E.SECONDS_DIFFERENCE>=300 THEN E.SECONDS_DIFFERENCE ELSE 0 END) AS ITR_SEC, "
					+ " COUNT(CASE WHEN E.SECONDS_DIFFERENCE<300 THEN 1 ELSE NULL END) AS MOM_ITRS, "
					+ " SUM(CASE WHEN E.SECONDS_DIFFERENCE<300 THEN E.SECONDS_DIFFERENCE ELSE 0 END) AS MOM_SEC, 0 AS TOTAL_CONS, SUM(DISTINCT NOSCS) AS INTR_CONS  "
					+ " FROM FDR_DTR_NEWCHARGE@DATA_ANALYTIC F,EVENTS_DAYWISE_HDTR E, EPCCB_OH E, DTR_MAPPING_M T, (SELECT LEDGER_MTH, DTR_STRUCTURE_CODE, NOSCS from dtr_saidisaifi_allscs) S "
					+ " WHERE  NEW_MTR_MSN=E.METER_ID AND DTR_ID=T.DTR_STRUCTURE_CODE AND T.DTR_STRUCTURE_CODE=S.DTR_STRUCTURE_CODE AND SEC_ID=SECTION_ID "
					+ " AND TRUNC(E.EVENT_OCCUR) BETWEEN '" + fromdatenew
					+ "' AND '" + todatenew + "' AND S.LEDGER_MTH='"
					+ ledgermnth + "' "
					+ " GROUP BY CIR_NAME,CIR_ID,DIV_NAME,SUB_NAME,SEC_NAME, T.DTR_STRUCTURE_CODE,DTR_LOCATION) "
					+ " GROUP BY CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, SUB_DIVISION_NAME, SECTION_NAME, DTR_STRUCTURE_CODE,DTR_LOCATION)) "+circleInner
					+ " GROUP BY CIRCLE_NAME, DAYS "+selection
					+ " "+orderby ;
    		
    		//System.out.println("@sql getDtrSaidiSaifiReport > qry:"+qry);
    		entityManager = omsEntityManagerFactory.createEntityManager();
    		
    		Query query= entityManager.createNativeQuery(qry);
    		
    		list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
	
		} catch (Exception e) {
			logger.error("Exception :getDtrSaidiSaifiReport: value  :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getDtrAnalysisReport(Map<String, String> reqMap) {
		
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		
		String date="";
		String activeRadio = "";
		String activeRadio2 = "";
		
		String selection = "";
		String orderby = "";
		String groupby = "";
		
		String todatenew = "";
		String fromdatenew = "";
		String ledgermnth = "";
		String circleInner = "";
		String currentMonth = "";
		String currentMMM_YY = "";
		String currentMMM_YYYY = "";
		String slotTypeCondition = "";
		String slotType= "";
		
		String month = "";
		String mmSlashYY = "";
		String fromDate = "";
		String toDate = "";
		
    	try {
    		 
    		activeRadio=reqMap.get("activeRadio").toString();
    		activeRadio2=reqMap.get("activeRadio2").toString();
    		
     		circleVal=reqMap.get("circle").toString();
     		slotType=reqMap.get("slotType").toString();
     		
    		if(circleVal != null ) {
        		if(circleVal.equals("ALL")) {
        			   circleInner = "";
        		}else{
        			circleInner = "WHERE CIRCLE_ID='"+circleVal+"'";
        		}
    		}

    		if (activeRadio.contentEquals("circle")) {
    			
    		    selection = " CIRCLE_NAME,CIRCLE_ID ";
    		    groupby = " CIRCLE_NAME,CIRCLE_ID ";
    		    orderby = " CIRCLE_NAME ";
    		    
    		} else if (activeRadio.contentEquals("division")) {
    			
    		    selection = " CIRCLE_NAME,CIRCLE_ID,DIVISION_NAME,DIVISION_ID ";
    		    groupby = " CIRCLE_NAME,CIRCLE_ID,DIVISION_NAME,DIVISION_ID ";
    		    orderby = " CIRCLE_NAME,DIVISION_NAME ";
    		    
    		} else if (activeRadio.contentEquals("subDivision")) {
    			
    		    selection = " CIRCLE_NAME,CIRCLE_ID,DIVISION_NAME,DIVISION_ID,SUBDIV_NAME,SUBDIV_ID ";
    		    groupby = " CIRCLE_NAME,CIRCLE_ID,DIVISION_NAME,DIVISION_ID,SUBDIV_NAME,SUBDIV_ID ";
    		    orderby = " CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME ";
    		    
    		} else if (activeRadio.contentEquals("section")) {
    			
    		    selection = " CIRCLE_NAME,CIRCLE_ID,DIVISION_NAME,DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,SECTION_NAME,SECTION_ID ";
    		    groupby = " CIRCLE_NAME,CIRCLE_ID,DIVISION_NAME,DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,SECTION_NAME,SECTION_ID ";
    		    orderby = " CIRCLE_NAME,DIVISION_NAME,SUBDIV_NAME,SECTION_NAME";
    		} 
    		
    		if ("SLOTS_UP_TO25".equalsIgnoreCase(slotType)) {
    			slotTypeCondition = " WHERE NOOFSLOTS <= (DAYS * 0.25) ";
    		} else if ("SLOTS_26_TO_50".equalsIgnoreCase(slotType)) {
    			slotTypeCondition = " WHERE  NOOFSLOTS > (DAYS * 0.25) AND NOOFSLOTS <= (DAYS * 0.5) ";
    		} else if ("SLOTS_51_TO_75".equalsIgnoreCase(slotType)) {
    			slotTypeCondition = " WHERE  NOOFSLOTS > (DAYS * 0.5) AND NOOFSLOTS <= (DAYS * 0.75) ";
    		} else if ("SLOTS_ABOVE_75".equalsIgnoreCase(slotType)) {
    			slotTypeCondition = " WHERE  NOOFSLOTS > (DAYS * 0.75) ";
    		}

    		
    		if(activeRadio2.equalsIgnoreCase("month")) {
    			
    			String monthYear=reqMap.get("monYear").toString();
    			
    	     // Parse the string
    	        YearMonth yearMonth = YearMonth.parse(monthYear, DateTimeFormatter.ofPattern("MM/yyyy"));
    	        String currentYearMonthString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
    	        String currentMMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yy"));
    	        String currentMMM_YYYYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yyyy"));
    	        String currentMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yy"));
    	        
    	     // Subtract one month
    	        YearMonth previousYearMonth = yearMonth.minusMonths(1);
    	        String previousYearMonthString = previousYearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
    	        
    		    ledgermnth = previousYearMonthString;
    		    currentMonth = currentYearMonthString;
    		    currentMMM_YY = currentMMM_YYString;
    		    currentMMM_YYYY= currentMMM_YYYYString;
    		    month = currentMMM_YYYYString;
    		    mmSlashYY = currentMM_YYString;
    		    
    		}else if(activeRadio2.equalsIgnoreCase("duration")) {
    			
    			 fromDate=reqMap.get("fromDate").toString();
    			 toDate=reqMap.get("toDate").toString();
    			
				SimpleDateFormat inputFormat = new SimpleDateFormat("dd-MMM-yyyy");
				SimpleDateFormat outputFormat = new SimpleDateFormat("MM/yyyy");
				
				Date fromDateParased = inputFormat.parse(fromDate);
				String monthYear = outputFormat.format(fromDateParased);
				
    			//String monthYear=reqMap.get("monYear").toString();
    			
       	     // Parse the string
       	        YearMonth yearMonth = YearMonth.parse(monthYear, DateTimeFormatter.ofPattern("MM/yyyy"));
       	        String currentYearMonthString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
       	        String currentMMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yy"));
       	        String currentMMM_YYYYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yyyy"));
       	        String currentMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yy"));
       	        
       	     // Subtract one month
       	        YearMonth previousYearMonth = yearMonth.minusMonths(1);
       	        String previousYearMonthString = previousYearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
       	       
       		    ledgermnth = previousYearMonthString;// 08/2025
       		    currentMonth = currentYearMonthString;// 09/2025
       		    currentMMM_YY = currentMMM_YYString;// Sep-25
       		    currentMMM_YYYY= currentMMM_YYYYString;// Sep-2025
       		    month = currentMMM_YYYYString;
       		    mmSlashYY = currentMM_YYString;// 09/25
    			
    		}
    		
    		String daysCondition = "";
    		String tsAndTsMonthCond1 = "";
    		String tsAndTsMonthCond2 = "";
    		String tsAndMonthCond = "";
    		
    		String tsMonthSelection = "";
    		String tsMonthGroupBy = "";
    		String monthSelection = "";
    		String monthGroupBy = "";
    		
    		boolean isCurrentMonth = month.equals(java.time.format.DateTimeFormatter.ofPattern("MMM-yyyy").format(java.time.YearMonth.now()));
    		
    		if(isCurrentMonth == true) {
    			
    			if(activeRadio2.equalsIgnoreCase("month")) {
    				
    				daysCondition = " (TO_CHAR(SYSDATE-1,'DD')*48) AS DAYS ";
    				tsAndTsMonthCond1 = " TS_MONTH='"+currentMonth+"' ";
    				tsAndTsMonthCond2 = " TS_MONTH='"+currentMMM_YYYY.toUpperCase()+"' ";
    				tsAndMonthCond = " MONTH ='"+currentMMM_YY.toUpperCase()+"' ";
    				tsMonthSelection = " TS_MONTH, ";
    				tsMonthGroupBy = " ,TS_MONTH ";
    				monthSelection = " MONTH, ";
    				monthGroupBy = " ,MONTH ";
    				
    			}else if(activeRadio2.equalsIgnoreCase("duration")) {
    				
    				daysCondition = " (TO_DATE('"+toDate+"' ,'DD-MON-YYYY')+1-TO_DATE('"+fromDate+"','DD-MON-YYYY'))*48 AS DAYS ";
    				tsAndTsMonthCond1 = " TS BETWEEN '"+fromDate+"' AND '"+toDate+"' ";
    				tsAndTsMonthCond2 = " TS BETWEEN '"+fromDate+"' AND '"+toDate+"' ";
    				tsAndMonthCond =  " TS BETWEEN '"+fromDate+"' AND '"+toDate+"' ";
    				tsMonthSelection = "";
    				tsMonthGroupBy = "";
    	    		monthSelection = "";
    	    		monthGroupBy = "";
    			}
    			
    		}else {
    			
    			//daysCondition = " TO_NUMBER(TO_CHAR(LAST_DAY(TO_DATE('"+mmSlashYY+"', 'MM/YY')), 'dd')) * 48 AS DAYS ";
    			
    			if(activeRadio2.equalsIgnoreCase("month")) {
    				
    				//daysCondition = " (TO_CHAR(SYSDATE-1,'DD')*48) AS DAYS ";
    				daysCondition = " TO_NUMBER(TO_CHAR(LAST_DAY(TO_DATE('"+mmSlashYY+"', 'MM/YY')), 'dd')) * 48 AS DAYS ";
    				
    				tsAndTsMonthCond1 = " TS_MONTH='"+currentMonth+"' ";
    				tsAndTsMonthCond2 = " TS_MONTH='"+currentMMM_YYYY.toUpperCase()+"' ";
    				tsAndMonthCond = " MONTH ='"+currentMMM_YY.toUpperCase()+"' ";
    				tsMonthSelection = " TS_MONTH, ";
    				tsMonthGroupBy = " ,TS_MONTH ";
    				monthSelection = " MONTH, ";
    				monthGroupBy = " ,MONTH ";
    				
    			}else if(activeRadio2.equalsIgnoreCase("duration")) {
    				daysCondition = " (TO_DATE('"+toDate+"' ,'DD-MON-YYYY')+1-TO_DATE('"+fromDate+"','DD-MON-YYYY'))*48 AS DAYS ";
    				tsAndTsMonthCond1 = " TS BETWEEN '"+fromDate+"' AND '"+toDate+"' ";
    				tsAndTsMonthCond2 = " TS BETWEEN '"+fromDate+"' AND '"+toDate+"' ";
    				tsAndMonthCond =  " TS BETWEEN '"+fromDate+"' AND '"+toDate+"' ";
    				tsMonthSelection = "";
    				tsMonthGroupBy = "";
    	    		monthSelection = "";
    	    		monthGroupBy = "";
    			}
    		}
    		
    		String qry = " SELECT "+selection+" , SUM(TOT_DTR)TOT_DTR, SUM(LOW_VOLTAGE)LOW_VOLTAGE, SUM(UNBALANCED)UNBALANCED, SUM(OVERLOAD)OVERLOAD "
    				+ " FROM( "
    				+ " SELECT CIR_NAME AS CIRCLE_NAME, CIR_ID AS CIRCLE_ID, DIV_NAME DIVISION_NAME,DIV_ID AS DIVISION_ID, SUB_NAME SUBDIV_NAME, SUB_ID AS SUBDIV_ID, "
    				+ " SEC_NAME AS SECTION_NAME, SEC_ID AS SECTION_ID,COUNT(DISTINCT DTR_ID) AS TOT_DTR,0 AS LOW_VOLTAGE,0 AS UNBALANCED,0 AS  OVERLOAD "
    				+ " FROM FDR_DTR_NEWCHARGE@EPCCB_HP F, DTR_MAPPING_M T, EPCCB_OH E "
    				+ " WHERE DTR_ID=T.DTR_STRUCTURE_CODE  AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    				+ " AND F.RECORD_STATUS='ACTIVE' "
    				+ " AND SECTION_ID=SEC_ID "
    				+ " GROUP BY CIR_NAME,CIR_ID,DIV_NAME,SUB_NAME,SEC_NAME,DIV_ID,SUB_ID,SEC_ID "
    				+ " UNION ALL "
    				+ " SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID, 0 TOT_DTR, "
    				+ " COUNT(DISTINCT DTR_ID )AS  LOW_VOLTAGE, 0 UNBALANCED, 0 OVERLOAD FROM( "
    				+ " SELECT "+tsMonthSelection+" C.CIRCLE_NAME,C.CIRCLE_ID,C.DIVISION_NAME,C.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,C.SECTION_NAME,B.SECTION_ID,DTR_ID,COUNT(DISTINCT TS) NOOFSLOTS, "
    				+ " "+daysCondition
    				
    				+ "  FROM LOWVOLTAGE_DTR@DATA_ANALYTIC A, DTR_MAPPING_M B,OFFICE_MASTER C,FEEDER_MASTER D "
    				+ " WHERE A.DTR_ID=B.DTR_STRUCTURE_CODE AND B.SECTION_ID=C.SECTION_ID "
    				+ " AND FEEDER_CODE=FEEDER_ID "
    				+ " AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    				+ " AND FEEDER_TYPE_CODE  NOT IN('R7') " 
    				
    				//+ " AND TS_MONTH='"+currentMonth+"' "
    						+ " AND "+tsAndTsMonthCond1
    				
    				+ " GROUP BY C.CIRCLE_NAME,C.CIRCLE_ID,C.DIVISION_NAME,C.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,C.SECTION_NAME,B.SECTION_ID,DTR_ID "+tsMonthGroupBy
    				+ " ) "+slotTypeCondition
    				+ " GROUP BY CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID "
    				+ " UNION ALL "
    				+ " SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID, 0 TOT_DTR, 0 LOW_VOLTAGE, "
    				+ " COUNT(DISTINCT UNBALANCED)UNBALANCED,0 OVERLOAD FROM( "
    				+ " SELECT "+monthSelection+" CIR_NAME CIRCLE_NAME, CIR_ID CIRCLE_ID, DIV_NAME AS DIVISION_NAME, DIV_ID AS DIVISION_ID, "
    				+ " SUB_NAME AS SUBDIV_NAME, SUB_ID AS SUBDIV_ID, SEC_NAME AS SECTION_NAME, SEC_ID AS SECTION_ID, "
    				+ " dtr_struc_code  UNBALANCED, COUNT(DISTINCT TS)NOOFSLOTS,"
    				+ " "+daysCondition
    				
    				+ " FROM DTR_LOADS_T_INPCMVIEW@DATA_ANALYTIC "
    				+ " WHERE "
    				//+ " MONTH ='"+currentMMM_YY.toUpperCase()+"'  "
    				+ " "+tsAndMonthCond
    				+ "AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    				+ " group by CIR_NAME, CIR_ID, DIV_NAME, DIV_ID, SUB_NAME, SUB_ID, SEC_NAME, SEC_ID,dtr_struc_code "+monthGroupBy+") "
    				+ " "+slotTypeCondition
    				+ " GROUP BY CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID "
    				+ " UNION ALL "
    				+ " SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID, 0 TOT_DTR, 0 LOW_VOLTAGE, "
    				+ " 0 UNBALANCED, COUNT(DISTINCT OVERLOAD) OVERLOAD FROM ( "
    				+ " SELECT "+tsMonthSelection+" B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID, "
    				+ " DTR_ID OVERLOAD,COUNT(DISTINCT TS)NOOFSLOTS,"
    				+ " "+daysCondition
    				+ " FROM "
    				+ " OVERLOAD_DTR@DATA_ANALYTIC A, OFFICE_MASTER B "
    				+ " WHERE A.SECTION_ID=B.SECTION_ID "
    				+ " AND "+tsAndTsMonthCond2
    				//+ " TS_MONTH='"+currentMMM_YYYY.toUpperCase()+"' "
    				+ " AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    				+ " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,DTR_ID "+tsMonthGroupBy+") "
    				+ " "+slotTypeCondition
    				+ " GROUP BY CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID "
    				+ " ) "
    				+ circleInner
    				+ " GROUP BY "+ groupby
    				+ " ORDER BY "+ orderby;
    		
    		System.out.println("@ SQL > SmartMetersRepositoryImpl > getDtrAnalysisReport > qry:"+qry);
    		entityManager = omsEntityManagerFactory.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
	
		} catch (Exception e) {
			logger.error("Exception :getDtrAnalysisReport: value  :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getDtrAnalysisReportSubReport(Map<String, String> reqMap) {

		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
		String cond1="";
		String cond2="";
		String cond3="";
		String selectedCondition="";
		
		String circleVal="";
		String divisionVal="";
		String subDivisionVal="";
		String sectionVal="";
		String eroVal="";
		
		String activeRadio = "";
		String activeRadio2 = "";
		
		String selection = "";
		String orderby = "";
		String groupby = "";
		
		String todatenew = "";
		String fromdatenew = "";
		String ledgermnth = "";
		String circleInner = "";
		String currentMonth = "";
		String currentMMM_YY = "";
		String currentMMM_YYYY = "";
		String slotTypeCondition = "";
		String slotType= "";
		
		String month = "";
		String mmSlashYY = "";
		String category = "";
		
    	try {
    		          
    		circleVal=reqMap.get("circleName").toString();
    		divisionVal=reqMap.get("divisionName").toString();
    		subDivisionVal=reqMap.get("subDivisionName").toString();
    		sectionVal=reqMap.get("sectionName").toString();
    		
    		activeRadio=reqMap.get("activeRadio").toString();
    		activeRadio2=reqMap.get("activeRadio2").toString();
    		category=reqMap.get("category").toString();
    		slotType=reqMap.get("slotType").toString();
    		
    		if(activeRadio2.equalsIgnoreCase("month")) {
    			
    			String monthYear=reqMap.get("monYear").toString();
    		 //System.out.println("@# month > monthYear :"+monthYear);
    	     // Parse the string
    	        YearMonth yearMonth = YearMonth.parse(monthYear, DateTimeFormatter.ofPattern("MM/yyyy"));
    	        String currentYearMonthString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
    	        String currentMMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yy"));
    	        String currentMMM_YYYYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yyyy"));
    	        String currentMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yy"));
    	        
    	     // Subtract one month
    	        YearMonth previousYearMonth = yearMonth.minusMonths(1);
    	        String previousYearMonthString = previousYearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
    	        
    		    ledgermnth = previousYearMonthString;
    		    currentMonth = currentYearMonthString;
    		    currentMMM_YY = currentMMM_YYString;
    		    currentMMM_YYYY= currentMMM_YYYYString;
    		    month = currentMMM_YYYYString;
    		    mmSlashYY = currentMM_YYString;
    		    
    		}else if(activeRadio2.equalsIgnoreCase("duration")) {
    			
    			String fromDate=reqMap.get("fromDate").toString();
    			String toDate=reqMap.get("toDate").toString();
    			
				SimpleDateFormat inputFormat = new SimpleDateFormat("dd-MMM-yyyy");
				SimpleDateFormat outputFormat = new SimpleDateFormat("MM/yyyy");
				
				Date fromDateParased = inputFormat.parse(fromDate);
				String monthYear = outputFormat.format(fromDateParased);
				
    		 //String monthYear=reqMap.get("monYear").toString();
    			
       	     // Parse the string
       	        YearMonth yearMonth = YearMonth.parse(monthYear, DateTimeFormatter.ofPattern("MM/yyyy"));
       	        String currentYearMonthString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
       	        String currentMMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yy"));
       	        String currentMMM_YYYYString = yearMonth.format(DateTimeFormatter.ofPattern("MMM-yyyy"));
       	        String currentMM_YYString = yearMonth.format(DateTimeFormatter.ofPattern("MM/yy"));
       	        
       	     // Subtract one month
       	        YearMonth previousYearMonth = yearMonth.minusMonths(1);
       	        String previousYearMonthString = previousYearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
       	        
       		    ledgermnth = previousYearMonthString;
       		    currentMonth = currentYearMonthString;
       		    currentMMM_YY = currentMMM_YYString;
       		    currentMMM_YYYY= currentMMM_YYYYString;
       		    month = currentMMM_YYYYString;
       		    mmSlashYY = currentMM_YYString;
    		}
    		

            if ("SLOTS_UP_TO25".equalsIgnoreCase(slotType)) {
                slotTypeCondition = " AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.25) ";
            } else if ("SLOTS_26_TO_50".equalsIgnoreCase(slotType)) {
                slotTypeCondition = " AND NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.25) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.5) ";
            } else if ("SLOTS_51_TO_75".equalsIgnoreCase(slotType)) {
                slotTypeCondition = " AND NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.5) AND NOOFSLOTS <= (NUM_SLOTS_TILL_DATE * 0.75) ";
            } else if ("SLOTS_ABOVE_75".equalsIgnoreCase(slotType)) {
                slotTypeCondition = " AND NOOFSLOTS > (NUM_SLOTS_TILL_DATE * 0.75) ";
            } else if ("SLOTS_TOTAL".equalsIgnoreCase(slotType)) {
                slotTypeCondition = "";
            }
                        
            String unBalancedCond1 = "";
            String unBalancedCond2 = "";
            
            if(activeRadio2.equalsIgnoreCase("duration")) {
            	if(!StringUtils.isEmpty(slotTypeCondition)) {
                	unBalancedCond1 = " SELECT * FROM ( ";
                	unBalancedCond2 = " ) WHERE "+slotTypeCondition.split("AND",2)[1].toString() ;
            	}
            }
            
            String activeRadioCond = "";            
    		if (activeRadio.contentEquals("circle")) {

    			if(category.equalsIgnoreCase("TOT_DTR") || category.equalsIgnoreCase("UNBALANCED")) {
    				activeRadioCond=" CIR_ID='"+circleVal+"'";
    			}else if(category.equalsIgnoreCase("OVERLOAD")) {
    				activeRadioCond=" B.CIRCLE_ID='"+circleVal+"'";
    			}else {
    				activeRadioCond=" CIRCLE_ID='"+circleVal+"'";
    			}
    			
    		    
    		} else if (activeRadio.contentEquals("division")) {
    			
    			if(category.equalsIgnoreCase("TOT_DTR") || category.equalsIgnoreCase("UNBALANCED")) {
    				activeRadioCond=" DIV_ID='"+divisionVal+"'";
    			}else if(category.equalsIgnoreCase("OVERLOAD")) {
    				activeRadioCond=" B.DIVISION_ID='"+divisionVal+"'";
    			}else {
    				activeRadioCond=" DIVISION_ID='"+divisionVal+"'";
    			}
    		    
    		} else if (activeRadio.contentEquals("subDivision")) {
    			
    			if(category.equalsIgnoreCase("TOT_DTR") || category.equalsIgnoreCase("UNBALANCED")) {
    				activeRadioCond=" SUB_ID='"+subDivisionVal+"'";
    			}else if(category.equalsIgnoreCase("OVERLOAD")) {
    				activeRadioCond="B.SUBDIV_ID='"+subDivisionVal+"'";
    			}else {
    				activeRadioCond=" SUBDIV_ID='"+subDivisionVal+"'";
    			}
    		    
    		} else if (activeRadio.contentEquals("section")) {
    			
    			if(category.equalsIgnoreCase("TOT_DTR") || category.equalsIgnoreCase("UNBALANCED")) {
    				activeRadioCond="SEC_ID='"+sectionVal+"'";
    			}else if(category.equalsIgnoreCase("OVERLOAD")){
    				activeRadioCond="B.SECTION_ID='"+sectionVal+"'";
    			}else {
    				activeRadioCond="SECTION_ID='"+sectionVal+"'";
    			}
    		}
    		
    	   String qry = "";
    	   if(category.equalsIgnoreCase("TOT_DTR")) {
    		   
       		 qry = " SELECT CIR_NAME AS CIRCLE_NAME, CIR_ID AS CIRCLE_ID, DIV_NAME DIVISION_NAME,DIV_ID AS DIVISION_ID, SUB_NAME SUBDIV_NAME, SUB_ID AS SUBDIV_ID, "
    				+ " SEC_NAME AS SECTION_NAME, SEC_ID AS SECTION_ID, DTR_ID,DTR_LOCATION,CAPACITY,COUNT(*) SLOTS "
    				+ "	FROM FDR_DTR_NEWCHARGE@EPCCB_HP F, DTR_MAPPING_M T, EPCCB_OH "
    				+ "	WHERE DTR_ID=T.DTR_STRUCTURE_CODE  AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    				+ "	AND F.RECORD_STATUS='ACTIVE' "
    				+ "	AND SECTION_ID=SEC_ID "
    				+ " AND  "+activeRadioCond
    				+ "	GROUP BY CIR_NAME,CIR_ID,DIV_NAME,SUB_NAME,SEC_NAME,DIV_ID,SUB_ID,SEC_ID, DTR_ID,DTR_LOCATION,CAPACITY ";
       		 
    	   }else if(category.equalsIgnoreCase("LOW_VOLTAGE")) {
    		   
    		   qry = " SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID, DTR_ID,DTR_LOCATION,CAPACITY, NOOFSLOTS AS SLOTS FROM( "
    		   		+ " SELECT TS_MONTH,C.CIRCLE_NAME,C.CIRCLE_ID,C.DIVISION_NAME,C.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,C.SECTION_NAME,B.SECTION_ID,DTR_ID,DTR_LOCATION,CAPACITY,COUNT(distinct ts) NOOFSLOTS, "
    		   		+ " (TO_CHAR(SYSDATE-1,'DD')*48) AS  NUM_SLOTS_TILL_DATE "
    		   		+ " FROM "
    		   		+ " LOWVOLTAGE_DTR@data_analytic A, DTR_MAPPING_M B,OFFICE_MASTER C,FEEDER_MASTER D "
    		   		+ " WHERE A.DTR_ID=B.DTR_STRUCTURE_CODE AND B.SECTION_ID=C.SECTION_ID "
    		   		+ " AND FEEDER_CODE=FEEDER_ID "
    		   		+ " AND FEEDER_TYPE_CODE  NOT IN('R7') "
    		   		+ " AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    		   		+ " AND TO_CHAR(TO_DATE(TS_MONTH,'MM/YYYY'),'MON-YYYY')='"+currentMMM_YYYY.toUpperCase()+"' "
    		   		+ " GROUP BY C.CIRCLE_NAME,C.CIRCLE_ID,C.DIVISION_NAME,C.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,C.SECTION_NAME,B.SECTION_ID,TS_MONTH,DTR_ID,DTR_LOCATION,CAPACITY) "
    		   		+ " WHERE  "+activeRadioCond+" "+slotTypeCondition
    		   		+ " ORDER BY 1,3,5,6 ";
    		   
    	   }else if(category.equalsIgnoreCase("UNBALANCED")) {
    		   
    		   System.out.println("@ SmartMeterRepositoryImpl > getDtrAnalysisReportSubReport > UNBALANCED !");
    		   
    		   qry = unBalancedCond1 +" SELECT CIR_NAME AS CIRCLE_NAME,CIR_ID AS CIRCLE_ID, DIV_NAME AS DIVISION_NAME, DIV_ID AS DIVISION_ID, SUB_NAME AS SUBDIV_NAME, SUB_ID AS SUBDIV_ID, "
    		   		+ " SEC_NAME AS SECTION_NAME, SEC_ID AS SECTION_ID,dtr_struc_code AS DTR_ID,DTR_LOCATION,NUM_SLOTS_TILL_DATE, "
    		   		+ " CAPACITY AS DTR_CAPACITY,SUM(NOOF_SLOTS)NOOFSLOTS FROM( "
    		   		+ " SELECT MONTH,CIR_NAME, CIR_ID, DIV_NAME, DIV_ID, SUB_NAME, SUB_ID, SEC_NAME, SEC_ID, dtr_struc_code, "
    		   		+ " DTR_LOCATION,CAPACITY, COUNT(DISTINCT TS) NOOF_SLOTS,  (to_Char(LAST_DAY(TO_DATE(MONTH, 'MM/YY')),'dd'))*48 AS NUM_SLOTS_TILL_DATE "
    		   		+ " FROM DTR_LOADS_T_INPCMVIEW@data_analytic where month='"+currentMMM_YY.toUpperCase()+"' "
    		   		+ " AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    		   		+ " group by CIR_NAME, CIR_ID, DIV_NAME, DIV_ID, SUB_NAME, SUB_ID, SEC_NAME, SEC_ID,dtr_struc_code,DTR_LOCATION,CAPACITY,MONTH ) "
    		   		//+ "-- WHERE  NOOF_SLOTS > (NUM_SLOTS_TILL_DATE * 0.5) AND NOOF_SLOTS <= (NUM_SLOTS_TILL_DATE * 0.75) \r\n"
    		   		+ " WHERE  "+activeRadioCond
    		   		+ " GROUP BY CIR_NAME,CIR_ID, DIV_NAME, DIV_ID, SUB_NAME, SUB_ID, SEC_NAME, SEC_ID,dtr_struc_code,DTR_LOCATION,CAPACITY,NUM_SLOTS_TILL_DATE order By 1,3,5,6 "
    		   		+ " "+unBalancedCond2 ;
    		   
    	   }else if(category.equalsIgnoreCase("OVERLOAD")) {
    		   
    		   qry = " SELECT CIRCLE_NAME, CIRCLE_ID, DIVISION_NAME, DIVISION_ID, SUBDIV_NAME, SUBDIV_ID, SECTION_NAME, SECTION_ID, DTR_ID, DTR_LOCATION, DTR_CAPACITY, NOOFSLOTS FROM( "
    		   		+ " SELECT B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,DTR_ID,DTR_LOCATION,DTR_CAPACITY, "
    		   		+ " COUNT(TS) NOOFSLOTS, "
    		   		+ " (to_Char(LAST_DAY(TO_DATE(TS_MONTH, 'MM/YY')),'dd')) * 48 AS NUM_SLOTS_TILL_DATE FROM "
    		   		+ " OVERLOAD_DTR@DATA_ANALYTIC A, OFFICE_MASTER B "
    		   		+ " WHERE A.SECTION_ID=B.SECTION_ID "
    		   		+ " AND DTR_ID IN(SELECT DTR_STRUCTURE_CODE FROM DTR_SAIDISAIFI_ALLSCS WHERE  LEDGER_MTH='"+ledgermnth+"') "
    		   		+ " AND TS_MONTH='"+currentMMM_YYYY.toUpperCase()+"'"
    		   		//+ " AND B.CIRCLE_ID='"+circleVal+"' "
    		   		+ " AND "+activeRadioCond
    		   		+ " GROUP BY B.CIRCLE_NAME,B.CIRCLE_ID,B.DIVISION_NAME,B.DIVISION_ID,SUBDIV_NAME,SUBDIV_ID,B.SECTION_NAME,B.SECTION_ID,DTR_ID,DTR_LOCATION,DTR_CAPACITY,(to_Char(LAST_DAY(TO_DATE(TS_MONTH, 'MM/YY')),'dd')) * 48 ) ";
    	   }

    		//System.out.println("@sql qry:"+qry);
    		entityManager = omsEntityManagerFactory.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);   		
    		list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();

		} catch (Exception e) {
			logger.error("Exception :getDtrAnalysisReportSubReport: value ::");
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getTotalPrepaidServicesReport(Map<String, String> reqMap) {
		//System.out.println("@ SmartMeterRepositoryImpl > getTotalPrepaidServicesReport");
		EntityManager entityManager = null;
		List<Map<String, Object>> list=null;
    	try {
    		           		
    		String qry =" SELECT CIRCLE_NAME,B.DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,A.SCNO,A.NAME CONSUMER,CONTRACTED_LOAD LOAD,LOAD_UNIT, "
    				+ " SCCAT,C.NAME CATEGORY,BILLING_STATUS,TO_CHAR(PREPAID_START_DT,'dd-mm-yyyy') AS PREPAID_START_DT "
    				+ " FROM CMTCONSUMER_M A,OFFICE_MASTER B,NCTCATEGORY_M C,SMARTMETERS.PREPAID_SERVICES D "
    				+ " WHERE A.RECORD_STATUS='ACTIVE' AND D.RECORD_STATUS='ACTIVE' "
    				+ " AND A.UKSCNO=D.UKSCNO AND CATEGORY=C.ID AND OFFICE_ID=SECTION_ID ";
    		
    		//System.out.println("@sql qry > getTotalPrepaidServicesReport :"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
		} catch (Exception e) {
			logger.error("Exception :getTotalPrepaidServicesReport: value :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		return (list != null && !list.isEmpty()) ? list : null;
	}

	@Override
	public List<Map<String, Object>> getPrepaidServiceNumbersListByCircleDivisionId(Map<String, String> reqMap) {
		EntityManager entityManager = null;
		List<Map<String, Object>> list= new ArrayList<>();
    	try {
    		String activeRadio = reqMap.get("activeRadio").toString();
    		String valueId = reqMap.get("selVal").toString();
    		String cond = "";
    		
    		if("circle".equals(activeRadio)) {
    			if("ALL".equals(valueId)) {
    				cond="";
    			}else {
        			cond=" AND CIRCLE_ID =:valueId ";
    			}
    		}else if("division".equals(activeRadio)) {
    			if("ALL".equals(valueId)) {
    				cond="";
    			}else {
        			cond=" AND DIVISION_ID =:valueId";
    			}
    		}
    		
    		String qry =" select B.SCNO from prepaid_services a, cmtconsumer_m b, office_master c where a.ukscno = b.ukscno and c.SECTION_ID = b.office_id  "+cond;
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		
			if("ALL".equals(valueId.toString())) {
				list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}else {
				list=query.setParameter("valueId", valueId).unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
			}
    		
		} catch (Exception e) {
			logger.error("Exception :getTotalPrepaidServicesReport: value :: At ::"+e.getMessage());
			e.printStackTrace();
		}
		//return (list != null && !list.isEmpty()) ? list : null;
    	return list;
	}

	@Override
	public List<Map<String, Object>> getPrepaidDailyLedgerReportByScNo(Map<String, String> reqMap) {
		EntityManager entityManager = null;
		List<Map<String, Object>> list= new ArrayList<>();
    	try {
    		
    		String activeRadio = reqMap.get("activeRadio").toString();
    		String scno = reqMap.get("scno").toString();
    		
    		if(scno.startsWith("[")) {
    			scno = scno.replace("[", "").replace("]", "");
    		}else {
    			scno="'"+scno+"'";
    		}
    		     	
    		String qry =" SELECT CIRCLE_NAME,B.DIVISION_NAME,SUBDIV_NAME,SECTION_NAME,LED.UKSCNO,  SCNO, "
    				+ " SCCAT,C.NAME SCDESC,BILLING_STATUS,DECODE(RJ_ELIGIBLE,'Y','Government','N','Private') PREMISES, "
    				+ " TO_CHAR(LEDGER_DATE,'dd-mm-yyyy')AS LEDGER_DATE,KWH_RDG,KVAH_RDG, "
    				+ " OBCUR_TOT OB,BILL_AMT DAILY_DEMAND,NVL(MONTH_BILL_AMT,0) MONTHLY_DEMAND,CREDITRJ_AMT TOPUP_AMOUNT,CBCUR_TOT CB "
    				+ " FROM  OFFICE_MASTER B,NCTCATEGORY_M C, SMARTMETERS.PREPAID_LTCONSLEDGER_T LED,PREPAID_SERVICES A "
    				+ " WHERE  LED.RECORD_STATUS='ACTIVE' AND A.RECORD_STATUS='ACTIVE' AND A.UKSCNO=LED.UKSCNO "
    				+ " AND CAT_ID=C.ID AND LOFFICE_ID=SECTION_ID  and "
    				+ " SCNO IN ("+scno+")"
    				+ " ORDER BY LED_SCNO,LEDGER_DATE ";
    		
    		//System.out.println("@sql qry > getPrepaidServiceNumbersListByCircleDivisionId :"+qry);
    		entityManager = dbEntityManagerFactroy1.createEntityManager();
    		Query query= entityManager.createNativeQuery(qry);
    		list=query.unwrap(org.hibernate.Query.class).setResultTransformer(AliasToEntityMapResultTransformer.INSTANCE).list();
    		
		} catch (Exception e) {
			logger.error("Exception :getTotalPrepaidServicesReport: value :: At ::"+e.getMessage());
			e.printStackTrace();
		}
    	return list;
	}


	
}

