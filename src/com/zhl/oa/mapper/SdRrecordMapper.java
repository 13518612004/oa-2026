package com.zhl.oa.mapper;

import com.zhl.oa.model.SdRrecord;

public interface SdRrecordMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdRrecord record);

    int insertSelective(SdRrecord record);

    SdRrecord selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdRrecord record);

    int updateByPrimaryKey(SdRrecord record);
}