package com.zhl.oa.mapper;

import com.zhl.oa.model.SdGgxx;

public interface SdGgxxMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdGgxx record);

    int insertSelective(SdGgxx record);

    SdGgxx selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdGgxx record);

    int updateByPrimaryKey(SdGgxx record);
}