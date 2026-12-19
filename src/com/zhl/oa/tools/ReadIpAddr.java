package com.zhl.oa.tools;

import org.apache.commons.lang3.StringUtils;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class ReadIpAddr {
  public static void ip2() {
    //    String filePath = "D:\\ip.txt"; // 替换为你的文件路径
    String filePath = "D:\\ip727.txt"; // 替换为你的文件路径

    try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
      String line;
      while ((line = br.readLine()) != null) {
//        System.out.println(line);

        String[] split = line.split("18000");
        String[] split1 = split[0].split("192.168.1.");
        String title = split1[0].substring(2);
//        System.out.println(StringUtils.isNumeric(StringUtils.left(title, 1)));
        if (StringUtils.isNumeric(StringUtils.left(title, 1))) {
          title = title.substring(1);
        }
        System.out.println(title+"\t"+split1[1]);

      }
    } catch (IOException e) {
      e.printStackTrace();
    }
  }
  public static void ip() {
    String filePath = "D:\\ip726-1.txt"; // 替换为你的文件路径

    try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
      String line;
      while ((line = br.readLine()) != null) {
        if (line.contains("192.168.1")) {

          System.out.println(line+(line.contains("192.168.1")));
          String[] split1 = line.split("192.168.1.");

          System.out.println(split1);
        }


      }
    } catch (IOException e) {
      e.printStackTrace();
    }
  }

  public static void main(String[] args) {

    ip2();
//    System.out.println("=======================");


  }
}
