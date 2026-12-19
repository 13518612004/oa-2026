package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.SdSalaryList;

public interface SdSalaryListMapperCustom {

	 /**
	  * 根据工资id查询明细
	 * @param parentId
	 * @return
	 */
	List<SdSalaryList> selectByParentId(Integer parentId);
	
	/**
	 * 新增
	 * @param liSalaryListSd
	 * @return
	 */
	int insert(SdSalaryList liSalaryListSd);
}
