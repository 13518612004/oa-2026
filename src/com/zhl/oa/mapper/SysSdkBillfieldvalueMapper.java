package com.zhl.oa.mapper;

import com.zhl.oa.model.SysSdkBillfieldvalue;
import com.zhl.oa.model.SysSdkBillfieldvalueKey;

public interface SysSdkBillfieldvalueMapper {
    int deleteByPrimaryKey(SysSdkBillfieldvalueKey key);

    int insert(SysSdkBillfieldvalue record);

    int insertSelective(SysSdkBillfieldvalue record);

    SysSdkBillfieldvalue selectByPrimaryKey(SysSdkBillfieldvalueKey key);

    int updateByPrimaryKeySelective(SysSdkBillfieldvalue record);

    int updateByPrimaryKey(SysSdkBillfieldvalue record);
}