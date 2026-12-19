package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdOptionCustom;

import java.util.List;

/**
 * 合同配置选项.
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
public interface SdOptionMapperCustom {

	/**
	 * <pre>
	 * 2019年7月30日 zhangl
	 * 	查询合同配置选项
	 * </pre>
	 * 
	 * @param optionCustom
	 * @return
	 */
	List<SdOptionCustom> selectOptions(SdOptionCustom optionCustom);

	/**
	 * 查询车型、车厢颜色、大梁颜色
	 * @return
	 */
	List<SdOptionCustom> selectOptionsForWX();
}