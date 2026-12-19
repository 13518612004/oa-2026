package com.zhl.oa.mapper;

import com.zhl.oa.model.SdContractBg;

public interface SdContractBgMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdContractBg record);

    int insertSelective(SdContractBg record);

    SdContractBg selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdContractBg record);

    int updateByPrimaryKey(SdContractBg record);
}