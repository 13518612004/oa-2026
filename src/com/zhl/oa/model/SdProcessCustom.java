package com.zhl.oa.model;

import java.util.Date;

/**
 * SdProcessCustom
 * 
 * @author zhangl
 * 
 * @date 2019-03-23
 */
public class SdProcessCustom extends SdProcess {
   
	/**
	 * 登记日期
	 */
	private Date recordDate;

	public Date getRecordDate() {
		return recordDate;
	}

	public void setRecordDate(Date recordDate) {
		this.recordDate = recordDate;
	}

}