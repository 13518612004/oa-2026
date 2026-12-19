package com.zhl.oa.mapper;

import com.zhl.oa.model.SdStModel;

public interface SdStModelMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdStModel record);

    int insertSelective(SdStModel record);

    SdStModel selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdStModel record);

    int updateByPrimaryKey(SdStModel record);
}