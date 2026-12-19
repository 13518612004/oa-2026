package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.SdSalary;
import com.zhl.oa.model.SdSalaryCustom;

public interface SdSalaryMapperCustom {

	 /**
	  * 根据年月查询
	 * @param date
	 * @return
	 */
	List<SdSalaryCustom> selectByDate(String date);
	
	/**
	 * 新增
	 * @param salarySd
	 * @return
	 */
	int insert(SdSalary salarySd);
}
