package com.zhl.oa.mapper;

import com.zhl.oa.model.SdPostSale;

public interface SdPostSaleMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdPostSale record);

    int insertSelective(SdPostSale record);

    SdPostSale selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdPostSale record);

    int updateByPrimaryKey(SdPostSale record);
}