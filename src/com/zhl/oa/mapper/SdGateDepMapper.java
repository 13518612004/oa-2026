package com.zhl.oa.mapper;

import com.zhl.oa.model.SdGateDep;

public interface SdGateDepMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(SdGateDep record);

    int insertSelective(SdGateDep record);

    SdGateDep selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(SdGateDep record);

    int updateByPrimaryKey(SdGateDep record);
}