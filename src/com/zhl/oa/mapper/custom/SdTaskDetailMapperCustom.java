package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdTaskCustom;
import com.zhl.oa.model.SdTaskDetailCustom;

import java.util.List;

public interface SdTaskDetailMapperCustom {

  /**
   * 根据条件查询零工单
   * @param sdTaskCustom
   * @return
   */
  List<SdTaskDetailCustom> selectByParams(SdTaskCustom sdTaskCustom);
}
