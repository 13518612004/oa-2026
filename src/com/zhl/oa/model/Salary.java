/**
 * 
 */
package com.zhl.oa.model;

/**
 * 工资
 * 
 * @author zhangl
 *
 */
public class Salary {
	
	public static final String SD = "0";
	public static final String KY = "1";
	public static final String GR = "2";
	/**
	 * 用途途
	 */
	public static final String YT = "工资";
	public static final String HQSD = "后勤首达";
	public static final String HQKY = "后勤凯用";
	public static final String HQGR = "后勤个人";
	public static final String CJSD = "车间首达";
	public static final String CJGR = "车间个人";
	public static final String FILE_PATH = "E:\\salary\\";
	
	
	/**
	 * 上传工资信息验证字段
	 */
	/**
	 * 收款账号名称
	 */
	public static final String SKZHMC = "收款账号名称";
	/**
	 * 收款账号
	 */
	public static final String SKZH = "收款账号";
	/**
	 * 金额
	 */
	public static final String JE = "金额";
	
	/**
	 * 车间
	 */
	public static final String CJ = "车间";
	
	/**
	 * 后勤
	 */
	public static final String HQ = "后勤";

	/**
	 * 付款名称
	 */
	private String paymentName;
	/**
	 * 付款账号
	 */
	private String paymentNumber;
	/**
	 * 收款名称
	 */
	private String payeeName;
	/**
	 * 收款账号
	 */
	private String shroffNumber;
	/**
	 * 金额
	 */
	private int money;

	public int getMoney() {
		return money;
	}

	public void setMoney(int money) {
		this.money = money;
	}

	public String getPaymentName() {
		return paymentName;
	}

	public void setPaymentName(String paymentName) {
		this.paymentName = paymentName;
	}

	public String getPaymentNumber() {
		return paymentNumber;
	}

	public void setPaymentNumber(String paymentNumber) {
		this.paymentNumber = paymentNumber;
	}

	public String getPayeeName() {
		return payeeName;
	}

	public void setPayeeName(String payeeName) {
		this.payeeName = payeeName;
	}

	public String getShroffNumber() {
		return shroffNumber;
	}

	public void setShroffNumber(String shroffNumber) {
		this.shroffNumber = shroffNumber;
	}
}
