package com.zhl.oa.mapper;

import com.zhl.oa.model.SdXpbz;

public interface SdXpbzMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdXpbz record);

    int insertSelective(SdXpbz record);

    SdXpbz selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdXpbz record);

    int updateByPrimaryKey(SdXpbz record);
}