package com.zhl.oa.utils;

import org.apache.commons.lang3.StringUtils;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;

import java.io.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Sql {

	public static void getSql() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data.xls"));
		@SuppressWarnings("resource")
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);

		String sql = "insert into sd_unit_pay (type_id,process_id,unit_pay,create_uid,create_date) values";
		for (int i = 1; i <= 10; i++) {

			showSql(sheet, sql, i);
		}
	}

	public static void showSql(HSSFSheet sheet, String sql, int process) {

		for (int i = 2; i <= sheet.getLastRowNum(); i++) {

//			HSSFRow row = sheet.getRow(i);
//			String typeId = ExcelUtil.getValue(row.getCell(1));
////			String typeName = ExcelUtil.getValue(row.getCell(2));
//			String pay = ExcelUtil.getValue(row.getCell(process + 2));
//			if ("0.0".equals(pay)) {
//
//				continue;
//			}

//			LogUtil.debug("typeId:"+typeId);
//			LogUtil.debug("typeName:"+typeName);
//			LogUtil.debug("pay:"+pay);
//			sql += "("+((int)(Float.parseFloat(typeId)))+","+process+","+pay+",63,""+ DateUtil.formatDate()+""),\n";
		}

		int a = sql.lastIndexOf(",");

		LogUtil.debug("\n" + sql.substring(0, a) + "\nGO");

	}

	public static void getVlookup() {

		String lookup = "";
		for (int i = 0; i < 40; i++) {

			lookup += "=VLOOKUP(N" + (i + 2) + "&O" + (i + 2) + ",IF({1,0},A2:A40&J2:J40,C2:C40),2,0)\n";
		}
		LogUtil.debug(lookup);
	}

	public static void getSqlzhou() {

		for (int i = 1; i <= 27; i++) {

//			System.out.println("insert into sd_unit_pay ( type_id,process_id,unit_pay,del,create_uid,create_date) values (" + i+ ", 14, 0, 1, 63,"2019-05-03 8:17:00")");
		}
	}

	public static void sql() {

		String[] sql = {

			
			"1904-27-1",
			"1904-30-3",
			"1904-30-4",
			"1904-30-5",
			"1904-30-6",
			"1904-30-7",
			"1904-23-5"

		};

		System.out.println(sql.length);
		for (int i = 0; i < sql.length; i++) {
			String[] a = sql[i].split("-");
			String d = a[1];
			if (d.length() == 1) {
				d = "0" + d;
			}
			String ym = a[0] + "-" + d;
			System.out.println(ym);
//			System.out.println("update product set order1 = "090"+ (2017+i) +"" where ord ="+sql[i]); 
		}
	}

	public static void sql2() {

		ExcelReader reader = new ExcelReader();
		try {
			ArrayList<ArrayList<String>> list = reader.xlsx_reader("F:\\xls\\test.xlsx", 0, 1);
			System.out.println(list.size());

			for (int i = 0; i < list.size(); i++) {
				ArrayList<String> array = list.get(i);
//				System.out.println(array.get(0));
//				System.out.println(array.get(1));
				String price = array.get(1).trim();
//				String sql = "update kuinlist set price1= ""+price+"",  price2  = ""+price+"", money1 = "+price+", money2 = "+price+" "
//						+ "where ord = "+array.get(0)+" and price1 = "1905" and price2 = "1905"";

//				String sql = "update ku set price1 = "+price+",money1 ="+price+" where price1 = 1905 and ord ="+array.get(0);
				String sql = "update kuoutlist2 set price1 = "
						+ price
						+ ",money1 ="
						+ price
						+ " where price1 = 1905 and ord ="
						+ array.get(0);
				System.out.println(sql);
			}

//			ArrayList<String> array = list.get(1);
//			for (String string : array) {
//				System.out.println(">>"+string);
//			}

//			System.out.println((ArrayList<String>()list.size()).size());
		}
		catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public static void sql3() {

		String[] sql = {
			"1807-2-2",
			"1809-13-3",
			"1812-20-1",
			"1809-10-3",
			"1901-31-13",
			"1902-14-2",
			"1902-14-8",
			"1808-26-1",
			"1809-24-1",
			"1811-1-1",
			"无号-",
			"1902-14-3",
			"1902-14-14",
			"1902-14-15",
			"1901-19-2",
			"1807-18-1",
			"1812-18-8",
			"1812-18-10",
			"1812-18-9",
			"1812-18-7"

		};
		String s = "insert into sd_contract ( contract_no,status, kuin, del, remark) values ";
		for (String str : sql) {
//			s += " ('"+str+"',3,1,2,"后期数据补充"), \n";
		}
		System.out.println(s);
	}

	public static void sql4() {

		String[] a = new String[] {
			"富华-13T*1840*自调臂",
			"富华-13T*1840*手调臂",
			"富华-13T*1840*ABS*自调臂",
			"富华-13T*1840*ABS*手调臂",
			"富华-13T*1840*加长丝*自调臂",
			"富华-13T*1840*加长丝*手调臂",
			"富华-13T*1840*加长丝*ABS*自调臂",
			"富华-13T*1840*加长丝*ABS*手调臂",
			"BPW-13T*1820*自调臂",
			"BPW-13T*1820*手调臂",
			"BPW-13T*1820*ABS*自调臂",
			"BPW-13T*1820*ABS*手调臂",
			"BPW-13T*1820*加长丝*自调臂",
			"BPW-13T*1820*加长丝*手调臂",
			"BPW-13T*1820*ABS*加长丝*自调臂",
			"BPW-13T*1820*ABS*加长丝*手调臂",
			"BPW-10T*1820*手调臂",
			"山地-13T*1840*自调臂*轻量化",
			"山地-13T*1840*手调臂*轻量化",
			"山地-13T*1840*自调臂*加长丝*轻量化",
			"山地-13T*1840*ABS*手调臂",
			"山地-13T*1840*ABS*手调臂*轻量化",
			"山地-13T*1840*ABS*自调臂*加长丝*轻量化"
//			铝门",
//			铝门+网式",
//			"",
//			铝门",
//			铝门+网式",
//			铝门（2个门）",
//			"铝门（2个门）+网式",
//			"",
//			"+网式",
//			"（2个门）",
//			"（2个门）+网式",			
//			"",
//			"",
//			"2600网式"
		};

		String sql = "insert into sd_option (fid, pname, sort) values \n";

		for (int i = 0; i < a.length; i++) {
			sql += "(23, '" + a[i] + "', " + (i + 1) * 2 + "),\n";
		}

		System.out.println(sql);
	}

	/**
	 * <pre>
	 * 2019年9月8日 zhangl
	 * 	财务入库成本
	 * </pre>
	 * 
	 */
	public static void sql5() {

		String ords = "5690";
		String price = "46119.44";

		// 查询待调价
		String tz = "select * from kuinlist where price1 = 1909 and  ord in ("
				+ ords
				+ ")\r\n"
				+ "select * from ku where price1 = 1909 and  ord in ("
				+ ords
				+ ")\r\n"
				+ "select * from kuoutlist2 where price1 = 1909 and  ord in ("
				+ ords
				+ ")\r\n"
				+ "go";
		// 验证调价结果
		String yz = "select id, ord, price1, price2, money1, money2, zdy4 ,* from kuinlist where "
				+ " convert (nvarchar, dateadd, 23) >='2019-09-01' and convert (nvarchar, dateadd, 23) <='2019-09-30' and ord in("
				+ ords
				+ ") \r\n"
				+ "select id, ord,price1, money1,* from ku where  convert (nvarchar, daterk, 23) >='2019-09-01' "
				+ " and convert (nvarchar, daterk, 23) <='2019-09-30' and ord in ("
				+ ords
				+ ") \r\n"
				+ "select id, ord, price1,money1,zdy4,* from kuoutlist2 where ord in ("
				+ ords
				+ ") "
				+ " and zdy4= '成本价(20191011)' \r\n"
				+ "go";
		// 修改成本价
		String update = "update kuinlist set price1 = "
				+ price
				+ ", price2 = "
				+ price
				+ ", money1 = "
				+ price
				+ ", money2 = "
				+ price
				+ ", zdy4= '成本价(20191011)' where price1 = 1909 and  ord in ("
				+ ords
				+ ") \r\n"
				+ "update ku set price1 = "
				+ price
				+ ", money1 = "
				+ price
				+ " where price1 = 1909 and  ord in ("
				+ ords
				+ ")\r\n"
				+ "update kuoutlist2 set price1 ="
				+ price
				+ " , money1 ="
				+ price
				+ ", zdy4= '成本价(20191011)' where price1 = 1909 and ord in ("
				+ ords
				+ ") \r\n"
				+ "go";

		System.out.println(tz);
		System.out.println(update);
		System.out.println(yz);
	}

	public static void sql6() {

		String p = "";

		for (int i = 1; i <= 29; i++) {
			p += "<result column=\"n" + i + "\" property=\"n" + i + "\" jdbcType=\"NVARCHAR\" />\n";
		}
		System.out.println(p);
	}

	/**
	 * <pre>
	 * 2019年10月30日 zhangl
	 * 	修改合同号格式
	 * </pre>
	 * 
	 * @throws IOException
	 */
	public static void getSql2() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data\\kuoutlist2.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int count = 0;
		String sqls = "";

		String table = "kuoutlist2";
		for (int i = 0; i <= sheet.getLastRowNum(); i++) {

			HSSFRow row = sheet.getRow(i);
			String id = ExcelUtil.getValue(row.getCell(0));
			String oldNo = ExcelUtil.getValue(row.getCell(1));
			String[] conts = oldNo.split("-");
			if (conts.length == 3) {

				String newNo = "20" + conts[0] + StringUtils.leftPad(conts[1], 2, "0") + StringUtils.leftPad(conts[2], 3, "0");

				String sql = "update " + table + " set xlh = '" + newNo + "' where id = " + id.substring(0, id.length() - 2);
				// System.out.println(sql);

				sqls += sql + "\r\n";
			}
			count++;
		}
		System.out.println(sqls);
		FileOutputStream fos = new FileOutputStream(new File("d:\\data\\kuoutlist2_sql.txt"));// new FileInputStream(new
																																													// File("d:\\data\\cont_sql.txt"));
		fos.write(sqls.getBytes());
		fos.close();
		System.out.println("getLastRowNum：" + sheet.getLastRowNum() + " 总行数：" + count);
	}

	public static void getSql3() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data\\hth.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int count = 0;
		String newNo = "";

		String table = "kuoutlist2";
		for (int i = 0; i <= sheet.getLastRowNum(); i++) {

			HSSFRow row = sheet.getRow(i);
//			String id = ExcelUtil.getValue(row.getCell(0));
			String oldNo = ExcelUtil.getValue(row.getCell(0));
			String[] conts = oldNo.split("-");
			if (conts.length == 3) {

				newNo = "20" + conts[0] + StringUtils.leftPad(conts[1], 2, "0") + StringUtils.leftPad(conts[2], 3, "0");
				// newNo += newNo + "\r\n";
//				String sql = "update " + table + " set xlh = '" + newNo + "' where id = " + id.substring(0, id.length()-2);
				System.out.println(newNo);

//				sqls += sql + "\r\n";
			}
			count++;
		}
		System.out.println(newNo);
		FileOutputStream fos = new FileOutputStream(new File("d:\\data\\kuoutlist2_sql.txt"));// new FileInputStream(new
																																													// File("d:\\data\\cont_sql.txt"));
		fos.write(newNo.getBytes());
		fos.close();
		System.out.println("getLastRowNum：" + sheet.getLastRowNum() + " 总行数：" + count);
	}

	public static void getSql4() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data\\xghth.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int count = 0;
		String sqls = "";

