/**
 * 
 */
package com.zhl.my.tools;

import com.zhl.oa.utils.LogUtil;
import org.apache.poi.ss.usermodel.CellType;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.*;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * 读取Excel
 *
 */
public class ReadExcel {

	public static void main(String[] args) {
		ReadExcel readExcel = new ReadExcel();
		// readExcel.readExcelDemo();

		LogUtil.debug("Cell.CELL_TYPE_BOOLEAN:" + CellType.BOOLEAN);
		LogUtil.debug("Cell.CELL_TYPE_NUMERIC:" + CellType.NUMERIC);
		LogUtil.debug("Cell.CELL_TYPE_BLANK:" + CellType.BLANK);
		LogUtil.debug("Cell.CELL_TYPE_FORMULA:" + CellType.FORMULA);
		LogUtil.debug("Cell.CELL_TYPE_STRING:" + CellType.STRING);
		readExcel.readProductsFile2();

	}

	/**
	 * 读取excel文件例子
	 */
	public void readExcelDemo() {

		try {
			// 此处为我创建Excel路径：G：/下
			File file = new File("G:/safe.xlsx");
			InputStream inputStream = new FileInputStream(file);
			@SuppressWarnings("resource")
			XSSFWorkbook xssfWorkbook = new XSSFWorkbook(inputStream);

			LogUtil.debug("工作表数量：" + xssfWorkbook.getNumberOfSheets());

			// 获取每一个工作簿
			for (int numSheet = 0; numSheet < xssfWorkbook.getNumberOfSheets(); numSheet++) {

				LogUtil.debug("当前Sheet为：" + numSheet);

				XSSFSheet xssfSheet = xssfWorkbook.getSheetAt(numSheet);
				if (xssfSheet == null) {
					LogUtil.debug("当前Sheet为：" + null);
					continue;
				}

				// 获取当前工作簿的每一行
				for (int rowNum = 0; rowNum < xssfSheet.getLastRowNum(); rowNum++) {
					XSSFRow xssfRow = xssfSheet.getRow(rowNum);

					if (xssfRow != null) {

						// 读取第一列数据
						XSSFCell xssfCell = xssfRow.getCell(2);
						LogUtil.debug((rowNum + 1) + "--" + getValue(xssfCell));
					}

				}
			}
		}
		catch (FileNotFoundException e) {
			e.printStackTrace();
		}
		catch (IOException e) {
			e.printStackTrace();
		}
	}

	// 转换数据格式
	private static String getValue(XSSFCell xssfCell) {

		LogUtil.debug("xssfCell.getCellType()>>>" + xssfCell.getCellType());
//		if (xssfCell.getCellType() == Cell.CELL_TYPE_BOOLEAN) {
		if (xssfCell.getCellType() == CellType.BOOLEAN) {
			return String.valueOf(xssfCell.getBooleanCellValue());
		}
		else if (xssfCell.getCellType() == CellType.NUMERIC) {
			return String.valueOf(xssfCell.getNumericCellValue());
		}
		else if (xssfCell.getCellType() == CellType.FORMULA) {
			return String.valueOf(xssfCell.getCellFormula());
		}
		else {
			return String.valueOf(xssfCell.getStringCellValue());
		}
	}

	public void readProductsFile() {

		// 此处为我创建Excel路径：G：/下
		File file = new File("G:/safe.xlsx");
		InputStream inputStream;
		try {
			inputStream = new FileInputStream(file);
			@SuppressWarnings("resource")
			XSSFWorkbook xssfWorkbook = new XSSFWorkbook(inputStream);
			XSSFSheet xssfSheet = xssfWorkbook.getSheetAt(0);
			for (int rowNum = 1; rowNum <= xssfSheet.getLastRowNum(); rowNum++) {

				XSSFRow xssfRow = xssfSheet.getRow(rowNum);
				// XSSFCell xssfCell = xssfRow.getCell(2);
				String order1 = getValue(xssfRow.getCell(1));
				String safeNum = getValue(xssfRow.getCell(7));
				String purchaleadDays = getValue(xssfRow.getCell(8));
				purchaleadDays = purchaleadDays.split("天")[0];
				LogUtil.debug((rowNum + 1) + "-" + order1 + "-" + safeNum + "-" + purchaleadDays);

				// if ("0309050".equals(order1)) {

				LogUtil.debug(("".equals(safeNum)));

				String content = "update product set SafeNum = "
						+ (("".equals(safeNum)) ? 0 : safeNum)
						+ ", PurchaleadDays = "
						+ (("".equals(purchaleadDays)) ? 0 : purchaleadDays)
						+ " where order1 = '"
						+ order1
						+ "'\r\ngo";

				// }

				this.writeFile(content);
			}

		}
		catch (Exception e) {
			e.printStackTrace();
		}

	}

	public void readProductsFile2() {

		// 此处为我创建Excel路径：G：/下
		File file = new File("G:/safe2.xlsx");
		InputStream inputStream;
		try {
			inputStream = new FileInputStream(file);
			@SuppressWarnings("resource")
			XSSFWorkbook xssfWorkbook = new XSSFWorkbook(inputStream);
			// 读取sheet3
			XSSFSheet xssfSheet = xssfWorkbook.getSheetAt(2);

			String orders = "";

			for (int rowNum = 1; rowNum <= xssfSheet.getLastRowNum(); rowNum++) {

				XSSFRow xssfRow = xssfSheet.getRow(rowNum);
				// XSSFCell xssfCell = xssfRow.getCell(2);
				String order1 = getValue(xssfRow.getCell(1));
				//String safeNum = getValue(xssfRow.getCell(11));
				String purchaleadDays = getValue(xssfRow.getCell(8));
				purchaleadDays = purchaleadDays.split("天")[0];
				LogUtil.debug("");

				orders += "'" + order1 + "',";

				// }

				// this.writeFile(content);
			}

			LogUtil.debug("orders:" + orders);

		}
		catch (Exception e) {
			e.printStackTrace();
		}

	}

	/**
	 * 写文件
	 * 
	 * @param content
	 */
	private void writeFile(String content) {

		try {
			SimpleDateFormat dateFormat = new SimpleDateFormat("yyyMMdd-hhmmss");
			String currentDateTime = dateFormat.format(new Date());
			BufferedWriter writer = new BufferedWriter(new FileWriter(new File("G:/sql-" + currentDateTime + ".txt"), true));
			writer.write("\r\n" + content);
			writer.close();
		}
		catch (Exception e) {
			e.printStackTrace();
		}
	}

}
