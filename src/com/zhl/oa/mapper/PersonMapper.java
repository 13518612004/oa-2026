package com.zhl.oa.mapper;

import com.zhl.oa.model.Person;

public interface PersonMapper {
    int insert(Person record);

    int insertSelective(Person record);
}