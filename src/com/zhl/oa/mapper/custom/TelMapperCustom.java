package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.Tel;
import com.zhl.oa.model.TelCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 客户信息.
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
public interface TelMapperCustom {
	
	/**
	 * <pre>
	 * 2019年7月25日 zhangl
	 * 	查询领用客户信息
	 * </pre>
	 * 
	 * @param uid
	 * @return
	 */
	List<TelCustom> selectCustomer(@Param(value = "uid") String uid);

	/**
	 * <pre>
	 * description: 根据客户名查询客户
	 * author: zhanglong
	 * date: 2020/5/7 11:21
	 * </pre>
	 *
	 * @param  khmc
	 * @return java.util.List<com.zhl.oa.model.Tel>
	 **/
	List<Tel> selectByName(String khmc);
}