package com.zhl.oa.mapper;

import com.zhl.oa.model.SdRrecordPerson;

public interface SdRrecordPersonMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdRrecordPerson record);

    int insertSelective(SdRrecordPerson record);

    SdRrecordPerson selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdRrecordPerson record);

    int updateByPrimaryKey(SdRrecordPerson record);
}