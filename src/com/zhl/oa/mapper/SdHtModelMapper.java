package com.zhl.oa.mapper;

import com.zhl.oa.model.SdHtModel;

public interface SdHtModelMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdHtModel record);

    int insertSelective(SdHtModel record);

    SdHtModel selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdHtModel record);

    int updateByPrimaryKey(SdHtModel record);
}