package com.zhl.oa.mapper;

import com.zhl.oa.model.SdCarType;

public interface SdCarTypeMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdCarType record);

    int insertSelective(SdCarType record);

    SdCarType selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdCarType record);

    int updateByPrimaryKey(SdCarType record);
}