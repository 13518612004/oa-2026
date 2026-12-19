package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSalesSalary;

public interface SdSalesSalaryMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSalesSalary record);

    int insertSelective(SdSalesSalary record);

    SdSalesSalary selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSalesSalary record);

    int updateByPrimaryKey(SdSalesSalary record);
}