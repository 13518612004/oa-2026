package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSwitch;

public interface SdSwitchMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdSwitch record);

    int insertSelective(SdSwitch record);

    SdSwitch selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSwitch record);

    int updateByPrimaryKey(SdSwitch record);
}