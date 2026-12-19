package com.zhl.oa.mapper;

import com.zhl.oa.model.Mcostinfo;

/*
date:22-11-19
 */
public interface McostinfoMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(Mcostinfo record);

    int insertSelective(Mcostinfo record);

    Mcostinfo selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(Mcostinfo record);

    int updateByPrimaryKey(Mcostinfo record);
}