//		String table = "sd_contract";
		for (int i = 0; i <= sheet.getLastRowNum(); i++) {

			HSSFRow row = sheet.getRow(i);
			String newNo = ExcelUtil.getValue(row.getCell(0));
			String oldNo = ExcelUtil.getValue(row.getCell(1));

			String sql = "update sd_contract set sysbz= '原系统生成号:"
					+ oldNo
					+ ",原手动生成号:"
					+ newNo
					+ "' , contract_no = '"
					+ newNo
					+ "' where contract_no = '"
					+ oldNo
					+ "' \r\n";
			sqls += sql;
			count++;
		}
		System.out.println(sqls);
		FileOutputStream fos = new FileOutputStream(new File("d:\\data\\xghth_sql.txt"));// new FileInputStream(new
																																											// File("d:\\data\\cont_sql.txt"));
		fos.write(sqls.getBytes());
		fos.close();
		System.out.println("getLastRowNum：" + sheet.getLastRowNum() + " 总行数：" + count);
	}

	public static void getSql5() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data\\lqj.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int count = 0;
		String sqls = "";

//		String table = "kuoutlist2";
		for (int i = 0; i <= sheet.getLastRowNum(); i++) {

			HSSFRow row = sheet.getRow(i);
//			String id = ExcelUtil.getValue(row.getCell(0));
			String oldNo = ExcelUtil.getValue(row.getCell(0));
			String[] conts = oldNo.split("-");
			if (conts.length == 3) {

				String newNo = "20" + conts[0] + StringUtils.leftPad(conts[1], 2, "0") + StringUtils.leftPad(conts[2], 3, "0");

//				String sql = "update " + table + " set xlh = '" + newNo + "' where id = " + id.substring(0, id.length() - 2);
				// System.out.println(sql);

				sqls += newNo + "\r\n";
			}
			count++;
		}
		System.out.println(sqls);
		FileOutputStream fos = new FileOutputStream(new File("d:\\data\\lqj.txt"));// new FileInputStream(new
																																								// File("d:\\data\\cont_sql.txt"));
		fos.write(sqls.getBytes());
		fos.close();
		System.out.println("getLastRowNum：" + sheet.getLastRowNum() + " 总行数：" + count);
	}

	public static void getSql10YueChengben() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data\\10月成本.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int count = 0;
		String sqls = "";

		String table = "kuinlist";
		for (int i = 0; i <= sheet.getLastRowNum(); i++) {

			HSSFRow row = sheet.getRow(i);
			String ord = ExcelUtil.getValue(row.getCell(0));
			String price = ExcelUtil.getValue(row.getCell(3));

//			String sql = "update kuinlist set price1 = "+price+", price2 = "+price+", money1 = "+price+", money2 = "+price+" where ord = "+ord+" and price1 = 1910";
//			String sql = "update ku set price1 = "+price+",money1 ="+price+" , alt2 = 'ord="+ord+" price="+price+"' where ord = "+ord+" and price1 = 1910";
//			String sql = "update kuoutlist2 set price1 = \"+price+\",price2= ,money1 = ,money2 = ,zdy4 =  where ord = and price1 = 1910";
			StringBuilder sb = new StringBuilder("update kuoutlist2 set price1 = ")
				.append(price)
					.append(" ,price2= ")
					.append(price)
					.append(" ,money1= ")
					.append(price)
					.append(" ,zdy4= '1910'")
					.append(" where ord = ")
					.append(ord)
					.append(" and price1 = 1910");

			sqls += sb + "\r\n";
			count++;
		}
		System.out.println(sqls);
