package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdRrecordPersonCustom;

import java.util.List;

/**
 * 个人备案Mapper
 */
public interface SdRrecordPersonMapperCustom {

  /**
   * 根据备案id查询
   *
   * @param sdRrecordPersonCustom
   * @return
   */
  List<SdRrecordPersonCustom> selectByRrecordId(SdRrecordPersonCustom sdRrecordPersonCustom);

  /**
   * 根据备案id和个人姓名查询个人返利
   * @param rrecordPersonCustom
   * @return
   */
  SdRrecordPersonCustom selectMoney(SdRrecordPersonCustom rrecordPersonCustom);
}