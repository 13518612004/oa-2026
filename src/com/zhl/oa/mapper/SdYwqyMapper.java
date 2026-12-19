package com.zhl.oa.mapper;

import com.zhl.oa.model.SdYwqy;

public interface SdYwqyMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdYwqy record);

    int insertSelective(SdYwqy record);

    SdYwqy selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdYwqy record);

    int updateByPrimaryKey(SdYwqy record);
}