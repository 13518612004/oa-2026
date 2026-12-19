package com.zhl.oa.model;

/**
 * SdSalesSalaryCustom.
 * 
 * <pre>
 * 历史纪录：
 * 2019年6月16日 张龙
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
public class SdSalesSalaryCustom extends SdSalesSalary {

	/**
	 * zhangl, 2019年6月16日 <br>
	 * 销售
	 */
	private String areaName;

	/**
	 * zhangl, 2019年6月23日 <br>
	 * 新建人员
	 */
	private String createName;

	/**
	 * @return 传回 createName。
	 */
	public String getCreateName() {

		return createName;
	}

	/**
	 * @param createName
	 *          要设定的 createName。
	 */
	public void setCreateName(String createName) {

		this.createName = createName;
	}

	/**
	 * @return 传回 areaName。
	 */
	public String getAreaName() {

		return areaName;
	}

	/**
	 * @param areaName
	 *          要设定的 areaName。
	 */
	public void setAreaName(String areaName) {

		this.areaName = areaName;
	}

}