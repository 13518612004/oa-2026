package com.zhl.oa.mapper;

import com.zhl.oa.model.Kuout;

public interface KuoutMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(Kuout record);

    int insertSelective(Kuout record);

    Kuout selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(Kuout record);

    int updateByPrimaryKey(Kuout record);
}