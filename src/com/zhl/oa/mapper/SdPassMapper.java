package com.zhl.oa.mapper;

import com.zhl.oa.model.SdPass;

public interface SdPassMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(SdPass record);

    int insertSelective(SdPass record);

    SdPass selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(SdPass record);

    int updateByPrimaryKey(SdPass record);
}