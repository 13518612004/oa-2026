package com.zhl.oa.service;

import com.zhl.oa.mapper.KuoutMapper;
import com.zhl.oa.model.Kuout;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.springframework.test.context.web.WebAppConfiguration;

@RunWith(SpringJUnit4ClassRunner.class)
@WebAppConfiguration
@ContextConfiguration(locations = {"classpath:spring/applicationContext-dao.xml", "classpath:spring/applicationContext-service.xml", "classpath:spring/applicationContext-transaction.xml", "classpath:spring/springmvc.xml"})
public class DepotServiceTest {

  @Autowired
  private DepotService depotService;
  @Autowired
  private KuoutMapper kuoutMapper;

  @Test
  /**
   * 测试装轴出库，领料人，领料单位，领料类型
   */
  public void testZZChuku() {

    String ord = "88117,"+
            "88119,"+
            "88120,"+
            "88197,"+
            "88198,"+
            "88199,"+
            "88200,"+
            "88201,"+
            "88202,"+
            "88203,"+
            "88204,"+
            "88205,"+
            "88206,"+
            "88208,"+
            "88209,"+
            "88210,"+
            "88211,"+
            "88212,"+
            "88213,"+
            "88214,"+
            "88215,"+
            "88216,"+
            "88218,"+
            "88248,"+
            "88249,"+
            "88250,"+
            "88251,"+
            "88252,"+
            "88254,"+
            "88256,"+
            "88257,"+
            "88258,"+
            "88259,"+
            "88261,"+
            "88285,"+
            "88286,"+
            "88287,"+
            "88288,"+
            "88290,"+
            "88359,"+
            "88368,"+
            "88369,"+
            "88370,"+
            "88375,"+
            "88376,"+
            "88479,"+
            "88480,"+
            "88481,"+
            "88539,"+
            "88540,"+
            "88541,"+
            "88551,"+
            "88621,"+
            "88622,"+
            "88623,"+
            "88624,"+
            "88625,"+
            "88742,"+
            "88743,"+
            "88744";
    String info = "";
    for (String str: ord.split(",")
         ) {
      Kuout kuout = kuoutMapper.selectByPrimaryKey(Integer.valueOf(str));
      System.out.println("出库主题："+kuout.getTitle());
      info += kuout.getOrd() +"\n" + kuout.getTitle() + "\t";
      depotService.createKuoutInfoForTest(kuout.getOrd(), kuout.getCateid(), kuout.getZdy5(), kuout.getZdy6());
//      Assert.assertEquals(kuout.getTitle(), "2211-生产-装轴组20221012010");
    }

    System.out.println(info);


  }
}
