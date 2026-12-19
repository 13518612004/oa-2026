package com.zhl.oa.mapper;

import com.zhl.oa.model.SdPsBz;

public interface SdPsBzMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdPsBz record);

    int insertSelective(SdPsBz record);

    SdPsBz selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdPsBz record);

    int updateByPrimaryKey(SdPsBz record);
}