package com.zhl.oa.mapper;

import com.zhl.oa.model.SdQualityDetail;

public interface SdQualityDetailMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdQualityDetail record);

    int insertSelective(SdQualityDetail record);

    SdQualityDetail selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdQualityDetail record);

    int updateByPrimaryKey(SdQualityDetail record);
}