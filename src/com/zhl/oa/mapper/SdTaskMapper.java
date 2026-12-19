package com.zhl.oa.mapper;

import com.zhl.oa.model.SdTask;

public interface SdTaskMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdTask record);

    int insertSelective(SdTask record);

    SdTask selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTask record);

    int updateByPrimaryKey(SdTask record);
}