package com.zhl.oa.utils;

import java.io.IOException;
import java.util.ArrayList;

public class Test {

  public String getRandom() {
    int i = (int)(Math.random()*10);
    while (i == 4) {
      i = (int)(Math.random()*10);
    }
    return String.valueOf(i);
  }

  public void generateAccount() {

    try {
      ArrayList<ArrayList<String>> list = ExcelReader.xlsx_reader("C:\\Users\\Administrator\\Desktop\\新账号.xlsx", 0, 1, 2);
      StringBuilder sb = new StringBuilder();
      for (int i = 1; i < list.size(); i++) {
//        LogUtil.debug(String.valueOf(a.get(0))+'-'+String.valueOf(a.get(1)));
        String sqlFormat = "update gate set username = '%s', flag = 1 where ord = %s -- %s %s\n";
        sb.append(String.format(sqlFormat, list.get(i).get(1), list.get(i).get(0), list.get(i).get(2), i));
      }

      LogUtil.debug(sb.toString());
    } catch (IOException e) {
      e.printStackTrace();
    }
  }
  public static void main(String[] s) {
//    for (int i = 0; i < 10; i++) {
//      LogUtil.debug((int)(Math.random()*10)+'-'+(int)(Math.random()*10));
//    }

    Test t = new Test();
//    String  str=String.format("Hi,'%s'", "王力");
//    System.out.println(str);
    t.generateAccount();
//    StringBuilder ss = new StringBuilder();
//    for (int i = 0; i < 70; i++) {
//      StringBuilder sb = new StringBuilder("s");
//      String first = t.getRandom();
//      while (first.equals("0")) {
//        first = t.getRandom();
//      }
//        sb.append(first)
//          .append(t.getRandom())
//          .append(t.getRandom())
//          .append(t.getRandom());
////        LogUtil.debug(sb.toString());
//        ss.append(sb.toString())
//                .append("\n");
//    }
//    LogUtil.debug(ss.toString());
  }
}
