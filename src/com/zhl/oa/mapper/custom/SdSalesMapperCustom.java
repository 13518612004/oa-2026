package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdSales;
import com.zhl.oa.model.SdSalesCustom;

import java.util.HashMap;
import java.util.List;

/**
 * 销售类查询.
 *
 * <pre>
 * 历史纪录：
 * 2019年5月21日 张龙
 * 	新建档案
 * </pre>
 *
 * @author <pre>
 * SD
 * 	张龙
 * PG
 * 	张龙
 * UT
 *
 * MA
 * </pre>
 * @version $Rev$
 * <p>
 * <p/> $Id$
 */
public interface SdSalesMapperCustom {

//  /**
//   * <pre>
//   * 2019年5月21日 zhangl
//   * 	新增
//   * </pre>
//   *
//   * @param sdSales
//   * @return
//   */
////  int insert(SdSales sdSales);

  /**
   * 根据id查询
   * @param id
   * @return
   */
  SdSales selectById(int id);

  /**
   * <pre>
   * 2019年5月21日 zhangl
   * 	根据区域和任务量查询是否重复
   * </pre>
   *
   * @param sdSales
   * @return
   */
  int checkExist(SdSales sdSales);

  /**
   * <pre>
   * 2019年5月22日 zhangl
   * 	根据条件查询
   * </pre>
   *
   * @param sdSalesCustom
   * @return
   */
  List<SdSalesCustom> selectSalesCustom(SdSalesCustom sdSalesCustom);

//    int insertSelective(SdSales record);
//
//    SdSales selectByPrimaryKey(Integer id);
//
//    int updateByPrimaryKeySelective(SdSales record);
//
//    int updateByPrimaryKey(SdSales record);


  /**
   * <pre>
   * 2019年6月24日 zhangl
   * 	TODO: 填入方法说明
   * </pre>
   */
  List<SdSalesCustom> selectCalcDetail(SdSalesCustom salesCustom);

  /**
   * 查询月度任务量
   * @param yearMonth
   * @return
   */
  Double selectMonthlyTask(String yearMonth);

  /**
   * 查询销售任务明细
   * 230401
   * @param salesCustom
   * @return
   */
  List<SdSalesCustom> selectTaskDetails(SdSalesCustom salesCustom);

  /**
   * 查询未完全提车完毕销售任务
   * @param salesCustom
   * @return
   */
  List<SdSalesCustom> selectTcUnComplete(SdSalesCustom salesCustom);

  /**
   * 查询完成量和提车量（单车半台）
   * 20230401
   * @param salesCustom
   * @return
   */
  List<Double> selectWcAndTc(SdSalesCustom salesCustom);

  /**
   *
   * @param salesCustom
   * @return
   */
  List<SdSalesCustom> selectMonthlyJs(SdSalesCustom salesCustom);

  /**
   * 查询区域季度，应核算月份和提车完成数量
   * @param salesCustom
   * @return
   */
  HashMap selectQuarterTcInfo(SdSalesCustom salesCustom);

  /**
   * 根据条件查询未结算的月度任务
   * @param salesCustom
   * @return
   */
  List<SdSalesCustom> selectUnJsInfo(SdSalesCustom salesCustom);

  /**
   * 根据区域查询季度任务完成及提车数据
   * @param salesCustom
   * @return
   */
  HashMap selectQuarterTask(SdSalesCustom salesCustom);
}