package com.zhl.oa.mapper;

import com.zhl.oa.model.SdZppgd;

public interface SdZppgdMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdZppgd record);

    int insertSelective(SdZppgd record);

    SdZppgd selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdZppgd record);

    int updateByPrimaryKey(SdZppgd record);
}