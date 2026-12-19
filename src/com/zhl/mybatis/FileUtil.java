package com.zhl.mybatis;

import java.io.*;

public class FileUtil {

  public static void updateMapperId() { // E:\workspace\idea\oa_191212\config\mybatis\mappings\mapper\SdPlanTicheMapper.xml

  	System.out.println("==============================================================\n\n");
  	
    String[] fileList = new String[]{
            "sdContractMapper.xml"
    };

    for (int i = 0; i < fileList.length; i++) {
//      E:\workspace\ideal_workspace\sdsdsd\pro\20230812\config\mybatis\mappings\mapper\JiageMapper.xml
      String filePath = "E:\\workspace\\ideal_workspace\\sdsdsd\\pro\\20260514\\oa\\config\\mybatis\\mappings\\mapper\\" + fileList[i];
      BufferedReader br = null;
      String line = null;
      StringBuffer buffer = new StringBuffer();// 保存修改过后的所有内容，不断增加
      try {

        br = new BufferedReader(new FileReader(filePath));
        int count = 1;
        while ((line = br.readLine()) != null) {

          if (line.contains("insert id") && !line.contains("useGeneratedKeys")) {
            buffer.append(line.replace(">", "keyProperty=\"id\" useGeneratedKeys=\"true\" >\n"));
            System.out.println("文件"+ (i+1)+"、" +fileList[i] +"第【" + count + "】处！");
            count++;
          }
         else if (line.contains("(id,") ) {
            buffer.append(line.replace("(id,", "("));
            System.out.println("文件"+ (i+1)+"、" +fileList[i] +"第【" + count + "】处！");
            count++;
          }

          else if (line.contains("(#{id,jdbcType=INTEGER},") ) {
            buffer.append(line.replace("(#{id,jdbcType=INTEGER},", "("));
            System.out.println("文件"+ (i+1)+"、" +fileList[i] +"第【" + count + "】处！");
            count++;
          } else {
            buffer.append(line + "\n");
          }
        }
        
       writeFile(buffer, filePath);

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
      }
    }

  }
  
  public static void writeFile(StringBuffer buffer, String filePath) {
  	BufferedWriter bw = null;
  	
  	try {
			bw = new BufferedWriter(new FileWriter(filePath));
			bw.write(buffer.toString());
		}
		catch (IOException e) {
			e.printStackTrace();
		}
  	finally {
			if (bw != null) {
				try {
					bw.close();
				}
				catch (IOException e) {
					bw = null;
					e.printStackTrace();
				}
			}
		}


  }

  public static void main(String[] args) {
   //updateMapperId();
//    String x = "<insert id=\"selectId\">";
//    if (x.contains("selectId"))
//    {
//      System.out.println("相同");
//      x = x.replace(">", "ddddd>");
//      LogUtil.debug(x);
//    }
//    System.out.println(x.replace("g", "123"));
  }
}
