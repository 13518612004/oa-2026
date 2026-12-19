package com.zhl.oa.mapper;

import com.zhl.oa.model.SdPlanTiche;

public interface SdPlanTicheMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdPlanTiche record);

    int insertSelective(SdPlanTiche record);

    SdPlanTiche selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdPlanTiche record);

    int updateByPrimaryKey(SdPlanTiche record);
}