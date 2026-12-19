package com.zhl.oa.controller;

import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.ContractService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
@EnableScheduling
public class CommonScheduleTask {

  @Autowired
  private CommonService commonService;
  @Autowired
  private ContractService contractService;

  private int a = 1;

  //  @Scheduled(cron = "*/5 * * * * ?")
//  @Scheduled(cron = "*/5 * * * * ?")
  public void myTask() {
    System.out.println((a++) + ":排程执行。。。。");
  }

  /**
   * 新增访问记录
   */
  @Scheduled(cron = "0 30 0 * * ? ")
  public void createVisit() {
    commonService.createVisit();
    System.out.println("新增访问记录完成。。。");
  }

  // 0 0/30 9-17 * * ?   朝九晚五工作时间内每半小时
//  @Scheduled(cron = "0 0/30 8-18 * * ? ")
  public static int x = 0;

  /**
   * 查询签署状态并更新
   */
//  @Scheduled(cron = "0 0/30 9-18 * * ? ")
  @Scheduled(cron = "0 0/10 7-20 * * ? ")
  public void querySignStatus() {
    System.out.println("查询签署状态。" + (x++));
    contractService.updateSignStatus();
  }

  @Scheduled(cron = "0 0/30 21-23 * * ? ")
  public void querySignStatus2() {
    System.out.println("查询签署状态2。" + (x++));
    contractService.updateSignStatus();
  }
}