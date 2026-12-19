package com.zhl.oa.mapper;

import com.zhl.oa.model.SdTaskZhou;

public interface SdTaskZhouMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdTaskZhou record);

    int insertSelective(SdTaskZhou record);

    SdTaskZhou selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTaskZhou record);

    int updateByPrimaryKey(SdTaskZhou record);
}