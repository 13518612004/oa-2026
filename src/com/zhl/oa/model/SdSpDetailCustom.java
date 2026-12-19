
// ~ Package Declaration
// ==================================================

package com.zhl.oa.model;

// ~ Comments
// ==================================================

/**
 * 审批记录.
 * 
 * <pre>
 * 历史纪录：
 * 2019年9月19日 张龙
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
public class SdSpDetailCustom extends SdSpDetail {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	/**
	 * zhangl, 2019年11月8日 <br>
	 * 实际优惠价格
	 */
	private Double sjyh;

	/**
	 * zhangl, 2019年9月19日 <br>
	 * 下级审批信息 spLid-spUid
	 */
	private String xjsp;

	/**
	 * zhangl, 2019年10月20日 <br>
	 * 团购折算系数
	 */
	private Double tgzs;

	/**
	 * zhangl, 2019年10月21日 <br>
	 * 车型
	 */
	private Integer typeId;

	/**
	 * 合同主表价格系数
	 */
	private Double priceNum;

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================


	public Double getPriceNum() {
		return priceNum;
	}

	public void setPriceNum(Double priceNum) {
		this.priceNum = priceNum;
	}

	/**
	 * @return 传回 xjsp。
	 */
	public String getXjsp() {

		return xjsp;
	}

	/**
	 * @param xjsp
	 *          要设定的 xjsp。
	 */
	public void setXjsp(String xjsp) {

		this.xjsp = xjsp;
	}

	/**
	 * @return 传回 tgzs。
	 */
	public Double getTgzs() {

		return tgzs;
	}

	/**
	 * @param tgzs
	 *          要设定的 tgzs。
	 */
	public void setTgzs(Double tgzs) {

		this.tgzs = tgzs;
	}

	/**
	 * @return 传回 typeId。
	 */
	public Integer getTypeId() {

		return typeId;
	}

	/**
	 * @param typeId
	 *          要设定的 typeId。
	 */
	public void setTypeId(Integer typeId) {

		this.typeId = typeId;
	}

	/**
	 * @return 传回 sjyh。
	 */
	public Double getSjyh() {

		return sjyh;
	}

	/**
	 * @param sjyh
	 *          要设定的 sjyh。
	 */
	public void setSjyh(Double sjyh) {

		this.sjyh = sjyh;
	}
}
