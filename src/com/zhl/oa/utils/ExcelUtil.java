package com.zhl.oa.utils;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.Salary;
import org.apache.commons.lang3.StringUtils;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFCellStyle;
import org.apache.poi.xssf.usermodel.XSSFFont;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.*;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.*;

/**
 * ExcelUtil
 * 
 * @author 张龙
 * @date 2019-01-18
 *
 */
public class ExcelUtil {

	/**
	 * 读取Excel文件
	 * @return
	 */
	public static List<Map<String, Object>> readExcel(String[] title, String ext, InputStream inputStream) throws IOException {
    List<Map<String, Object>> list = new ArrayList<>();
    // 提示信息
    String msg = "";

	  Workbook workbook;

    workbook = readExcelFile(ext, inputStream);

    if (workbook != null) {

      //获取第一个sheet
      Sheet sheet = workbook.getSheetAt(0);

      // 获取最大行数
      int maxRow = sheet.getPhysicalNumberOfRows();
      int lastRowNum = sheet.getLastRowNum();

      LogUtil.debug("最大行数LRN："+lastRowNum);

      LogUtil.debug("最大行数："+maxRow);

      // 若总行数为零，则返回空
      if (maxRow == 0) {return list;}

      // 获取第一行
      Row row = sheet.getRow(0);

      // 获取最大列数
      int maxColnum = row.getPhysicalNumberOfCells();

      LogUtil.debug("最大行数："+maxRow + "  最大列数："+maxColnum);

      // 判断读取数据，跟预设数据列数相同
      if (maxColnum >= title.length) {

        boolean flag = true;

        // 循环行
        for (int rowNum = 1; rowNum < maxRow; rowNum++) {
          // 读取每一行
          row = sheet.getRow(rowNum);

          if (row != null) {
            Map<String, Object> map = new LinkedHashMap<>();

            // 循环列
            for (int colNum = 0; colNum < maxColnum; colNum++) {

              String myValue = getValue(row.getCell(colNum));

              // 第一列不能为空
              if (colNum == 0 && StringUtils.isEmpty(myValue)) {
                System.out.println("行列："+rowNum + ":" + colNum+"空数据数据！！！");
                flag = false;
                break;
              }
              else {
                LogUtil.debug("行列："+rowNum + ":" + colNum+ ":"+ JSONObject.toJSONString(map));
                map.put(title[colNum], myValue);
              }
            }

            if (flag) {
              LogUtil.debug("数据正常");
              list.add(map);
            }
          }
          else {
            LogUtil.debug("结束循环1");
            break;
          }

          if (!flag) {
            LogUtil.debug("结束循环2");
            break;
          }
        }
      }
      else {
        msg = "读取的列数[" + maxColnum + "]不对！";
      }
    }
    else {
      msg = "没有读取到上传数据！";
    }

    // 如果提示信息不为空，则填入信息
    if (!"".equals(msg)) {
      Map<String, Object> msgMap = new HashMap<>();
      msgMap.put("msg", msg);
			list.add(msgMap);
    }

    LogUtil.debug("返回的数据表："+JSONObject.toJSONString(list));
    return list;
	}

  /**
   * 根据文件类型和数据生成workbook
   * @param ext
   * @param inputStream
   * @return
   * @throws IOException
   */
  private static Workbook readExcelFile(String ext, InputStream inputStream) throws IOException {
    Workbook workbook;

    // 判断流是否为null
    if (inputStream == null) {
      return null;
    }
    else {

      if (".xls".equals(ext.toLowerCase())) {
        workbook = new HSSFWorkbook(inputStream);
      }
      else if (".xlsx".equals(ext.toLowerCase())) {
        workbook = new XSSFWorkbook(inputStream);
      }
      else  {
        workbook = null;
      }
    }
    return workbook;
  }

