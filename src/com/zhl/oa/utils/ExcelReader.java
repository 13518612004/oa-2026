
// ~ Package Declaration
// ==================================================

package com.zhl.oa.utils;

import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.ss.usermodel.CellType;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;

// ~ Comments
// ==================================================

/**
 * TODO: 填入Class说明.
 * 
 * <pre>
 * 历史纪录：
 * 2019年5月1日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author
 * 
 *         <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 *         </pre>
 * 
 * @version $Rev$
 *
 *          <p/>
 *          $Id$
 *
 */
public class ExcelReader {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

//*************xlsx文件读取函数************************
	// excel_name为文件名，arg为需要查询的列号
	// 返回二维字符串数组
	@SuppressWarnings({ "resource", "unused" })
	public static ArrayList<ArrayList<String>> xlsx_reader(String excel_url, int... args) throws IOException {

		// 读取xlsx文件
		XSSFWorkbook xssfWorkbook = null;
		// 寻找目录读取文件
		File excelFile = new File(excel_url);
		InputStream is = new FileInputStream(excelFile);
		xssfWorkbook = new XSSFWorkbook(is);

		if (xssfWorkbook == null) {
			System.out.println("未读取到内容,请检查路径！");
			return null;
		}

		ArrayList<ArrayList<String>> ans = new ArrayList<ArrayList<String>>();
		// 遍历xlsx中的sheet
//		for (int numSheet = 0; numSheet < xssfWorkbook.getNumberOfSheets(); numSheet++) {
		for (int numSheet = 0; numSheet < xssfWorkbook.getNumberOfSheets(); numSheet++) {
			XSSFSheet xssfSheet = xssfWorkbook.getSheetAt(numSheet);
			if (xssfSheet == null) {
				continue;
			}
			// 对于每个sheet，读取其中的每一行
			for (int rowNum = 0; rowNum <= xssfSheet.getLastRowNum(); rowNum++) {
				XSSFRow xssfRow = xssfSheet.getRow(rowNum);
				if (xssfRow == null)
					continue;
				ArrayList<String> curarr = new ArrayList<String>();
//				args = xssfRow.getPhysicalNumberOfCells();
//				System.out.println("aaaa:"+args.length);

				// 若列为空，则查询所有 230206add
				if (args.length == 0) {
					args = getCols(xssfRow.getPhysicalNumberOfCells());
				}

//				System.out.println("aaaa2:"+xssfRow.getPhysicalNumberOfCells());
				for (int columnNum = 0; columnNum < args.length; columnNum++) {
					XSSFCell cell = xssfRow.getCell(args[columnNum]);
					curarr.add(Trim_str(getValue(cell)));
				}
				ans.add(curarr);
			}
		}
		return ans;
	}

	// 判断后缀为xlsx的excel文件的数据类
	@SuppressWarnings("static-access")
	private static String getValue(XSSFCell xssfRow) {

		if (xssfRow == null) {
			return "---";
		}
		if (xssfRow.getCellType() == CellType.BOOLEAN) {
			return String.valueOf(xssfRow.getBooleanCellValue());
		}
		else if (xssfRow.getCellType() == CellType.NUMERIC) {
			double cur = xssfRow.getNumericCellValue();
			long longVal = Math.round(cur);
			Object inputValue = null;
			if (Double.parseDouble(longVal + ".0") == cur)
				inputValue = longVal;
			else
				inputValue = cur;
			return String.valueOf(inputValue);
		}
		else if (xssfRow.getCellType() == CellType.BLANK || xssfRow.getCellType() == CellType.ERROR) {
			return "---";
		}
		else {
			return String.valueOf(xssfRow.getStringCellValue());
		}
	}

	// 判断后缀为xls的excel文件的数据类型
	@SuppressWarnings({ "unused", "static-access" })
	private static String getValue(HSSFCell hssfCell) {

		if (hssfCell == null) {
			return "---";
		}
		if (hssfCell.getCellType() == CellType.BOOLEAN) {
			return String.valueOf(hssfCell.getBooleanCellValue());
		}
		else if (hssfCell.getCellType() == CellType.NUMERIC) {
			double cur = hssfCell.getNumericCellValue();
			long longVal = Math.round(cur);
			Object inputValue = null;
			if (Double.parseDouble(longVal + ".0") == cur)
				inputValue = longVal;
			else
				inputValue = cur;
			return String.valueOf(inputValue);
		}
		else if (hssfCell.getCellType() == CellType.BLANK || hssfCell.getCellType() == CellType.ERROR) {
			return "---";
		}
		else {
			return String.valueOf(hssfCell.getStringCellValue());
		}
	}

	// 字符串修剪 去除所有空白符号 ， 问号 ， 中文空格
	static private String Trim_str(String str) {

		if (str == null)
			return null;
		return str.replaceAll("[\\s\\?]", "").replace("　", "");
	}

	/**
	 * 生成列索引
	 * @param maxIndex
	 * @return
	 */
	static private int[] getCols(int maxIndex) {
		int[] cols = new int[maxIndex];
    System.out.println("数组长度："+cols.length);
		for (int i = 0; i < cols.length; i++) {
			cols[i] = i;
		}

		return cols;
	}
/*
	public static void main(String[] args) throws IOException {

		ExcelReader test = new ExcelReader();
		ArrayList<ArrayList<String>> arr = test.xlsx_reader("D:\\c2.xlsx", 11, 12); // 后面的参数代表需要输出哪些列，参数个数可以任意
//		for (int i = 0; i < arr.size(); i++) {
//			ArrayList<String> row = arr.get(i);
//			for (int j = 0; j < row.size(); j++) {
//				System.out.print(row.get(j) + " ");
//			}
//			System.out.println("");
//		}
		
		for (int i = 0; i < arr.size(); i++) {
			ArrayList<String> row = arr.get(i);
//			for (int j = 0; j < row.size(); j++) {
//				System.out.print(row.get(j) + " ");
//			}
//			System.out.println("update sd_contract set area = " + row.get(1) + " where contract_no = '" + row.get(0) +"'");
//			System.out.println("update kuinlist set bz = "+row.get(1)+" where  convert(nvarchar(255),xlh)  = '"+row.get(0)+"'");
			System.out.println("update kuoutlist2 set bz = "+row.get(1)+" where  xlh  = '"+row.get(0)+"'");
		}

	}*/
}
