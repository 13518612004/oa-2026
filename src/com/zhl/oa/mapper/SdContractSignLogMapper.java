package com.zhl.oa.mapper;

import com.zhl.oa.model.SdContractSignLog;

public interface SdContractSignLogMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdContractSignLog record);

    int insertSelective(SdContractSignLog record);

    SdContractSignLog selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdContractSignLog record);

    int updateByPrimaryKey(SdContractSignLog record);
}