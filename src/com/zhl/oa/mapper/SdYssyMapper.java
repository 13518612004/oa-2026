package com.zhl.oa.mapper;

import com.zhl.oa.model.SdYssy;

public interface SdYssyMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdYssy record);

    int insertSelective(SdYssy record);

    SdYssy selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdYssy record);

    int updateByPrimaryKey(SdYssy record);
}