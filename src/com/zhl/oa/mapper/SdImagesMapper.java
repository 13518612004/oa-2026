package com.zhl.oa.mapper;

import com.zhl.oa.model.SdImages;

public interface SdImagesMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdImages record);

    int insertSelective(SdImages record);

    SdImages selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdImages record);

    int updateByPrimaryKey(SdImages record);
}