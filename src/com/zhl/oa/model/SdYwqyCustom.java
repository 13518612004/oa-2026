package com.zhl.oa.model;

/**
 * 业务员区域.
 * 
 * <pre>
 * 历史纪录：
 * 2019年8月1日 张龙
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
public class SdYwqyCustom extends SdYwqy {

	/**
	 * zhangl, 2019年8月17日 <br>
	 * 区域id-区域编号
	 */
	private String aid;

	/**
	 * zhangl, 2019年8月1日 <br>
	 * 销售区域
	 */
	private String qy;

	/**
	 * @return 传回 qy。
	 */
	public String getQy() {

		return qy;
	}

	/**
	 * @param qy
	 *          要设定的 qy。
	 */
	public void setQy(String qy) {

		this.qy = qy;
	}

	/**
	 * @return 传回 aid。
	 */
	public String getAid() {

		return aid;
	}

	/**
	 * @param aid
	 *          要设定的 aid。
	 */
	public void setAid(String aid) {

		this.aid = aid;
	}

}