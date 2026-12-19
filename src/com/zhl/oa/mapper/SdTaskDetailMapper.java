package com.zhl.oa.mapper;

import com.zhl.oa.model.SdTaskDetail;

public interface SdTaskDetailMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdTaskDetail record);

    int insertSelective(SdTaskDetail record);

    SdTaskDetail selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTaskDetail record);

    int updateByPrimaryKey(SdTaskDetail record);
}