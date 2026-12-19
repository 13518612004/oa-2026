package com.zhl.oa.mapper;

import com.zhl.oa.model.SdRoles;

public interface SdRolesMapper {
    int deleteByPrimaryKey(Integer uid);

    int insert(SdRoles record);

    int insertSelective(SdRoles record);

    SdRoles selectByPrimaryKey(Integer uid);

    int updateByPrimaryKeySelective(SdRoles record);

    int updateByPrimaryKey(SdRoles record);
}