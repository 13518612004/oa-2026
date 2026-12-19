package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.Sortonehy;

import java.util.List;

public interface SortonehyMapperCustom {

	/**
	 * 查询单位列表
	 * 
	 * @return
	 */
	List<Sortonehy> selectUnits();

	/**
	 * <pre>
	 * 2019年4月13日 zhangl
	 * 	根据gate2查询列表
	 * </pre>
	 * 
	 * @param gate2
	 * @return
	 */
	List<Sortonehy> selectByGate2(int gate2);
	
	/**
	 * <pre>
	 * 2019年12月6日 zhangl
	 * 	查询库存区域
	 * </pre>
	 * 
	 * @return
	 */
	List<Sortonehy> selectAreaForKucun();
	
	/**
	 * <pre>
	 * 2019年6月14日 zhangl
	 * 	根据条件查询
	 * </pre>
	 * 
	 * @param sortonehy
	 * @return List<Sortonehy>
	 */
	List<Sortonehy> selectByParam(Sortonehy sortonehy);
	
	/**
	 * <pre>
	 * 2019年11月18日 zhangl
	 * 	修改单位排序
	 * </pre>
	 * 
	 * @param id
	 * @return
	 */
	int updateGate1(int id);

	/**
	 * 根据userId查询所在部门
	 * @param ord
	 * @return
	 */
	Sortonehy selectDept(int ord);

  /**
   * 查询出库类型
   * @return
   */
	List<Sortonehy> selectOutType();

	/**
	 * 查询领料单位
	 * @return
	 */
	List<Sortonehy> selectLldw();
}