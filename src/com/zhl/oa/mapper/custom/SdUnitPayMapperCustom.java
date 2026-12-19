package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.SdUnitPayCustom;

public interface SdUnitPayMapperCustom {

	/**
	 * 根据车型查询工序数量
	 * 
	 * @param typeId
	 * @return
	 */
	int selectCountByCarType(Integer typeId);

	/**
	 * <pre>
	 * 2019年7月23日 zhangl
	 * 	根据合同id和五个工序（下料、龙门架制作、立柱制作、锁杆制作、蓬杆制作）id查询未登记的工序和工时费
	 * </pre>
	 * 
	 * @param conId
	 * @return
	 */
	List<SdUnitPayCustom> selectByContId(int conId);
}