package com.zhl.oa.mapper;

import com.zhl.oa.model.SdContract;

public interface SdContractMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdContract record);

    int insertSelective(SdContract record);

    SdContract selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdContract record);

    int updateByPrimaryKey(SdContract record);
}