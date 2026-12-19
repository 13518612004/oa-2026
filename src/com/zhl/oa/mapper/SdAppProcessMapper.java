package com.zhl.oa.mapper;

import com.zhl.oa.model.SdAppProcess;

public interface SdAppProcessMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdAppProcess record);

    int insertSelective(SdAppProcess record);

    SdAppProcess selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdAppProcess record);

    int updateByPrimaryKey(SdAppProcess record);
}