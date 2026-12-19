
// ~ Package Declaration
// ==================================================

package com.zhl.oa.model;

// ~ Comments
// ==================================================

import java.util.List;

/**
 * 审批流程列表.
 * 
 * <pre>
 * 历史纪录：
 * 2019年9月18日 张龙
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
public class SdSpListCustom extends SdSpList {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	/**
	 * zhangl, 2019年9月18日 <br>
	 * 审批人员
	 */
	private String spUser;
	/**
	 * 左边带逗号
	 */
	private String leftRole;
	/**
	 * 右边带逗号
	 */
	private String rightRole;
	/**
	 * 前后带逗号
	 */
	private String boothRole;
  /**
   * 审批人员列表
   */
	private List<Gate> listGate;
	/**
	 * 审批状态
	 */
	private boolean status;
	/**
	 * 审批结束
	 */
	private boolean end;

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

	public boolean isEnd() {
		return end;
	}

	public void setEnd(boolean end) {
		this.end = end;
	}

	public boolean isStatus() {
		return status;
	}

	public void setStatus(boolean status) {
		this.status = status;
	}

	public List<Gate> getListGate() {
    return listGate;
  }

  public void setListGate(List<Gate> listGate) {
    this.listGate = listGate;
  }

  public String getLeftRole() {
		return leftRole;
	}

	public void setLeftRole(String leftRole) {
		this.leftRole = ","+leftRole;
	}

	public String getRightRole() {
		return rightRole;
	}

	public void setRightRole(String rightRole) {
		this.rightRole = rightRole + ",";
	}

	public String getBoothRole() {
		return boothRole;
	}

	public void setBoothRole(String boothRole) {
		this.boothRole = "," + boothRole + ",";
	}

	/**
	 * @return 传回 spUser。
	 */
	public String getSpUser() {

		return spUser;
	}

	/**
	 * @param spUser
	 *          要设定的 spUser。
	 */
	public void setSpUser(String spUser) {

		this.spUser = spUser;
	}

}
