package com.zhl.oa.mapper;

import com.zhl.oa.model.SdContractDispatch;

public interface SdContractDispatchMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdContractDispatch record);

    int insertSelective(SdContractDispatch record);

    SdContractDispatch selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdContractDispatch record);

    int updateByPrimaryKey(SdContractDispatch record);
}