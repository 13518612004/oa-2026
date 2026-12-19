package com.zhl.oa.mapper;

import com.zhl.oa.model.Kuin;

public interface KuinMapper {
  int insert(Kuin record);

  int insertSelective(Kuin record);
}