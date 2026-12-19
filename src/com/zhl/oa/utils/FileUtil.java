package com.zhl.oa.utils;

import org.apache.xmlbeans.impl.xb.ltgfmt.Code;

import java.io.*;

public class FileUtil {

  public static void updateMapperId() { // E:\workspace\idea\oa_191212\config\mybatis\mappings\mapper\SdPlanTicheMapper.xml

    String[] fileList = new String[]{
            "SdContractMapper.xml",
            "SdPlanTicheMapper.xml"
    };

    for (String fileName : fileList) {

      String filePath = "E:\\workspace\\idea\\oa_191212\\config\\mybatis\\mappings\\mapper\\" + fileName;

      BufferedReader br = null;
      String line = null;
      StringBuffer buffer = new StringBuffer();// 保存修改过后的所有内容，不断增加

      BufferedWriter bw = null;

      try {

        br = new BufferedReader(new FileReader(filePath));
        while ((line = br.readLine()) != null) {

          if (line.contains("insert id") && !line.contains("useGeneratedKeys")) {
            LogUtil.debug("相同了！");
            buffer.append(line.replace(">", "keyProperty=\"id\" useGeneratedKeys=\"true\" >\n"));
          } else {

            buffer.append(line + "\n");
          }

          //LogUtil.debug(buffer);
        }

        bw = new BufferedWriter(new FileWriter("d:\\"+fileName));
        bw.write(buffer.toString());

      } catch (Exception e) {
        e.printStackTrace();
      } finally {
        if (br != null) {
          try {
            br.close();
          } catch (IOException e) {
            br = null;
            e.printStackTrace();
          }
        }

        if (bw != null) {
          try {
            bw.close();
          } catch (IOException e) {
            bw = null;
            e.printStackTrace();
          }
        }
      }
    }
  }
}
