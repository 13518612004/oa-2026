package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSp;

public interface SdSpMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSp record);

    int insertSelective(SdSp record);

    SdSp selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSp record);

    int updateByPrimaryKey(SdSp record);
}