
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service;

// ~ Comments
// ==================================================

import com.zhl.oa.model.*;
import com.zhl.oa.utils.BaseResult;

import java.util.List;
import java.util.Map;

/**
 * 合同类.
 *
 * <pre>
 * 历史纪录：
 * 2019年7月25日 张龙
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
public interface PostSaleService {

  // ~ Static Fields
  // ==================================================

  // ~ Methods
  // ==================================================

  /**
   * <pre>
   * 2021年8月19日 zhangl
   * 	查询车型、车厢颜色、大梁颜色
   * </pre>
   *
   * @return
   */
  Map<String, List<SdOptionCustom>> queryOptionsForWX();

  /**
   * 新增修理
   * @param postSaleCustom
   * @return
   */
  BaseResult createXL(SdPostSaleCustom postSaleCustom);

  /**
   * 根据条件查询修理列表
   * @param sdPostSaleCustom
   * @return
   */
  List<SdPostSaleCustom> queryXL(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 查询修理明细
   * @param sdPostSaleCustom
   * @return
   */
  Map<String, Object> queryXLDetail(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 审批修理
   * @param psLogCustom
   * @return
   */
  BaseResult updateXlSp(SdPsLogCustom psLogCustom);

  /**
   * 查询待变更内容
   * @param postSaleCustom
   * @return
   */
  Map<String, Object> queryForUpdate(SdPostSaleCustom postSaleCustom);

  /**
   * 变更修理
   * @param postSaleCustom
   * @return
   */
  BaseResult updateXL(SdPostSaleCustom postSaleCustom);

  /**
   * 查询修理审批记录
   * @param sdPsLog
   * @return
   */
  List<SdPsLog> quereyPsLog(SdPsLogCustom sdPsLog);

  /**
   * 修改修理状态
   * @param sdPostSaleCustom
   * @return
   */
  BaseResult updateStatus(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 根据合同号查询出库信息
   * @param contractNo
   * @return
   */
  String queryKuout(String contractNo);

  /**
   * 查询修理之前版本
   * @param psId
   * @return
   */
  List<Map<String, Object>> queryPsOldVer(int psId);


  /**
   * 新建售后派工单
   * @param sdShpgd
   * @return
   */
  BaseResult createShPgd(SdShpgd sdShpgd);

  /**
   * 查询售后派工单
   * @param postId
   * @return
   */
  SdShpgdCustom queryShPgd(int postId);

  /**
   * 售后派工单变更
   * @param sdShpgd
   * @return
   */
  BaseResult updatePgd(SdShpgdCustom sdShpgd);

}
