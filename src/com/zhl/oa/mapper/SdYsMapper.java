package com.zhl.oa.mapper;

import com.zhl.oa.model.SdYs;

public interface SdYsMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdYs record);

    int insertSelective(SdYs record);

    SdYs selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdYs record);

    int updateByPrimaryKey(SdYs record);
}