  /**
   * 值转换类型
   * @param cell
   * @return
   */
  private static String getValue(Cell cell) {

	  if (cell == null) {
	    return "";
    }
	  else if (cell.getCellType() == CellType.BOOLEAN) { // 波尔
	    return String.valueOf(cell.getBooleanCellValue()).trim();
    }
    else if (cell.getCellType() == CellType.FORMULA) { // 日期
      return String.valueOf(cell.getCellFormula()).trim();
    }
    else if (cell.getCellType() == CellType.NUMERIC) { // 数字
      double cur = cell.getNumericCellValue();
      long longVal = Math.round(cur);
      Object getValue;
      if (Double.parseDouble(longVal + ".0") == cur) {
        getValue = longVal;
      }
      else {
        getValue = cur;
      }
      return String.valueOf(getValue).trim();
    }
    else {
      return String.valueOf(cell.getStringCellValue()).trim();
    }
  }

	public static String getValue(HSSFCell hssfCell) {
		if (null != hssfCell) {

			if (hssfCell.getCellType() == CellType.BOOLEAN) {
				return String.valueOf(hssfCell.getBooleanCellValue());
			} else if (hssfCell.getCellType() == CellType.NUMERIC) {
				return String.valueOf(hssfCell.getNumericCellValue());
			} else if (hssfCell.getCellType() == CellType.FORMULA) {
				return String.valueOf(hssfCell.getCellFormula());
			} else {
				return String.valueOf(hssfCell.getStringCellValue());
			}
		} else {

			return "";
		}
	}

	/**
	 * 写xls文件
	 * 
	 * @param salaries
	 * @param fileName
	 * @return
	 * @throws IOException
	 */
	public static String writeExcel(List<Salary> salaries, String fileName) throws IOException {

		// 此处为我创建Excel路径：G：/下
		LogUtil.debug("salary.gzModelPath) >>>" + PropUtil.getString("salary.gzModelPath"));
		File file = new File(PropUtil.getString("salary.gzModelPath"));
		InputStream inputStream;

		inputStream = new FileInputStream(file);
		@SuppressWarnings("resource")
		HSSFWorkbook hssfWorkbook = new HSSFWorkbook(inputStream);
		HSSFSheet sheet = hssfWorkbook.getSheetAt(0);

		// 第一步，创建一个workbook对应一个excel文件
		// HSSFWorkbook workbook = new HSSFWorkbook();
		// // 第二部，在workbook中创建一个sheet对应excel中的sheet
		// HSSFSheet sheet = workbook.createSheet("用户表一");
		// // 第三部，在sheet表中添加表头第0行，老版本的poi对sheet的行列有限制
		// HSSFRow row = sheet.createRow(0);
		// // 第四步，创建单元格，设置表头
		// HSSFCell cell = row.createCell(0);
		// cell.setCellValue("用户名");
		// cell = row.createCell(1);
		// cell.setCellValue("密码");

		// 第五步，写入实体数据，实际应用中这些数据从数据库得到,对象封装数据，集合包对象。对象的属性值对应表的每行的值

		for (int i = 0; i < salaries.size(); i++) {
			HSSFRow row1 = sheet.createRow(i + 3);
			Salary salary = salaries.get(i);
			// 创建单元格设值
			// row1.createCell(0).setCellStyle(null);
			row1.createCell(0).setCellValue(salary.getPaymentName());
			row1.createCell(1).setCellValue(salary.getPaymentNumber());
			row1.createCell(2).setCellValue(salary.getPayeeName());
			row1.createCell(3).setCellValue(salary.getShroffNumber());
			row1.createCell(4).setCellValue(salary.getMoney());
			row1.createCell(5).setCellValue(Salary.YT);

			CellStyle cellStyle = hssfWorkbook.createCellStyle();
			cellStyle.setBorderLeft(BorderStyle.NONE);
			cellStyle.setLeftBorderColor(IndexedColors.BLACK.getIndex());
			// cellStyle.setBorderRight(BorderStyle.THIN);
			// cellStyle.setBorderTop(BorderStyle.THIN);
			// cellStyle.setBorderBottom(BorderStyle.THIN);
			row1.setRowStyle(cellStyle);
		}

		// 将文件保存到指定的位置

		SimpleDateFormat dateFormat = new SimpleDateFormat("yyyyMMddHHmmss");
		String currentDate = dateFormat.format(new Date());
		fileName += "_" + currentDate + ".xls";
		FileOutputStream fos = new FileOutputStream(PropUtil.getString("salary.outPath") + fileName);
		hssfWorkbook.write(fos);
		LogUtil.debug("写入成功");

		fos.close();
		return fileName;
	}

