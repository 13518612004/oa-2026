package com.zhl.oa.mapper;

import com.zhl.oa.model.SdQualityModel;

public interface SdQualityModelMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdQualityModel record);

    int insertSelective(SdQualityModel record);

    SdQualityModel selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdQualityModel record);

    int updateByPrimaryKey(SdQualityModel record);
}