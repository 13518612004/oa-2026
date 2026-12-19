package com.zhl.oa.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.service.TaskService;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.springframework.test.context.web.WebAppConfiguration;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders;
import org.springframework.test.web.servlet.result.MockMvcResultHandlers;
import org.springframework.test.web.servlet.result.MockMvcResultMatchers;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

@RunWith(SpringJUnit4ClassRunner.class)
@WebAppConfiguration
@ContextConfiguration(locations = {"classpath:spring/applicationContext-dao.xml", "classpath:spring/applicationContext-service.xml", "classpath:spring/applicationContext-transaction.xml", "classpath:spring/springmvc.xml"})
public class TaskControllerTest {
  @Autowired
  private WebApplicationContext wac;
  private MockMvc mockMvc;

  @Autowired
  private TaskService taskService;

  @Before
  public void setup() {
    this.mockMvc = MockMvcBuilders.webAppContextSetup(this.wac).build();
  }

  @Test
  public void testCreateMCost2() throws Exception {
//    MvcResult mr = mockMvc.perform(get("/task/createMCost2?xlh=\"D20221023001\"")).andReturn();
    /*mockMvc.perform(get("/task/createMCost2")
            .param("xlh", "D20221023001"))
            .andDo(print());*/

//            .andExpect(status().is3x)
//    System.out.println("我的:"+ mr.toString());

    mockMvc.perform(MockMvcRequestBuilders.get("/task/createMCost2")
            .param("xlh", "D20221023001")) // 添加一个值为D2022..的请求参数xlh
            .andExpect(MockMvcResultMatchers.status().isOk()) // 判断状态码是否为200
            .andDo(MockMvcResultHandlers.print()) // 打印返回结果，便于信息校对
//            .andExpect(MockMvcResultMatchers.jsonPath($[0]).value("101"))
            .andExpect(MockMvcResultMatchers.jsonPath("$.xlh").value("D20221023001"))
            .andReturn();
  }

  @Test
  public void testCreateMCost() throws Exception {

    String xlh = "D20221023001";
    String d20221023001 = taskService.createRkMCost(xlh).getMsg();
    JSONObject jsonObject = JSON.parseObject(d20221023001);

//    System.out.println(xlh.equals(jsonObject.getString("xlh")));
  }

}
