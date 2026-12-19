package com.zhl.oa.mapper;

import com.zhl.oa.model.SdShpgd;

public interface SdShpgdMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdShpgd record);

    int insertSelective(SdShpgd record);

    SdShpgd selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdShpgd record);

    int updateByPrimaryKey(SdShpgd record);
}