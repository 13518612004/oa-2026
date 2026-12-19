package com.zhl.oa.mapper;

import com.zhl.oa.model.Ku;

public interface KuMapper {
    int insert(Ku record);

    int insertSelective(Ku record);

    Ku selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(Ku record);

    int updateByPrimaryKey(Ku record);
}