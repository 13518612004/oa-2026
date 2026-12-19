package com.zhl.oa.mapper;

import com.zhl.oa.model.SdYssyList;

public interface SdYssyListMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdYssyList record);

    int insertSelective(SdYssyList record);

    SdYssyList selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdYssyList record);

    int updateByPrimaryKey(SdYssyList record);
}