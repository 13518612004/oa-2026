package com.zhl.oa.model;

/**
 * SdZhouCustom.
 * 
 * <pre>
 * 历史纪录：
 * 2019年4月23日 张龙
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
public class SdZhouCustom extends SdZhou {

	/**
	 * zhangl, 2019年4月23日 <br>
	 * 新车+id
	 */
	public static final String XC = "xc,id";
	/**
	 * zhangl, 2019年4月23日 <br>
	 * 旧车+id
	 */
	public static final String JC = "jc,id";

	/**
	 * zhangl, 2019年4月23日 <br>
	 * 排序字段
	 */
	private String orderBy;

	/**
	 * @return 传回 orderBy。
	 */
	public String getOrderBy() {

		return orderBy;
	}

	/**
	 * @param orderBy
	 *          要设定的 orderBy。
	 */
	public void setOrderBy(String orderBy) {

		this.orderBy = orderBy;
	}

}