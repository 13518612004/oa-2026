package com.zhl.oa.service;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.utils.BaseResult;
import org.junit.Assert;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.springframework.test.context.web.WebAppConfiguration;

@RunWith(SpringJUnit4ClassRunner.class)
@WebAppConfiguration
@ContextConfiguration(locations = {"classpath:spring/applicationContext-dao.xml", "classpath:spring/applicationContext-service.xml", "classpath:spring/applicationContext-transaction.xml", "classpath:spring/springmvc.xml"})
public class TaskServiceTest {

  @Autowired
  private TaskService taskService;

  @Test
  public void testCreateRkMCost() {

    String xlhs =
            "20221114001,"+
                    "20221114004,"+
                    "20221114005,"+
                    "20221115001,"+
                    "20221115002,"+
                    "20221116001,"+
                    "20221117001,"+
                    "20221118001,"+
                    "20221118003,"+
                    "20221118004,"+
                    "20221118005,"+
                    "20221118006,"+
                    "20221118007,"+
                    "20221118008,"+
                    "20221119003,"+
                    "20221119004,"+
                    "20221120001,"+
                    "20221120002,"+
                    "20221121002,"+
                    "20221122003,"+
                    "20221122004,"+
                    "D20221114001,"+
                    "D20221117001,"+
                    "D20221118001";
            /*"20221112003,"+
            "20221113001,"+
            "20221111001,"+
            "20221114003,"+
            "20221114002";*/
//            "20220828001," +
 /*           "20221017001," +
            "20221018001," +
            "20221019001," +
            "20221019002," +
            "20221021001," +
            "20221023002," +
            "20221024001," +
            "20221025001," +
            "20221026001," +
            "20221026002," +
            "20221026003," +
            "20221026004," +
            "20221026005," +
            "20221026006," +
            "20221027001," +
            "20221028001," +
            "20221028002," +
            "20221028003," +
            "20221028004," +
            "20221028005," +
            "20221029001," +
            "20221030001," +
            "20221031001," +
            "20221031002," +
            "20221031003," +
            "20221031004," +
            "20221031005," +
            "20221031006," +
            "20221102001," +
            "20221102002," +
            "20221103001," +
            "20221104001," +
            "20221104002," +
            "20221105001," +
            "20221105002," +
            "20221105003," +
            "20221109001," +
            "20221109002," +
            "20221109003," +
            "20221109004," +
            "20221109005," +
            "20221109006," +
            "20221110001," +
            "20221112001," +
            "20221112002," +
            "20221112004," +
            "20221112005," +
            "D20220930001," +
            "D20221111001";*/
    String[] strs = xlhs.split(",");
    for (String str : strs
    ) {
      System.out.println(str);
      BaseResult d20221023001 = taskService.createRkMCost(str);
      JSONObject jsonObject = JSON.parseObject(d20221023001.getMsg());
      Assert.assertEquals(str, jsonObject.getString("xlh"));
    }
//    String xlh = "20220828001";
//    BaseResult d20221023001 = taskService.createRkMCost(xlh);
//    JSONObject jsonObject = JSON.parseObject(d20221023001.getMsg());
//    Assert.assertEquals(xlh, jsonObject.getString("xlh"));
  }
}