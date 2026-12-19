package com.zhl.oa.service;

import com.zhl.oa.model.KuCustom;
import com.zhl.oa.utils.DateUtil;
import com.zhl.oa.utils.LogUtil;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.springframework.test.context.web.WebAppConfiguration;

import java.util.ArrayList;
import java.util.List;

@RunWith(SpringJUnit4ClassRunner.class)
@WebAppConfiguration
@ContextConfiguration(locations = {"classpath:spring/applicationContext-dao.xml", "classpath:spring/applicationContext-service.xml", "classpath:spring/applicationContext-transaction.xml", "classpath:spring/springmvc.xml"})
public class KuServiceTest {

  @Autowired
  private KuService kuService;

  public void testForeach() {

    List<Integer> list = new ArrayList<>();
    for (int i = 0; i < 200; i++) {
      list.add(i);
    }

    // 单线程执行
    list.forEach(num -> {
      LogUtil.debug(String.format("单线程{%s}--{%s}", num, DateUtil.formatDateSs()));
    });

    list.parallelStream().forEach(num -> {
      LogUtil.debug(String.format("多线线程{%s}--{%s}", num, DateUtil.formatDateSs()));
    });
  }

//  @Test
  public void queryDullKu() {
    KuCustom custom = new KuCustom();
    kuService.queryDullKu(custom);
  }

  @Test
  public void queryKuCb() {
    System.out.println("处理结果："+ kuService.queryKuCb());
  }
}
