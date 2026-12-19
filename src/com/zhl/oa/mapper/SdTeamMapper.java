package com.zhl.oa.mapper;

import com.zhl.oa.model.SdTeam;

public interface SdTeamMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SdTeam record);

    int insertSelective(SdTeam record);

    SdTeam selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTeam record);

    int updateByPrimaryKey(SdTeam record);
}