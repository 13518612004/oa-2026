package com.zhl.oa.mapper;

import com.zhl.oa.model.SdTcyy;

public interface SdTcyyMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdTcyy record);

    int insertSelective(SdTcyy record);

    SdTcyy selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTcyy record);

    int updateByPrimaryKey(SdTcyy record);
}