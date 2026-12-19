package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSales;

public interface SdSalesMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSales record);

    int insertSelective(SdSales record);

    SdSales selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSales record);

    int updateByPrimaryKey(SdSales record);
}