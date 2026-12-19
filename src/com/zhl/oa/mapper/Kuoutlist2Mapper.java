package com.zhl.oa.mapper;

import com.zhl.oa.model.Kuoutlist2;

public interface Kuoutlist2Mapper {
    int deleteByPrimaryKey(Integer id);

    int insert(Kuoutlist2 record);

    int insertSelective(Kuoutlist2 record);

    Kuoutlist2 selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(Kuoutlist2 record);

    int updateByPrimaryKey(Kuoutlist2 record);
}