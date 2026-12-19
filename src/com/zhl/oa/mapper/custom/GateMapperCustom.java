package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.Gate;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface GateMapperCustom {

	 /**
	  * 根据登录账号查询用户信息
	 * @param username
	 * @return
	 */
	Gate selectByUserName(String username);
	
	/**
	 * <pre>
	 * 2019年9月19日 zhangl
	 * 	根据ids查询用户信息列表
	 * </pre>
	 * 
	 * @param ids
	 * @return
	 */
	List<Gate> selectByIds(@Param("ids") String ids);

	/**
	 * 根据ids查询用户ord, name
	 * @param ids
	 * @return
	 */
	List<Gate> selectSortByIds(@Param("ids") String ids);

	/**
	 * 查询销售人员
	 * @return
	 */
	List<Gate> selectSaleUsers();

	/**
	 * 修改登录信息
	 * @param gate
	 * @return
	 */
	int updateLoginfo(Gate gate);
}
