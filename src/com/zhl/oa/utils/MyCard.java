package com.zhl.oa.utils;

import com.alibaba.fastjson.JSON;

import java.util.*;

public class MyCard {

  private Calendar calendar = Calendar.getInstance();

  public void showInfo() {

    List<Map<String, String>> banks = new ArrayList<>();
    Map<String, String> jh = new HashMap<>();
    jh.put("bname", "建行");
    jh.put("acc", "0389");
    jh.put("zdr", "4"); // 账单日
    jh.put("zq", "24"); // 周期
    jh.put("flag", "0"); // 0：固定日 1：日期差
    jh = this.calcRdDate(jh);
    banks.add(jh);

    Map<String, String> gh = new HashMap<>();
    gh.put("bname", "工行");
    gh.put("acc", "2855");
    gh.put("zdr", "26"); // 账单日
    gh.put("zq", "19"); // 周期
    gh.put("flag", "0"); // 0：固定日 1：日期差
    gh = this.calcRdDate(gh);
    banks.add(gh);
    System.out.println(JSON.toJSONString(banks));
  }

  private Map<String, String> calcRdDate(Map<String, String> map) {

    int day = calendar.get(Calendar.DAY_OF_MONTH);
    int cycle = Integer.valueOf(map.get("cycle"));

    if (map.get("flag").equals("0")) {
//      if (day > cycle) {
        map.put("min",(cycle-day)+""); // 超期天数
        Calendar calendar2 = Calendar.getInstance();
        calendar2.set(Calendar.MONTH, (calendar.get(Calendar.MONTH)+1));
        calendar2.set(Calendar.DAY_OF_MONTH, cycle);
        Long a = (calendar2.getTimeInMillis()-calendar.getTimeInMillis())/(1000*3600*24);
        map.put("max", a+""); // 最大天数
        map.put("redate", DateUtil.formatDate(calendar2.getTime())); // 下期还款日期
//      }
//      else {
//
//      }
    }
//    else {
//
//    }

    return map;
  }

  public static void main(String[] args) {
    MyCard myCard = new MyCard();
    myCard.showInfo();
  }
}
