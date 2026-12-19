package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSalaryList;

public interface SdSalaryListMapper {
    int insert(SdSalaryList record);

    int insertSelective(SdSalaryList record);
}