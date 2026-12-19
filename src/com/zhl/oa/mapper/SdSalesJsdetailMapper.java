package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSalesJsdetail;

public interface SdSalesJsdetailMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSalesJsdetail record);

    int insertSelective(SdSalesJsdetail record);

    SdSalesJsdetail selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSalesJsdetail record);

    int updateByPrimaryKey(SdSalesJsdetail record);
}