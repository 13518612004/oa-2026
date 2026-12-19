package com.zhl.oa.mapper;

import com.zhl.oa.model.Gate;

public interface GateMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(Gate record);

    int insertSelective(Gate record);

    Gate selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(Gate record);

    int updateByPrimaryKey(Gate record);
}