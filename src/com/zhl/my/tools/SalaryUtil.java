package com.zhl.my.tools;

import com.zhl.oa.utils.LogUtil;

/**
 * @author zhangl
 *2019-01-13
 *
 */
public class SalaryUtil {

	/**
	 * 生成卡信息
	 */
	public static void generateCardNum() {
		
		String str = "";
		for (int i = 0; i < 997; i++) {
			
			str += "=INDIRECT(\"个人信息!C\"&SUMPRODUCT((个人信息!C2:个人信息!D1000=C" + (i+3) + ")*ROW(个人信息!C2:个人信息!D1000)))\n";
		}
		
		LogUtil.debug(str);
	}
	
	/**
	 * 生成工资数据
	 */
	public static void generateSalary() {
		
		String str = "";
		for (int i = 0; i < 997; i++) {
			
			str += "=INDIRECT(\"工资信息!B\"&SUMPRODUCT((工资信息!A2:工资信息!B1000=C" + (i+3) + ")*ROW(工资信息!A2:工资信息!B1000)))\n";
		}
		
		LogUtil.debug(str);
	}
	
	
	public static void main(String[] args) {
		//SalaryUtil.generateCardNum();
		SalaryUtil.generateSalary();
	}
}
