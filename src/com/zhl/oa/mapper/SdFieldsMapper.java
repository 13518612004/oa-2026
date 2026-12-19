package com.zhl.oa.mapper;

import com.zhl.oa.model.SdFields;

public interface SdFieldsMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdFields record);

    int insertSelective(SdFields record);

    SdFields selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdFields record);

    int updateByPrimaryKey(SdFields record);
}