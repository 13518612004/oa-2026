package com.zhl.oa.mapper;

import com.zhl.oa.model.SdDataFile;

public interface SdDataFileMapper {
    int deleteByPrimaryKey(Integer ord);

    int insert(SdDataFile record);

    int insertSelective(SdDataFile record);

    SdDataFile selectByPrimaryKey(Integer ord);

    int updateByPrimaryKeySelective(SdDataFile record);

    int updateByPrimaryKey(SdDataFile record);
}