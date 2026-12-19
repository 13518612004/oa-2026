package com.zhl.oa.tools;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

public class ReadTxt {

  static void readVisitLog() {
    Path path = Paths.get("C:\\Users\\xxh\\Desktop\\20230606.txt");
    List<String> data;
    System.out.println("地址\t时间\t姓名\t账号\tsession\tip");
    try {
      data = Files.readAllLines(path);
      for (String str: data
           ) {
        String[] ss = str.split(",");
        String s = "";
        for (int i = 0; i < ss.length; i++) {
          s += ss[i]+"\t";
        }
        System.out.println(s);
      }
//      System.out.println(JSON.toJSONString(data));
    } catch (IOException e) {
      e.printStackTrace();
    }

  }

  public static void main(String[] args) {
    readVisitLog();
  }
}

