package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSalary;

public interface SdSalaryMapper {
    int insert(SdSalary record);

    int insertSelective(SdSalary record);
}