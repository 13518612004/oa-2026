package com.zhl.oa.mapper;

import com.zhl.oa.model.SdZhou;

public interface SdZhouMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdZhou record);

    int insertSelective(SdZhou record);

    SdZhou selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdZhou record);

    int updateByPrimaryKey(SdZhou record);
}