package com.zhl.oa.mapper;

import com.zhl.oa.model.SdContractList;

public interface SdContractListMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdContractList record);

    int insertSelective(SdContractList record);

    SdContractList selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdContractList record);

    int updateByPrimaryKey(SdContractList record);
}