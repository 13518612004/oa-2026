
// ~ Package Declaration
// ==================================================

package com.zhl.oa.model;

// ~ Comments
// ==================================================

/**
 * 联系人信息.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月25日 张龙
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
public class PersonCustom extends Person {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	/**
	 * zhangl, 2019年7月25日 <br> 
	 * 客户id
	 */
	private int customerId;

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================
	/**
	 * @return 传回 customerId。
	 */
	public int getCustomerId() {

		return customerId;
	}

	/**
	 * @param customerId
	 *          要设定的 customerId。
	 */
	public void setCustomerId(int customerId) {

		this.customerId = customerId;
	}

}
