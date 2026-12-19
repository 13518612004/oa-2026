package com.zhl.oa.model;

import java.util.List;

/**
 * 销售类Custom.
 * 
 * <pre>
 * 历史纪录：
 * 2019年5月21日 张龙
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
public class SdSalesCustom extends SdSales {

  private List<String> yearMonths;

	/**
	 * 年份
	 */
	private String year;

	/**
	 * 截止提车日期
	 */
	private String jztcDate;

	/**
	 * 上个月所在的年月
	 */
	private String lastYearMonth;

	/**
	 * zhangl, 2019年5月22日 <br>
	 * 销售区域名称
	 */
	private String areaName;

	/**
	 * zhangl, 2019年5月23日 <br>
	 * 合同量
	 */
	private Double contCount;

	/**
	 * zhangl, 2019年5月23日 <br>
	 * 提车量
	 */
	private int kuoutCount;

	/**
	 * zhangl, 2019年5月23日 <br>
	 * 任务完成率
	 */
	private Double contDegree;

	/**
	 * zhangl, 2019年5月23日 <br>
	 * 提车率
	 */
	private Double kuoutDegree;

	/**
	 * zhangl, 2019年5月26日 <br>
	 * 样车数量
	 */
	private int ycCount;

	/**
	 * zhangl, 2019年5月30日 <br>
	 * 调入数量
	 */
	private int tiaoInCount;

	/**
	 * zhangl, 2019年5月30日 <br>
	 * 调出数量
	 */
	private int tiaoOutCount;

	/**
	 * zhangl, 2019年6月8日 <br>
	 * 下单量
	 */
	private int xdCount;

	/**
	 * zhangl, 2019年6月17日 <br>
	 * 截止年月
	 */
	private String endYearMonth;

	/**
	 * zhangl, 2019年6月23日 <br>
	 * 核算日期
	 */
	private String calcDate;

	/**
	 * zhangl, 2019年7月15日 <br>
	 * 结算率上限
	 */
	private int upDegree;

	/**
	 * zhangl, 2019年7月15日 <br>
	 * 结算率下限
	 */
	private int downDegree;

	private List<String> months;

	public List<String> getMonths() {
		return months;
	}

	public void setMonths(List<String> months) {
		this.months = months;
	}

	/**
	 * @return 传回 upDegree。
	 */
	public int getUpDegree() {

		return upDegree;
	}

	/**
	 * @param upDegree
	 *          要设定的 upDegree。
	 */
	public void setUpDegree(int upDegree) {

		this.upDegree = upDegree;
	}

	/**
	 * @return 传回 downDegree。
	 */
	public int getDownDegree() {

		return downDegree;
	}

	/**
	 * @param downDegree
	 *          要设定的 downDegree。
	 */
	public void setDownDegree(int downDegree) {

		this.downDegree = downDegree;
	}

	/**
	 * @return 传回 calcDate。
	 */
	public String getCalcDate() {

		return calcDate;
	}

	/**
	 * @param calcDate
	 *          要设定的 calcDate。
	 */
	public void setCalcDate(String calcDate) {

		this.calcDate = calcDate;
	}

	/**
	 * @return 传回 endYearMonth。
	 */
	public String getEndYearMonth() {

		return endYearMonth;
	}

	/**
	 * @param endYearMonth
	 *          要设定的 endYearMonth。
	 */
	public void setEndYearMonth(String endYearMonth) {

		this.endYearMonth = endYearMonth;
	}

	/**
	 * @return 传回 xdCount。
	 */
	public int getXdCount() {

		return xdCount;
	}

	/**
	 * @param xdCount
	 *          要设定的 xdCount。
	 */
	public void setXdCount(int xdCount) {

		this.xdCount = xdCount;
	}

	/**
	 * @return 传回 tiaoInCount。
	 */
	public int getTiaoInCount() {

		return tiaoInCount;
	}

	/**
	 * @param tiaoInCount
	 *          要设定的 tiaoInCount。
	 */
	public void setTiaoInCount(int tiaoInCount) {

		this.tiaoInCount = tiaoInCount;
	}

	/**
	 * @return 传回 tiaoOutCount。
	 */
	public int getTiaoOutCount() {

		return tiaoOutCount;
	}

	/**
	 * @param tiaoOutCount
	 *          要设定的 tiaoOutCount。
	 */
	public void setTiaoOutCount(int tiaoOutCount) {

		this.tiaoOutCount = tiaoOutCount;
	}

	/**
	 * @return 传回 areaName。
	 */
	public String getAreaName() {

		return areaName;
	}

	public int getYcCount() {

		return ycCount;
	}

	public void setYcCount(int ycCount) {

		this.ycCount = ycCount;
	}

	/**
	 * @param areaName
	 *          要设定的 areaName。
	 */
	public void setAreaName(String areaName) {

		this.areaName = areaName;
	}

	/**
	 * @return 传回 contCount。
	 */
	public Double getContCount() {

		return contCount;
	}

	/**
	 * @param contCount
	 *          要设定的 contCount。
	 */
	public void setContCount(Double contCount) {

		this.contCount = contCount;
	}

	/**
	 * @return 传回 kuoutCount。
	 */
	public int getKuoutCount() {

		return kuoutCount;
	}

	/**
	 * @param kuoutCount
	 *          要设定的 kuoutCount。
	 */
	public void setKuoutCount(int kuoutCount) {

		this.kuoutCount = kuoutCount;
	}

	/**
	 * @return 传回 contDegree。
	 */
	public Double getContDegree() {

		return contDegree;
	}

	/**
	 * @param contDegree
	 *          要设定的 contDegree。
	 */
	public void setContDegree(Double contDegree) {

		this.contDegree = contDegree;
	}

	/**
	 * @return 传回 kuoutDegree。
	 */
	public Double getKuoutDegree() {

		return kuoutDegree;
	}

	/**
	 * @param kuoutDegree
	 *          要设定的 kuoutDegree。
	 */
	public void setKuoutDegree(Double kuoutDegree) {

		this.kuoutDegree = kuoutDegree;
	}

  public String getLastYearMonth() {
    return lastYearMonth;
  }

  public void setLastYearMonth(String lastYearMonth) {
    this.lastYearMonth = lastYearMonth;
  }

	public String getJztcDate() {
		return jztcDate;
	}

	public void setJztcDate(String jztcDate) {
		this.jztcDate = jztcDate;
	}

	public String getYear() {
		return year;
	}

	public void setYear(String year) {
		this.year = year;
	}

  public List<String> getYearMonths() {
    return yearMonths;
  }

  public void setYearMonths(List<String> yearMonths) {
    this.yearMonths = yearMonths;
  }
}