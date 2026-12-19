package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.SdHtModelCustom;

/**
 * 合同模板字段.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月30日 张龙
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
public interface SdHtModelMapperCustom {
   
	/**
	 * <pre>
	 * 2019年7月30日 zhangl
	 * 	根据模板id查询选项
	 * </pre>
	 * 
	 * @param hid
	 * @return
	 */
	List<SdHtModelCustom> selectByHid(int hid);
}