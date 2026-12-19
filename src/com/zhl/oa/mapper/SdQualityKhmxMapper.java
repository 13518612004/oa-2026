package com.zhl.oa.mapper;

import com.zhl.oa.model.SdQualityKhmx;

public interface SdQualityKhmxMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdQualityKhmx record);

    int insertSelective(SdQualityKhmx record);

    SdQualityKhmx selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdQualityKhmx record);

    int updateByPrimaryKey(SdQualityKhmx record);
}