package com.zhl.oa.mapper;

import com.zhl.oa.model.SdOption;

public interface SdOptionMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdOption record);

    int insertSelective(SdOption record);

    SdOption selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdOption record);

    int updateByPrimaryKey(SdOption record);
}