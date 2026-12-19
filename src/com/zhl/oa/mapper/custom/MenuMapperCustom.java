package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.Menu;

public interface MenuMapperCustom {
   
	/**
	 * 查询所有产品分类
	 * @return
	 */
	List<Menu> selectAll();
}