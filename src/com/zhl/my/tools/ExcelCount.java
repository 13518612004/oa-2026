package com.zhl.my.tools;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class ExcelCount {
	
	/**
	 * 写文件
	 * 
	 * @param content
	 */
	public void writeFile(String content) {

		try {
			SimpleDateFormat dateFormat = new SimpleDateFormat("yyyMMdd-hhmmss");
			String currentDateTime = dateFormat.format(new Date());
			BufferedWriter writer = new BufferedWriter(new FileWriter(new File("G:/excelCount-" + currentDateTime + ".txt"), true));
			writer.write("\r\n" + content);
			writer.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	/**
	 * @param args
	 * @throws IOException 
	 */
	public static void main(String[] args) throws IOException {
		
		String content = "";
		
//		for (int i = 2; i <= 100; i++) {
//			
//			System.out.println("=IF(SUMIF([售后组.xls]数据表1!P2:[售后组.xls]数据表1!P5000,B" + i + ",[售后组.xls]数据表1!W2:[售后组.xls]数据表1!W5000)=0,\"\","
//					+ "SUMIF([售后组.xls]数据表1!P2:[售后组.xls]数据表1!P5000,B" + i + ",[售后组.xls]数据表1!W2:[售后组.xls]数据表1!W5000))\t");
//			
//			//System.out.println("=SUMPRODUCT((入库!E3:入库!E5000=A" + i + ")*(入库!I3:入库!I5000))");
//			//content += "=SUMPRODUCT((入库!E3:入库!E5000=A" + i + ")*(入库!I3:入库!I5000))\r\n";
//		}
//		
		//ExcelCount count = new ExcelCount();
		//count.writeFile(content);
		// =SUMPRODUCT((入库!E391:入库!E5142=A2387)*(入库!I391:入库!I5142))
		// =SUMIF(入库!E3:入库!E5000,A2387,入库!I3:入库!I5000)
		
		for (int i = 0; i < 2785; i++) {
			
			content += "=SUMIF(入库!E3:入库!E5000,A" + (4+i) + ",入库!I3:入库!I5000)\r\n";
		}		
		
		
		BufferedWriter writer = new BufferedWriter(new FileWriter(new File("G:/Excel公式.txt"), true));
		writer.write(content);
		writer.close();
		
		
	}
	
	
	
}
