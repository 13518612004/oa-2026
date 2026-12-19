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
public class CostServiceTest {

  @Autowired
  private CostService costService;

  @Test
  public void geHtGlobalModel() throws Exception  {
//    costService.updateKuinCost();

//    for (String str : strs
//    ) {
//      System.out.println(str);
//      BaseResult d20221023001 = taskService.createRkMCost(str);
//      JSONObject jsonObject = JSON.parseObject(d20221023001.getMsg());
//      Assert.assertEquals(str, jsonObject.getString("xlh"));
//    }
//    String xlh = "20220828001";
//    BaseResult d20221023001 = taskService.createRkMCost(xlh);
//    JSONObject jsonObject = JSON.parseObject(d20221023001.getMsg());
//    Assert.assertEquals(xlh, jsonObject.getString("xlh"));
  }
}