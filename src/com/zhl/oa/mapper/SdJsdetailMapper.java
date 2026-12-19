package com.zhl.oa.mapper;

import com.zhl.oa.model.SdJsdetail;

public interface SdJsdetailMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdJsdetail record);

    int insertSelective(SdJsdetail record);

    SdJsdetail selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdJsdetail record);

    int updateByPrimaryKey(SdJsdetail record);
}