package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdProcessCustom;

import java.util.List;

/**
 * 工序custom
 * 
 * @author zhangl
 * @date 2019-03-23
 *
 */
public interface SdProcessMapperCustom {

	/**
	 * 根据车型查询工序名称
	 * 
	 * @param typeId
	 * @return
	 */
	List<SdProcessCustom> selectByCarType(Integer typeId);

	/**
	 * 查询可统计产量的工序列表
	 * @return
	 */
	List<SdProcessCustom> selectForMcost();

}