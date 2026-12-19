package com.zhl.oa.mapper;

import com.zhl.oa.model.Sortonehy;

public interface SortonehyMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(Sortonehy record);

    int insertSelective(Sortonehy record);

    Sortonehy selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(Sortonehy record);

    int updateByPrimaryKey(Sortonehy record);
}