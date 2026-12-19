package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdAppProcessCustom;

import java.util.List;

public interface SdAppProcessMapperCustom {

  /**
   * 根据条件查询审批顺序列表
   * @param appProcessCustom
   * @return
   */
  List<SdAppProcessCustom> selectBySpAndFun(SdAppProcessCustom appProcessCustom);

  /**
   * 根据条件查询要审批的条目
   * @param appProcessCustom
   * @return
   */
  SdAppProcessCustom selectByParam(SdAppProcessCustom appProcessCustom);
}