//		FileOutputStream fos = new FileOutputStream(new File("d:\\data\\lqj.txt"));// new FileInputStream(new
//																																													// File("d:\\data\\cont_sql.txt"));
//		fos.write(sqls.getBytes());
//		fos.close();
		System.out.println("getLastRowNum：" + sheet.getLastRowNum() + " 总行数：" + count);
	}

	/**
	 * <pre>
	 * 2019年11月18日 zhangl
	 * 	最新工序
	 * </pre>
	 * 
	 * @throws IOException
	 */
	public static void gx() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data\\工序.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int count = 0;
		String sqls = "";

		String table = "sd_contract";
		for (int i = 0; i <= sheet.getLastRowNum(); i++) {

			HSSFRow row = sheet.getRow(i);
			String id = ExcelUtil.getValue(row.getCell(0));
			String oldNo = ExcelUtil.getValue(row.getCell(1));
			String[] conts = oldNo.split(",");

			String newNo = conts[conts.length - 1];

			String sql = "update " + table + " set process = " + newNo + " ,process_ids = '"+oldNo+"'  where id = " + id;
			System.out.println(sql);

			sqls += newNo + "\r\n";
		}
		count++;

//		System.out.println(sqls);
//		FileOutputStream fos = new FileOutputStream(new File("d:\\data\\lqj.txt"));// new FileInputStream(new
//																																								// File("d:\\data\\cont_sql.txt"));
//		fos.write(sqls.getBytes());
//		fos.close();
		System.out.println("getLastRowNum：" + sheet.getLastRowNum() + " 总行数：" + count);
	}

	
	public static void dj() {
		
		String[] ids = new String[] {
			"1092",
			"1095",
			"1070",
			"1062",
			"1221"
			};   
		   
		System.out.println("insert into sd_task (contract_id,process_id, money,status,remark,del) values ");
		for (int i=0;i<ids.length;i++) {
			 
			System.out.println("("+ids[i]+",13,0,4,'方便生产登记，[面漆]模拟补齐数据<20191200>',1),");
		}  
	}

	/**
	 * 新合同号
	 * @throws IOException
	 */
	public static void hth() throws IOException {
		
		FileInputStream fis = new FileInputStream(new File("d:\\data\\xhth.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int count = 0;
		String sqls = "";

		for (int i = 0; i <= sheet.getLastRowNum(); i++) {

			HSSFRow row = sheet.getRow(i);
//			String id = ExcelUtil.getValue(row.getCell(0));
			String oldNo = ExcelUtil.getValue(row.getCell(0));
			String[] conts = oldNo.split("-");
			if (conts.length == 3) {

				String newNo = "20" + conts[0] + StringUtils.leftPad(conts[1], 2, "0") + StringUtils.leftPad(conts[2], 3, "0");

//				String sql = "update " + table + " set xlh = '" + newNo + "' where id = " + id.substring(0, id.length() - 2);
				// System.out.println(sql);

//				sqls += newNo + "\r\n";
				System.out.println(newNo);
			}
			else {
				System.out.println(oldNo);
			}
		}
	}
	
	/**
	 * <pre>
	 * 2019年12月9日 zhangl
	 * 	入库成本
	 * </pre>
	 * @throws IOException 
	 * 
	 */
	public static void Chengben() throws IOException {
		
		FileInputStream fis = new FileInputStream(new File("d:\\data\\入库成本车型表11月.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);
		int num = 0;
		int kuinTotal = 0;
		List<Map<String, String>> ordList = new ArrayList<Map<String,String>>();
		
		for (int i = 1; i <= sheet.getLastRowNum(); i++) {
			HSSFRow row = sheet.getRow(i);
			String ord = ExcelUtil.getValue(row.getCell(0));
			String typeNum = ExcelUtil.getValue(row.getCell(2));
			String money = ExcelUtil.getValue(row.getCell(3));
			// System.out.println(ord +"-" + count +"-" + money);
			
			if (checkContent(ord) && checkContent(typeNum) && checkContent(money)) {
				System.out.println(++num + "-" +ord +"-" + typeNum +"-" + money);
				kuinTotal += Integer.valueOf(typeNum);
				
				Map<String, String> prodInfo = new HashMap<String, String>();
				prodInfo.put("ord", ord);
				prodInfo.put("money", money);
				ordList.add(prodInfo);
			}
		}
		
		// 查询车型对应的数量进行对比 select  ord,count(*) from kuinlist where price1 = 1911 and sort = 4 group by price1,ord
		
		System.out.println("入库总数："+ kuinTotal);
		
		String 	oldMoney = "1911";
		
		// 循环生成sql
		for (Map<String, String> prodInfo : ordList) {
//			System.out.println("ord："+prodInfo.get("ord")+"--money："+prodInfo.get("money"));
			String price = prodInfo.get("money");
			String ord = prodInfo.get("ord");
//			String sql = "update kuinlist set price1 = "+price+", price2 = "+price+", money1 = "+price+", money2 = "+price+", sysbz = '" + oldMoney + "->" +price+ "' where ord = "+ord+" and price1 =" + oldMoney;
//			String sql = "update ku set price1 = "+price+", money1 = "+price+", sysbz = '" + oldMoney + "->" +price+ "' where ord = "+ord+" and price1 = " + oldMoney;
			String sql = "update kuoutlist2 set price1 = "+price+", money1 = " + price + ", sysbz = '" + oldMoney + "->" + price + "' where ord = "+ord+" and price1 = " + oldMoney;
			System.out.println(sql);
		}
				
		
	}
	
	private static boolean checkContent(String str) {
		return (str.trim() != "" && str.trim() != "0");
	}

	public static void wuliao() throws IOException {

		FileInputStream fis = new FileInputStream(new File("d:\\data\\物料分类.xls"));
		HSSFWorkbook workbook = new HSSFWorkbook(fis);
		HSSFSheet sheet = workbook.getSheetAt(0);

		int num = 0;
		int kuinTotal = 0;
		List<Map<String, String>> ordList = new ArrayList<Map<String, String>>();

		for (int i = 1; i <= sheet.getLastRowNum(); i++) {
			HSSFRow row = sheet.getRow(i);
			String ord = ExcelUtil.getValue(row.getCell(0));
			String typeNum = ExcelUtil.getValue(row.getCell(1));
//			String money = ExcelUtil.getValue(row.getCell(3));
			// System.out.println(ord +"-" + count +"-" + money);
//			LogUtil.debug();
			System.out.println(StringUtils.replace(typeNum, "->", "	"));
		}
	}

	public static void ysConId() {

		try {
      File file = new File("d:\\testData\\ysSql.txt");
      if (file.exists()) {
        file.delete();
      }
      file.createNewFile();
      BufferedWriter output = new BufferedWriter(new FileWriter(file));

      ArrayList<ArrayList<String>> arrayLists = ExcelReader.xlsx_reader("D:\\testData\\ysList.xlsx", 0,1,2);
      LogUtil.debug("信息条数："+arrayLists.size());
      int count = 0;

      for (int j = 1; j < arrayLists.size(); j++) {
        ArrayList detailList = arrayLists.get(j);
        String sql = "update sd_yssy_list set contract_id = %s , del = %s where id = %s \n";
        output.write(String.format(sql, detailList.get(1), detailList.get(2), detailList.get(0)));
        count++;
      }
      output.close();

      LogUtil.debug("输出条数："+count);
    } catch (IOException e) {
			e.printStackTrace();
		}
	}

	public static void main(String[] args) throws IOException {
       
//		String a = "10.0";
//		System.out.println(a.substring(0, a.length()-2));
       
//		getSql10YueChengben();
//		getVlookup();
		// getSqlzhou();
		// sql5();
		// gx();
//		dj();
	//	hth();
	//	Chengben();
//		wuliao();

    ysConId();

	}


       
}      
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       