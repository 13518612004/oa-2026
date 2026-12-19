package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.Kuin;

/**
 * 入库.
 * 
 * <pre>
 * 历史纪录：
 * 2019年4月13日 张龙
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
public interface KuinMapperCustom {

	/**
	 * <pre>
	 * 2019年4月13日 zhangl
	 * 	根据日期字符串（yyyyMMdd）查询系统中最大入库编号
	 * </pre>
	 * 
	 * @param currentDateStr
	 * @return
	 */
	String selectMaxRkbh(String currentDateStr);
	
	/**
	 * <pre>
	 * 2019年4月14日 zhangl
	 * 	新增入库
	 * </pre>
	 * 
	 * @param kuin
	 * @return
	 */
	int insert(Kuin kuin);


}