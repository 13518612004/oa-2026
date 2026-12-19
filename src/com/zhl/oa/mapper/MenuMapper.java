package com.zhl.oa.mapper;

import com.zhl.oa.model.Menu;

public interface MenuMapper {
    int insert(Menu record);

    int insertSelective(Menu record);
}