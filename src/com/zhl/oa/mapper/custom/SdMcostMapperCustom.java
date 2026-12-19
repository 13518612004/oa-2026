package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdMcostCustom;

import java.math.BigDecimal;
import java.util.List;

public interface SdMcostMapperCustom {

  /**
   * 查询该年月对应数据的数量
   * @param yearMonth
   * @return
   */
  int selectCountByYM(String yearMonth);

  /**
   * 查询已填写月报的数据
   * @param yearMonth
   * @return
   */
  List<SdMcostCustom> selectEmptyYb(String yearMonth);

  /**
   * 查询时间段内工序领料领料成本
   * @param mcostCustom
   * @return
   */
  BigDecimal selectProcessLL(SdMcostCustom mcostCustom);

  /**
   * 查询
   * @param mcostCustom
   * @return
   */
  List<SdMcostCustom> selectProcessMcost(SdMcostCustom mcostCustom);

  /**
   * 根据年查询成本数据
   * @param year
   * @return
   */
  List<SdMcostCustom> selectMcostByYear(String year);

  /**
   * 查询当前年是否存在数据
   * @param year
   * @return
   */
  int selectCountByYear(String year);
}
