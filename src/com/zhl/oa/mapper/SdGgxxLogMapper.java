package com.zhl.oa.mapper;

import com.zhl.oa.model.SdGgxxLog;

public interface SdGgxxLogMapper {
    int deleteByPrimaryKey(Long id);

    int insert(SdGgxxLog record);

    int insertSelective(SdGgxxLog record);

    SdGgxxLog selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(SdGgxxLog record);

    int updateByPrimaryKey(SdGgxxLog record);
}