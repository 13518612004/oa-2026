package com.zhl.oa.mapper;

import com.zhl.oa.model.SdXxt;

public interface SdXxtMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdXxt record);

    int insertSelective(SdXxt record);

    SdXxt selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdXxt record);

    int updateByPrimaryKey(SdXxt record);
}