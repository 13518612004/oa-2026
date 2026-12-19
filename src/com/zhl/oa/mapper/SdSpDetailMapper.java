package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSpDetail;

public interface SdSpDetailMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSpDetail record);

    int insertSelective(SdSpDetail record);

    SdSpDetail selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSpDetail record);

    int updateByPrimaryKey(SdSpDetail record);
}