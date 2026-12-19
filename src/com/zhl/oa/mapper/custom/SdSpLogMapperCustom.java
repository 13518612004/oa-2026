package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdSpLogCustom;

import java.util.List;

public interface SdSpLogMapperCustom {

  /**
   * 20210426
   * 根据备案id查询审批记录
   * @param funId
   * @return
   */
  List<SdSpLogCustom> selectSpLogByFunId(Integer funId);

}