package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSurrender;

public interface SdSurrenderMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSurrender record);

    int insertSelective(SdSurrender record);

    SdSurrender selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSurrender record);

    int updateByPrimaryKey(SdSurrender record);
}