
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service;

import com.zhl.oa.model.*;
import com.zhl.oa.utils.BaseResult;

import java.util.List;
import java.util.Map;

// ~ Comments
// ==================================================

/**
 * 销售.
 *
 * <pre>
 * 历史纪录：
 * 2019年5月20日 张龙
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
 *         </pre>
 * @version $Rev$
 * <p>
 * <p/>
 * $Id$
 */
public interface SalesService {

  // ~ Static Fields
  // ==================================================

  // ~ Methods
  // ==================================================

  /**
   * <pre>
   * 2019年5月21日 zhangl
   * 	新增任务量
   * </pre>
   *
   * @param sdSales
   * @return
   */
  String createSalesTask(SdSales sdSales);

  /**
   * <pre>
   * 2019年5月22日 zhangl
   * 	查询销售类信息
   * </pre>
   *
   * @param sdSalesCustom
   * @return
   */
  List<SdSalesCustom> getSdSalesCustom(SdSalesCustom sdSalesCustom);

  /**
   * <pre>
   * 2019年5月27日 zhangl
   * 	查询要调车的车辆信息
   * </pre>
   *
   * @param contractNo
   * @return
   */
  Map<String, Object> getContractTC(String contractNo);

  /**
   * <pre>
   * 2019年5月28日 zhangl
   * 	调车操作
   * </pre>
   *
   * @param contractCustom
   * @return 新增信息
   */
  String createTiaoche(SdContractCustom contractCustom);

  /**
   * <pre>
   * 2019年6月16日 zhangl
   * 	根据结算年月查询已结算工资
   * </pre>
   *
   * @param yearMonth
   * @return
   */
  List<SdSalesSalaryCustom> getSalesSalaries(String yearMonth);

  /**
   * <pre>
   * 2019年6月15日 zhang
   * 	计算销售提成
   * 	废弃（20230407）
   * </pre>
   *
   * @param yearMonth
   * @param userId
   */
  String createCalcSalesSalary(String yearMonth, int userId);

  /**
   * <pre>
   * 2019年6月23日 zhangl
   * 	查询提成核算明细
   * </pre>
   *
   * @param salesCustom
   * @return map
   */
  Map<String, Object> getSalesDetail(SdSalesCustom salesCustom);

  /**
   * <pre>
   * 2019年6月29日 zhangl
   * 	查询库存
   * </pre>
   *
   * @param contractCustom
   * @return
   */
  Map<String, Object> getStocks(SdContractCustom contractCustom);

  /**
   * <pre>
   * 2019年11月28日 zhangl
   * 	查询区域库存明细
   * </pre>
   *
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> getAreaKc(SdContractCustom contractCustom);

  /**
   * <pre>
   * description: 根据条件查询库存数据
   * author: zhanglong
   * date: 2020/7/24 12:01
   * </pre>
   *
   * @param stockParams 查询条件
   * @return java.util.List<com.zhl.oa.model.StockParams>
   **/
  List<StockParams> getStockByParams(StockParams stockParams);

  /**
   * 查询区域销售数据明细
   * 2021-07-22 add
   *
   * @param sdContractCustom
   * @return Map
   */
  Map<String, Object> querySalesDetail(SdContractCustom sdContractCustom);

  /**
   * 查询所有库存并分离时间段展示
   *
   * @param contractCustom
   * @return
   */
  String queryAllStock(SdContractCustom contractCustom);

  /**
   * 计算销售提成
   * 20230330
   * @param salesCustom
   * @return
   */
  BaseResult createCalcSalesSalary(SdSalesCustom salesCustom);

  /**
   * 查询结算明细
   * @param salesJsdetailCustom
   * @return
   */
  Map<String, Object> querySalesJsDetails(SdSalesJsdetailCustom salesJsdetailCustom);

  /**
   * 判断结算操作记录存在
   * @param yearMonth
   * @return
   */
  boolean isNoSalesOpLog(String yearMonth);

  /**
   * 查询季度提成
   * @param salesJsdetailCustom
   * @return
   */
  List<SdSalerIncomeCustom> querySalesJsQ(SdSalesJsdetailCustom salesJsdetailCustom);

  /**
   * 查询季度结算明细
   * @param sdSalesJsdetail
   * @return
   */
  List<SdSalesJsdetailCustom> queryJsQDetail(SdSalesJsdetailCustom sdSalesJsdetail);
}
