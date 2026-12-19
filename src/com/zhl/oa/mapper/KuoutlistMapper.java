package com.zhl.oa.mapper;

import com.zhl.oa.model.Kuoutlist;

public interface KuoutlistMapper {
    int insert(Kuoutlist record);

    int insertSelective(Kuoutlist record);
}