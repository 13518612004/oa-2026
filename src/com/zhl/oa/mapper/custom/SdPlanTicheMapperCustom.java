package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdPlanTicheCustom;

import java.util.List;

public interface SdPlanTicheMapperCustom {

  /**
   * 根据条件查询提车计划列表
   * @param planTicheCustom
   * @return
   */
  List<SdPlanTicheCustom> selectTicheList(SdPlanTicheCustom planTicheCustom);

  /**
   * 根据id查询提车计划信息
   * @param id
   * @return
   */
  SdPlanTicheCustom selectById(Integer id);
}
