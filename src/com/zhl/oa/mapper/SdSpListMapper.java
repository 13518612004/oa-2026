package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSpList;

public interface SdSpListMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSpList record);

    int insertSelective(SdSpList record);

    SdSpList selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSpList record);

    int updateByPrimaryKey(SdSpList record);
}