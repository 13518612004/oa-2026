package com.zhl.oa.mapper;

import com.zhl.oa.model.SdUnitPay;

public interface SdUnitPayMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdUnitPay record);

    int insertSelective(SdUnitPay record);

    SdUnitPay selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdUnitPay record);

    int updateByPrimaryKey(SdUnitPay record);
}