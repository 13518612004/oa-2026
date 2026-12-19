package com.zhl.oa.service;

import com.zhl.oa.model.SdContractList;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.springframework.test.context.web.WebAppConfiguration;

@RunWith(SpringJUnit4ClassRunner.class)
@WebAppConfiguration
@ContextConfiguration(locations = {"classpath:spring/applicationContext-dao.xml", "classpath:spring/applicationContext-service.xml", "classpath:spring/applicationContext-transaction.xml", "classpath:spring/springmvc.xml"})
public class ContractServiceTest {

  @Autowired
  private ContractService contractService;

  @Test
  public void geHtGlobalModel() {
//    contractService.createHtGlobalSign(null, null);
//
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


//    SdContractList sdContractList = new SdContractList();
//    sdContractList.setContractId(11753);
//    contractService.calcContractDuration(sdContractList);
  }

  @Test
  public void calcContractDuration() {
        SdContractList sdContractList = new SdContractList();
    sdContractList.setContractId(11753);
//    contractService.calcContractDuration(sdContractList);
  }
}