package com.zhl.oa.tools;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.FileOutputStream;
import java.util.List;
import java.util.Map;

public class ConSpTimePoiExcel {

  // 表头常量，严格匹配你指定的顺序
  private static final String[] HEADERS = {"area", "conNo", "version", "fqr", "sp_user", "spTime"};

  /**
   * 核心方法：生成Excel Workbook
   * @param dataList 数据列表，Map的key支持表头字段（下划线/驼峰均可）
   * @return 生成好的Excel Workbook对象
   */
  public static Workbook generateExcel(List<Map<String, Object>> dataList) {
    // 1. 创建工作簿和工作表
    Workbook workbook = new XSSFWorkbook();
    Sheet sheet = workbook.createSheet("业务数据");

    // 2. 表头样式：加粗、居中对齐
    CellStyle headStyle = workbook.createCellStyle();
    headStyle.setAlignment(HorizontalAlignment.CENTER);
    headStyle.setVerticalAlignment(VerticalAlignment.CENTER);
    Font headFont = workbook.createFont();
    headFont.setBold(true);
    headFont.setFontHeightInPoints((short) 12);
    headStyle.setFont(headFont);

    // 3. 数据行样式：垂直居中
    CellStyle contentStyle = workbook.createCellStyle();
    contentStyle.setVerticalAlignment(VerticalAlignment.CENTER);

    // 4. 写入表头行
    Row headRow = sheet.createRow(0);
    for (int i = 0; i < HEADERS.length; i++) {
      Cell cell = headRow.createCell(i);
      cell.setCellValue(HEADERS[i]);
      cell.setCellStyle(headStyle);
    }

    // 5. 写入数据行
    if (dataList != null && !dataList.isEmpty()) {
      for (int i = 0; i < dataList.size(); i++) {
        Row dataRow = sheet.createRow(i + 1);
        Map<String, Object> rowMap = dataList.get(i);
        // 按表头顺序取值写入
        for (int j = 0; j < HEADERS.length; j++) {
          String headerKey = HEADERS[j];
          // 兼容驼峰key（sp_user/spUser都能匹配）
          Object cellValue = getValueFromMap(rowMap, headerKey);
          Cell cell = dataRow.createCell(j);
          // 自动适配数据类型
          if (cellValue instanceof String) {
            cell.setCellValue((String) cellValue);
          } else if (cellValue instanceof Integer) {
            cell.setCellValue((Integer) cellValue);
          } else if (cellValue instanceof Number) {
            cell.setCellValue(((Number) cellValue).doubleValue());
          } else if (cellValue != null) {
            cell.setCellValue(cellValue.toString());
          }
          cell.setCellStyle(contentStyle);
        }
      }
    }

    // 6. 自动列宽，避免内容截断
    for (int i = 0; i < HEADERS.length; i++) {
      sheet.autoSizeColumn(i);
    }

    return workbook;
  }

  /**
   * 辅助方法：从Map中取值，兼容下划线/驼峰key
   */
  private static Object getValueFromMap(Map<String, Object> map, String underlineKey) {
    if (map == null) return null;
    // 先按下划线key取
    if (map.containsKey(underlineKey)) {
      return map.get(underlineKey);
    }
    // 再按驼峰key取（sp_user → spUser）
    String camelKey = underlineKey.replaceAll("_([a-z])", "$1".toUpperCase());
    return map.get(camelKey);
  }

  // 测试运行
  public static void main(String[] args) {
    // 1. 构造示例数据（完全匹配你提供的格式）
    List<Map<String, Object>> dataList = new java.util.ArrayList<>();
    Map<String, Object> rowMap = new java.util.HashMap<>();
    rowMap.put("area", "蒙阴区");
    rowMap.put("conNo", "20260807009");
    rowMap.put("version", 2);
    rowMap.put("fqr", "牛中华");
    rowMap.put("sp_user", "邱丽");
    rowMap.put("spTime", "0.03");
    dataList.add(rowMap);

    // 2. 生成Excel Workbook
    Workbook workbook = generateExcel(dataList);

    // 3. 示例：输出到本地文件（你可自行改为输出流、上传OSS等）
    try (FileOutputStream fos = new FileOutputStream("D:/业务数据导出.xlsx")) {
      workbook.write(fos);
      System.out.println("Excel文件已生成，路径：D:/业务数据导出.xlsx");
    } catch (Exception e) {
      e.printStackTrace();
    }
  }
}
