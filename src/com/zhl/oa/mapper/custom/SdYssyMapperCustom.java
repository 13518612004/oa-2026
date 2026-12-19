package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdYssy;
import com.zhl.oa.model.SdYssyCustom;

import java.util.List;

public interface SdYssyMapperCustom {

  /**
   * 查询待审核的预收信息
   *
   * @param yssyCustom
   * @return
   */
  List<SdYssyCustom> selectYsForAudit(SdYssyCustom yssyCustom);

  /**
   * <pre>
   * description: 根据条件查询合同预收信息
   * author: zhanglong
   * date: 2020/5/27 17:41
   * </pre>
   *
   * @param  yssyCustom
   * @return java.util.List<com.zhl.oa.model.SdYssyCustom>
   **/
  List<SdYssyCustom> selectYsForAuditDownload(SdYssyCustom yssyCustom);

  /**
   * 查询预收使用明细
   *
   * @param id
   * @return
   */
  List<SdYssyCustom> selectYssyList(Integer id);

  /**
   * <pre>
   * description: 根据合同id查询调车定金信息
   * author: zhanglong
   * date: 2020/4/22 17:39
   * </pre>
   *
   * @param  yssyCustom
   * @return com.zhl.oa.model.SdYssyCustom
   **/
  SdYssyCustom selectYssyByParams(SdYssyCustom yssyCustom);

  /**
   * <pre>
   * description: 根据调车id查询原定金使用
   * author: zhanglong
   * date: 2020/5/11 11:38
   * </pre>
   *
   * @param  switchId
   * @return com.zhl.oa.model.SdYssyCustom
   **/
  SdYssyCustom selectBySwitchId(Integer switchId);

  /**
   * <pre>
   * description: 查询已确认定金
   * author: zhanglong
   * date: 2020/5/5 10:07
   * </pre>
   *
   * @param  status
   * @return java.util.List<com.zhl.oa.model.SdYssyCustom>
   **/
  List<SdYssyCustom> selectForJZ(Integer status);

  /**
   * 根据合同id查询定金主表
   * @param contractId
   * @return
   */
  SdYssyCustom selectYssyByContract(Integer contractId);

  /**
   * 根据Id查询预收使用
   * @param id
   * @return
   */
  SdYssyCustom selectYssyById(Integer id);

  /**
   * 查询未结算的定金（含调车定金）
   * @param contractId
   * @return
   */
  SdYssyCustom selectByContForUpdate(Integer contractId);

  /**
   * 根据合同号查询定金金额和类型
   * @param contractId
   * @return
   */
  List<SdYssyCustom> selectSyDetail(Integer contractId);

  /**
   * 根据合同id查询
   * @param id
   * @return
   */
  SdYssy selectById4Update(int id);

}