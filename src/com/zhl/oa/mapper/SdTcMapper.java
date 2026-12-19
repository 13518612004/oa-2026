package com.zhl.oa.mapper;

import com.zhl.oa.model.SdTc;

public interface SdTcMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdTc record);

    int insertSelective(SdTc record);

    SdTc selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTc record);

    int updateByPrimaryKey(SdTc record);
}