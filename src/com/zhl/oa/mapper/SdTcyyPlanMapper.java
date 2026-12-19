package com.zhl.oa.mapper;

import com.zhl.oa.model.SdTcyyPlan;

public interface SdTcyyPlanMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdTcyyPlan record);

    int insertSelective(SdTcyyPlan record);

    SdTcyyPlan selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTcyyPlan record);

    int updateByPrimaryKey(SdTcyyPlan record);
}