package com.zhl.oa.mapper.custom;

import java.util.List;

import org.apache.ibatis.annotations.Param;

import com.zhl.oa.model.SdYwqyCustom;

/**
 * 业务区域.
 * 
 * <pre>
 * 历史纪录：
 * 2019年8月1日 张龙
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
public interface SdYwqyMapperCustom {
	
	/**
	 * <pre>
	 * 2019年8月1日 zhangl
	 * 	查询业务员所在区域
	 * </pre>
	 * 
	 * @param uid
	 * @return
	 */
	List<SdYwqyCustom> selectQy(@Param(value = "uid") int uid); // @Param(value = "uid") int uid
	
	/**
	 * <pre>
	 * 2019年12月7日 zhangl
	 * 	查询人员所在区域
	 * </pre>
	 * 
	 * @param uid
	 * @return
	 */
	List<String> selectAreaIds(Integer uid);
}