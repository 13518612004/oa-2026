package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.SdZhou;
import com.zhl.oa.model.SdZhouCustom;

/**
 * 装轴.
 * 
 * <pre>
 * 历史纪录：
 * 2019年4月23日 张龙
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
public interface SdZhouMapperCustom {

	/**
	 * <pre>
	 * 2019年4月24日 zhangl
	 * 	根据条件查询
	 * </pre>
	 * 
	 * @param zhouCustom
	 * @return
	 */
	List<SdZhou> selectByParam(SdZhouCustom zhouCustom);

}