package com.zhl.oa.service;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.springframework.test.context.web.WebAppConfiguration;

@RunWith(SpringJUnit4ClassRunner.class)
@WebAppConfiguration
@ContextConfiguration(locations = {"classpath:spring/applicationContext-dao.xml", "classpath:spring/applicationContext-service.xml", "classpath:spring/applicationContext-transaction.xml", "classpath:spring/springmvc.xml"})
public class TestServiceImplTest {
  @Autowired
  private TestService testService;


  @Test
  public void testYearEnd2022() {
    testService.yearEnd2022();
//    testService.yearEnd2022A();
  }
}
