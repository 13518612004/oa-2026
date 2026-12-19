package com.zhl.mybatis;

import java.io.*;

public class MapperXmlUtil {

  // 基础路径，注意：没有多余空格！！原始代码路径开头有空格是报错元凶
//  private static final String BASE_PATH = "E:\\workspace\\ideal_workspace\\sdny\\oldproj\\oa\\config\\mybatis\\mappings\\mapper\\";
  private static final String BASE_PATH = "E:\\workspace\\ideal_workspace\\sdsdsd\\pro\\20260514\\oa\\config\\mybatis\\mappings\\mapper\\";
//  private String pk;//  = "ord";

  public static void updateMapperId(String pk, String table) {
    System.out.println("==============================================================\n");

    String[] fileList = {
      table + "Mapper.xml"
    };

    for (String fileName : fileList) {
      String filePath = BASE_PATH + fileName;
      processMapperFile(filePath, fileName, pk);
    }
    System.out.println("全部文件处理完成！");
  }

  /**
   * 处理单个Mapper文件
   */
  private static void processMapperFile(String filePath, String fileName, String pk) {
    StringBuilder contentBuilder = new StringBuilder();
    int matchCount = 0;

    // try-with-resources 自动关闭流，无需手动finally关闭
    try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
      System.out.println("开始处理文件路径：" + filePath);
      String line;
      while ((line = br.readLine()) != null) {
        String targetLine = line;

        // 匹配<insert>标签，补充自增主键配置
        if (line.contains("<insert id=") && !line.contains("useGeneratedKeys")) {
          targetLine = line.replace(">", "keyProperty=\"" + pk + "\" useGeneratedKeys=\"true\" >");
          matchCount++;
          printMatchInfo(fileName, matchCount, "新增useGeneratedKeys属性");
        }
        // 移除sql字段中的id
        else if (line.contains("(" + pk + ",")) {
          targetLine = line.replace("(" + pk + ",", "(");
          matchCount++;
          printMatchInfo(fileName, matchCount, "移除sql字段id");
        }
        // 移除#{id,jdbcType=INTEGER}参数
        else if (line.contains("(#{" + pk + ",jdbcType=INTEGER},")) {
          targetLine = line.replace("(#{" + pk + ",jdbcType=INTEGER},", "(");
          matchCount++;
          printMatchInfo(fileName, matchCount, "移除插入参数id");
        }

        contentBuilder.append(targetLine).append("\n");
      }

      // 写入修改后的内容
      writeFile(contentBuilder, filePath);
      System.out.printf("【%s】处理完毕，共匹配修改 %d 处%n%n", fileName, matchCount);

    } catch (IOException e) {
      System.err.printf("文件【%s】读取异常：%s%n", fileName, e.getMessage());
      e.printStackTrace();
    }
  }

  /**
   * 输出匹配日志
   */
  private static void printMatchInfo(String fileName, int count, String desc) {
    System.out.printf("文件【%s】第【%d】处匹配：%s%n", fileName, count, desc);
  }

  /**
   * 覆写文件内容
   */
  public static void writeFile(StringBuilder content, String filePath) {
    // try-with-resources自动关闭BufferedWriter
    try (BufferedWriter bw = new BufferedWriter(new FileWriter(filePath))) {
      bw.write(content.toString());
    } catch (IOException e) {
      System.err.printf("文件【%s】写入失败：%s%n", filePath, e.getMessage());
      e.printStackTrace();
    }
  }

}
