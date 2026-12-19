package com.zhl.oa.model;

/**
 * SdOptionCustom.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月30日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author 
 * <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 * </pre>
 * @version $Rev$
 *
 * <p/> $Id$
 *
 */
public class SdOptionCustom extends SdOption {

	/**
	 * zhangl, 2019年7月30日 <br> 
	 * 合同模板id
	 */
	private int hid;

	
	/**
	 * @return 传回 hid。
	 */
	public int getHid() {
	
		return hid;
	}

	
	/**
	 * @param hid 要设定的 hid。
	 */
	public void setHid(int hid) {
	
		this.hid = hid;
	}
}