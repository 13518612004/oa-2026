package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSalerIncome;

public interface SdSalerIncomeMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSalerIncome record);

    int insertSelective(SdSalerIncome record);

    SdSalerIncome selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSalerIncome record);

    int updateByPrimaryKey(SdSalerIncome record);
}