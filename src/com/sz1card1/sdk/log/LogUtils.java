package com.sz1card1.sdk.log;


//打印工具类
public class LogUtils {
	public static boolean logFlag = true;
	
	
	public static void printLog(String log){
		if(logFlag){
			System.out.println(log);
		}
	}

}
