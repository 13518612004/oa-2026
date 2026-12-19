package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdTaskZhou;

/**
 * 登记装轴明细.
 * 
 * <pre>
 * 历史纪录：
 * 2019年4月27日 张龙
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
public interface SdTaskZhouMapperCustom {

	/**
	 * <pre>
	 * 2019年4月27日 zhangl
	 * 	新增
	 * </pre>
	 * 
	 * @param sdTaskZhou
	 * @return
	 */
	int insert(SdTaskZhou sdTaskZhou);
}