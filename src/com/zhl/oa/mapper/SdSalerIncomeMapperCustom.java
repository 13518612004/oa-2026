package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSalerIncomeCustom;

import java.util.List;

public interface SdSalerIncomeMapperCustom {

  /**
   * 查询未结算的季度列表
   * @return
   */
  List<SdSalerIncomeCustom> selectQuarterDjs();

  /**
    查询待核算数据
   */
  List<SdSalerIncomeCustom> selectForJs();

  /**
   * 查询季度结算数据
   * @param yearMonth
   * @return
   */
  List<SdSalerIncomeCustom> selectJsQ(String yearMonth);

}