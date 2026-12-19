/**
 * 
 */
package com.zhl.oa.utils;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

/**
 * DateUtil
 * 
 * @author 张龙<br>
 * @date 2019-03-05
 */
public class DateUtil {

	private static final String SHORT_YEAR = "yy";
	private static final String YEAR_MONTH = "yyyy-MM";
	private static final String YEAR_MONTH_CN = "yyyy年MM月";
	private static final String YEAR_MONTH_DAY_CN = "yyyy年MM月dd日";
	private static final String MONTH_DAY = "MM-dd";
	private static final String SHORT_YEAR_MONTH = "yyMM";
	private static final String DATE = "yyyy-MM-dd";
	private static final String DATE_U = "yyyyMMdd";
	private static final String TIMEM = "HH:mm:ss";
	private static final String DATE_TIMEM = "yyyy-MM-dd HH:mm";
	private static final String DATE_TIME = "yyyy-MM-dd HH:mm:ss";
	private static final String DATE_TIMES = "yyyy-MM-dd HH:mm:ss:SSS";

	/**
	 * yy
	 * 
	 * @return
	 */
	public static String formatShortYear() {

		return (new SimpleDateFormat(SHORT_YEAR)).format(new Date());
	}

	/**
	 * yyyy-MM
	 * 
	 * @return
	 */
	public static String formatYearMonth() {
		return (new SimpleDateFormat(YEAR_MONTH)).format(new Date());
	}

	/**
	 * MM-dd
	 * @return
	 */
	public static String formatMonthDay(Date date) {
		return (new SimpleDateFormat(MONTH_DAY)).format(date);
	}

	/**
	 * yyyy年MM月
	 * @return
	 */
	public static String formatYearMonthZ() {
		return (new SimpleDateFormat(YEAR_MONTH_CN)).format(new Date());
	}

	/**
	 * yyyy年MM月dd日
	 * @return
	 */
	public static String formatDateZ() {
		return (new SimpleDateFormat(YEAR_MONTH_DAY_CN)).format(new Date());
	}

	/**
	 * yyyy-MM
	 * 
	 * @return
	 */
	public static String formatYearMonth(Date date) {
		return (new SimpleDateFormat(YEAR_MONTH)).format(date);
	}
	
	/**
	 * yyyy-MM-dd
	 * 
	 * @return 日期字符串yyyy-MM-dd
	 */
	public static String formatDate() {

		return (new SimpleDateFormat(DATE)).format(new Date());
	}
	
	/**
	 * yyyy-MM-dd
	 * 
	 * @return 日期字符串
	 */
	public static String formatDate(Date date) {

		return (new SimpleDateFormat(DATE)).format(date);
	}
	
	/**
	 * <pre>
	 * 2019年4月13日 zhangl
	 * 	根据当前日期获取年月日字符串
	 * </pre>
	 * 
	 * @return yyyyMMdd
	 */
	public static String formatDateUnPattern() {

		return (new SimpleDateFormat(DATE_U)).format(new Date());
	}
	
	/**
	 * <pre>
	 * 2019年4月13日 zhangl
	 * 	日期转化为年月日字符串
	 * </pre>
	 * 
	 * @return yyyyMMdd
	 */
	public static String formatDateUnPattern(Date date) {

		return (new SimpleDateFormat(DATE_U)).format(date);
	}
	
	/**
	 * <pre>
	 * 2019年4月14日 zhangl
	 * 	日期转化为年月不带格式年月yyMM
	 * </pre>
	 * 
	 * @param date
	 * @return yyMM
	 */
	public static String formatShortYearMonth(Date date) {

		return (new SimpleDateFormat(SHORT_YEAR_MONTH)).format(date);
	}
	
	/**
	 * <pre>
	 * 2019年4月14日 zhangl
	 * 	yyyy-MM-dd字符串转Date
	 * </pre>
	 * 
	 * @param dateStr
	 * @return
	 */
	public static Date parseDate(String dateStr) {
		try {
			return (new SimpleDateFormat(DATE)).parse(dateStr);
		} catch (ParseException e) {
			e.printStackTrace();
		}
		return null;
	}

	/**
	 * 时间带毫秒转日期
	 * @param dateStr
	 * @return
	 */
	public static Date parseDateSs(String dateStr) {
		try {
			return (new SimpleDateFormat("yyyy-MM-dd HH:mm:ss:SSS")).parse(dateStr);
		} catch (ParseException e) {
			e.printStackTrace();
		}
		return null;
	}

	/**
	 * 获取毫秒时间字符
	 * @return
	 */
	public static String formatDateSs() {
		return (new SimpleDateFormat("yyyy-MM-dd HH:mm:ss:SSS")).format(new Date());
	}

	public static void main(String[] args) {
    getLastMonthInQuarter();
	}

	/**
	 * 根据当前日期返回季度字符串
	 * @return
	 */
	public static String getLastMonthInQuarter(){
		Calendar c = Calendar.getInstance();
		int month = c.get(Calendar.MONTH);
    System.out.println(month);
		return null;
	}

	/**
	 * <pre>
	 * 2019年7月24日 zhangl
	 * 	yyyy-MM-dd HH:mm:ss（字符串）
	 * </pre>
	 * 
	 * @return
	 */
	public static String formatDateTime() {
		return (new SimpleDateFormat(DATE_TIME)).format(new Date());
	}

	/**
	 * <pre>
	 * 220920 zhangl
	 * 	yyyy-MM-dd HH:mm:ss（字符串）
	 * </pre>
	 *
	 * @return
	 */
	public static Date parseDateTime(String dateTime) {

		try {
			return (new SimpleDateFormat(DATE_TIME)).parse(dateTime);
		} catch (ParseException e) {
			e.printStackTrace();
		}
		return null;
	}

	/**
	 * <pre>
	 * 2019年7月24日 zhangl
	 * 	yyyy-MM-dd HH:mm（字符串）
	 * </pre>
	 *
	 * @return
	 */
	public static String formatDateTimeM() {
		return (new SimpleDateFormat(DATE_TIMEM)).format(new Date());
	}

	/**
	 * <pre>
	 * 2022年9月20日 zhangl
	 * 	HH:mm:ss（字符串）
	 * </pre>
	 *
	 * @return
	 */
	public static String formatTime() {
		return (new SimpleDateFormat(TIMEM)).format(new Date());
	}

	/**
	 * <pre>
	 * 2022年5月19日 zhangl
	 * 	yyyy-MM-dd HH:mm:sss（字符串）
	 * </pre>
	 *
	 * @return
	 */
	public static String formatDateTimes() {
		return (new SimpleDateFormat(DATE_TIMES)).format(new Date());
	}

  /**
   * <pre>
   * 2022年5月19日 zhangl
   * 	yyyy-MM-dd HH:mm:sss（字符串）
   * </pre>
   *
   * @return
   */
  public static String formatDateTimes(Date date) {
    return (new SimpleDateFormat(DATE_TIMES)).format(new Date());
  }
	
	/**
	 * <pre>
	 * 2019年7月24日 zhangl
	 * 	yyyy-MM-dd HH:mm:ss（字符串）
	 * </pre>
	 * 
	 * @return
	 */
	public static String formatDateTime(Date date) {
		return (new SimpleDateFormat(DATE_TIME)).format(date);
	}


}
