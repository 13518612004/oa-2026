package com.zhl.oa.mapper;

import com.zhl.oa.model.SdProcess;

public interface SdProcessMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdProcess record);

    int insertSelective(SdProcess record);

    SdProcess selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdProcess record);

    int updateByPrimaryKey(SdProcess record);
}