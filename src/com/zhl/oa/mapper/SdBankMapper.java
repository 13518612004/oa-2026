package com.zhl.oa.mapper;

import com.zhl.oa.model.SdBank;

public interface SdBankMapper {
    int insert(SdBank record);

    int insertSelective(SdBank record);
}