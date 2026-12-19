package com.zhl.oa.mapper;

import com.zhl.oa.model.SdVisit;

public interface SdVisitMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(SdVisit record);

    int insertSelective(SdVisit record);

    SdVisit selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(SdVisit record);

    int updateByPrimaryKey(SdVisit record);
}