package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdSalesSalaryCustom;

import java.util.List;

/**
 * 销售工资核算.
 * 
 * <pre>
 * 历史纪录：
 * 2019年6月16日 张龙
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
public interface SdSalesSalaryMapperCustom {

	/**
	 * <pre>
	 * 2019年6月16日 zhangl
	 * 	根据
	 * </pre>
	 * 
	 * @return
	 */
	List<SdSalesSalaryCustom> selectByYearMonth(String yearMonth);
	
	/**
	 * <pre>
	 * 2019年6月24日 zhangl
	 * 	--根据结算年月查询核算的区域个数
	 * 	根据核算年月查看是否已经核算（20200308）
	 * </pre>
	 * 
	 * @param yearMonth 核算年月
	 * @return
	 */
	int selectCountCalc(String yearMonth);
}