  /**
   * 转为字符串
   * @param obj
   * @return
   */
  public static String parseString(Object obj) {
    return obj == null ? "" : obj.toString();
  }

  /**
   * 转为整数
   * @param obj
   * @return
   */
  public static int parseInt(Object obj) {
    if (obj == null) {
      return 0;
    }
    else {
      String a = obj.toString();
      if (a.contains(".")) {
        return Integer.parseInt(a.substring(0, a.indexOf(".")));
      }
      else {
         return StringUtils.isEmpty(a) ? 0 : Integer.valueOf(a);
      }
    }
  }

  /**
   * 转为两位小数
   * @param obj
   * @return
   */
  public static Double parseDouble(Object obj) {

//    System.out.println("转数据："+obj); // || obj.toString().equals("")
    return ((obj == null || obj.toString().equals("")) ? new BigDecimal(0.00) : new BigDecimal(obj.toString()).setScale(2, BigDecimal.ROUND_HALF_UP)).doubleValue();
  }

  /**
   * 居中样式
   */
  public static XSSFCellStyle getStyleCenter(XSSFWorkbook workbook, XSSFCell cell) {
    XSSFCellStyle cellStyle = workbook.createCellStyle();
    cellStyle.cloneStyleFrom(cell.getCellStyle());
    cellStyle.setAlignment(HorizontalAlignment.CENTER);
    cellStyle.setBorderBottom(BorderStyle.THIN);
    cellStyle.setBorderTop(BorderStyle.THIN);
    cellStyle.setBorderLeft(BorderStyle.THIN);
    cellStyle.setBorderRight(BorderStyle.THIN);
    return cellStyle;
  }

  /**
   * 居左样式
   * @param workbook
   * @param cell
   * @return
   */
  public static XSSFCellStyle getStyleLeft(XSSFWorkbook workbook, XSSFCell cell) {
    XSSFCellStyle cellStyle = workbook.createCellStyle();
    cellStyle.cloneStyleFrom(cell.getCellStyle());
    cellStyle.setAlignment(HorizontalAlignment.LEFT);
    cellStyle.setBorderBottom(BorderStyle.THIN);
    cellStyle.setBorderTop(BorderStyle.THIN);
    cellStyle.setBorderLeft(BorderStyle.THIN);
    cellStyle.setBorderRight(BorderStyle.THIN);
    return cellStyle;
  }

  /**
   * 居右样式
   * @param workbook
   * @param cell
   * @return
   */
  public static XSSFCellStyle getStyleRight(XSSFWorkbook workbook, XSSFCell cell) {
    XSSFCellStyle cellStyle = workbook.createCellStyle();
    cellStyle.cloneStyleFrom(cell.getCellStyle());
    cellStyle.setAlignment(HorizontalAlignment.RIGHT);
    cellStyle.setBorderBottom(BorderStyle.THIN);
    cellStyle.setBorderTop(BorderStyle.THIN);
    cellStyle.setBorderLeft(BorderStyle.THIN);
    cellStyle.setBorderRight(BorderStyle.THIN);
    return cellStyle;
  }

  /**
   * 表头样式
   * @param workbook
   * @param cell
   * @return
   */
  public static XSSFCellStyle getStyleHeader(XSSFWorkbook workbook, XSSFCell cell) {
    XSSFCellStyle styleCenter1 = getStyleCenter(workbook, cell);
    XSSFFont font = workbook.createFont();
    font.setBold(true);
    styleCenter1.setFont(font);

    return styleCenter1;
  }

  public static void main(String[] args) {
    Object obj = "0";
    Double aaa = new BigDecimal(obj.toString()).setScale(2, BigDecimal.ROUND_HALF_UP).doubleValue();
    System.out.println("aaa:"+ aaa);

//    Object obj = "1000.00";
//    String a = obj.toString();
//    System.out.println("ha:"+a);
//    System.out.println(Integer.valueOf(a));
//    System.out.println("aa:"+ JSON.toJSONString(a.split(".")));
//
//    System.out.println(a.contains("."));
//
//    System.out.println("bb:"+a.substring(0, a.indexOf(".")));
//    System.out.println(obj.toString().split("."));
//    System.out.println(ExcelUtil.parseInt(obj));
  }
}
