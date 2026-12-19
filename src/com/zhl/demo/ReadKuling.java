package com.zhl.demo;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class ReadKuling {

  public static void main(String[] args) {
    String filePath = "E:\\workspace\\ideal_workspace\\sdsdsd\\pro\\20250928\\oa\\src\\com\\zhl\\demo\\202501.txt";
    try {
      int[] counts = countNumbersInRanges(filePath);
      System.out.println("30以下: " + counts[0]);
      System.out.println("30-60: " + counts[1]);
      System.out.println("60-90: " + counts[2]);
      System.out.println("90-180: " + counts[3]);
      System.out.println("180-360: " + counts[4]);
      System.out.println("360以上: " + counts[5]);
    } catch (IOException e) {
      System.err.println("读取文件时出错: " + e.getMessage());
    }
  }

  public static int[] countNumbersInRanges(String filePath) throws IOException {
    int[] counts = new int[6]; // 用于存储每个区间的计数

    try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
      String line;
      while ((line = br.readLine()) != null) {
        try {
          double number = Double.parseDouble(line.trim());
          if (number <= 30) {
            counts[0]++;
          } else if (number <= 60) {
            counts[1]++;
          } else if (number <= 90) {
            counts[2]++;
          } else if (number <= 180) {
            counts[3]++;
          } else if (number <= 360) {
            counts[4]++;
          } else {
            counts[5]++;
          }
        } catch (NumberFormatException e) {
          // 忽略非数字行
        }
      }
    }

    return counts;
  }
}
