package com.zhl.oa.mapper;

import com.zhl.oa.model.SdPsLog;

public interface SdPsLogMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdPsLog record);

    int insertSelective(SdPsLog record);

    SdPsLog selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdPsLog record);

    int updateByPrimaryKey(SdPsLog record);
}