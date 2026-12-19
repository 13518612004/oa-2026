package com.zhl.oa.mapper;

import com.zhl.oa.model.SdContractDisSp;

public interface SdContractDisSpMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdContractDisSp record);

    int insertSelective(SdContractDisSp record);

    SdContractDisSp selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdContractDisSp record);

    int updateByPrimaryKey(SdContractDisSp record);

}