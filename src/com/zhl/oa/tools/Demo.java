package com.zhl.oa.tools;

import java.util.Random;

public class Demo {
  public static void main(String[] args) {
    String alphanumeric = "0123456789abcdefghijklmnopqrstuvwxyz";
    Random random = new Random();

    for (int i = 0; i < 10; i++) {
      StringBuilder builder = new StringBuilder(6);
      for (int j = 0; j < 6; j++) {
        builder.append(alphanumeric.charAt(random.nextInt(alphanumeric.length())));
      }
      String randomString = builder.toString();
      System.out.println(randomString);
    }

    // 生成8位数随机密码
    String alphanumeric2 = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz,[].@#$!";
    Random random2 = new Random();

    for (int i = 0; i < 10; i++) {
      StringBuilder builder = new StringBuilder(8);
      for (int j = 0; j < 8; j++) {
        builder.append(alphanumeric2.charAt(random2.nextInt(alphanumeric2.length())));
      }
      String randomString = builder.toString();
      System.out.println(randomString);
    }
  }
}
