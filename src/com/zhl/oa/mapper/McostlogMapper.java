package com.zhl.oa.mapper;

import com.zhl.oa.model.Mcostlog;
import com.zhl.oa.model.McostlogKey;

public interface McostlogMapper {
    int deleteByPrimaryKey(McostlogKey key);

    int insert(Mcostlog record);

    int insertSelective(Mcostlog record);

    Mcostlog selectByPrimaryKey(McostlogKey key);

    int updateByPrimaryKeySelective(Mcostlog record);

    int updateByPrimaryKey(Mcostlog record);
}