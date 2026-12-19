package com.zhl.oa.model;

/**
 * 工序工时费.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月23日 张龙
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
public class SdUnitPayCustom extends SdUnitPay {

	/**
	 * zhangl, 2019年7月23日 <br>
	 * 合同id
	 */
	private int conId;
	private int teamId;

	/**
	 * @return 传回 conId。
	 */
	public int getConId() {

		return conId;
	}

	/**
	 * @param conId
	 *          要设定的 conId。
	 */
	public void setConId(int conId) {

		this.conId = conId;
	}

	public int getTeamId() {
		return teamId;
	}

	public void setTeamId(int teamId) {
		this.teamId = teamId;
	}
}