package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.PersonCustom;

/**
 * 联系人信息.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月25日 张龙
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
public interface PersonMapperCustom {
	
	/**
	 * <pre>
	 * 2019年7月25日 zhangl
	 * 	根据客户id查询联系人信息
	 * </pre>
	 * 
	 * @param customerId
	 * @return
	 */
	List<PersonCustom> selectPersons(Integer customerId);
}