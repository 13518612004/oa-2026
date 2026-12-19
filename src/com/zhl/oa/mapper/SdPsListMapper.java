package com.zhl.oa.mapper;

import com.zhl.oa.model.SdPsList;

public interface SdPsListMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdPsList record);

    int insertSelective(SdPsList record);

    SdPsList selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdPsList record);

    int updateByPrimaryKey(SdPsList record);
}