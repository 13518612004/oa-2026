package com.zhl.oa.utils;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;

public class PyDemo3 {
  public static void main(String[] args) {
    System.out.println("start");
//    String[] args1 = new String[] {"python", "F:address.py"};
//    String a = String.valueOf("江苏省常州市新北区三井街道大名城73栋甲单元102室  宋健13812533579   三箱");
    String a = String.valueOf("Jim China nihao");
    String[] args1 = new String[] {"python", "D:\\py_proj\\test1\\myUtils\\test_lac.py", a};
    try {
      Process pr = Runtime.getRuntime().exec(args1);

      BufferedReader in = new BufferedReader(new InputStreamReader(pr.getInputStream()));
      String line = null;
      while ((line = in.readLine()) != null) {
        System.out.println(line);
      }
      in.close();
      try {
        pr.waitFor();
      } catch (InterruptedException e) {
        e.printStackTrace();
      }
      System.out.println("end");
    } catch (IOException e) {
      e.printStackTrace();
    }
  }
}
