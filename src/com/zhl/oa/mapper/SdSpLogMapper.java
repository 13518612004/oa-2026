package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSpLog;

public interface SdSpLogMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSpLog record);

    int insertSelective(SdSpLog record);

    SdSpLog selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSpLog record);

    int updateByPrimaryKey(SdSpLog record);
}