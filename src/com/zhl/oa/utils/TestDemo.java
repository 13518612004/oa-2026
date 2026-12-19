package com.zhl.oa.utils;

public class TestDemo {

  public static void main(String[] args) {
    String[] a = new String[] {"a1", "a2", "a3", "a4"};
    String[] b = new String[] {"b1", "a2", "b3", "b4"};

    for (int i = 0; i < a.length; i++) {

      for (int j = 0; j < b.length; j++) {
        if (a[i].equals(b[j])) {
          break;
        }
        System.out.println("哈哈哈哈哈哈哈");
      }

    }
  }
}
