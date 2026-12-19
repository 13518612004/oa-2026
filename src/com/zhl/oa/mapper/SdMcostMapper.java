package com.zhl.oa.mapper;

import com.zhl.oa.model.SdMcost;

public interface SdMcostMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(SdMcost record);

    int insertSelective(SdMcost record);

    SdMcost selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(SdMcost record);

    int updateByPrimaryKey(SdMcost record);
}