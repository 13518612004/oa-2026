package com.zhl.oa.mapper;

import com.zhl.oa.model.Tel;

public interface TelMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(Tel record);

    int insertSelective(Tel record);

    Tel selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(Tel record);

    int updateByPrimaryKey(Tel record);
}