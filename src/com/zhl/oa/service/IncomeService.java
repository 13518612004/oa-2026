package com.zhl.oa.service;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson2.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.utils.BaseResult;

import java.util.List;
import java.util.Map;

/**
 * 收入
 *
 * @author zhanglong
 * @date 2020/3/14 15:03
 */
public interface IncomeService {

  /**
   * 查询所有账号
   *
   * @return
   */
  List<SdBank> getAllBank();

  /**
   * 新增预收
   *
   * @param ysCustom
   * @return
   */
  BaseResult createYs(SdYsCustom ysCustom);

  /**
   * 修改预收
   *
   * @param ysCustom
   * @return
   */
  BaseResult updateYs(SdYsCustom ysCustom);

  /**
   * 根据id查询预收明细
   *
   * @param id
   * @return
   */
  SdYsCustom getById(int id);

  /**
   * 跟条件查询预收列表
   *
   * @param ysCustom
   * @return
   */
  List<SdYsCustom> getYsList(SdYsCustom ysCustom);

  /**
   * 预收审批
   *
   * @param ysCustom
   * @return
   */
  BaseResult createYsSp(SdYsCustom ysCustom);

  /**
   * 根据客户id查询预收
   * @param companyId
   * @return
   */
  List<SdYsCustom> getCompanyYs(int companyId);

  /**
   * 查询待审预收
   * @param yssyCustom
   * @return
   */
  List<SdYssyCustom> getYsForAudit(SdYssyCustom yssyCustom);

  /**
   * <pre>
   * description: 根据条件查询合同预收信息导出到excel
   * author: zhanglong
   * date: 2020/5/27 17:41
   * </pre>
   *
   * @param  yssyCustom
   * @return java.util.List<com.zhl.oa.model.SdYssyCustom>
   **/
  String getYsForAuditDownload(SdYssyCustom yssyCustom);

  /**
   * 查询预收使用明细
   *
   * @param id
   * @return
   */
  List<SdYssyCustom> getYssyList(Integer id);

  /**
   * 预收（定金）使用确认
   *
   * @param yssyCustom
   * @return
   */
  BaseResult updateYsUseConfirm(SdYssyCustom yssyCustom);

  /**
   * <pre>
   * description: 查询结算合同
   * author: zhanglong
   * date: 2020/4/30 16:49
   * </pre>
   *
   * @param  contractNo
   * @return com.zhl.oa.model.SdContractCustom
   **/
  SdContractCustom getForIncome(String contractNo);

  /**
   * 根据条件查询预收明细
   * 20201026
   * @param sdYsCustom
   * @return
   */
  List<SdYsCustom> getListByParams(SdYsCustom sdYsCustom);

  /**
   * 跟条件查询预收使用明细
   * @param sdYsCustom
   * @return
   */
  List<SdYsCustom> queryYsDetail(SdYsCustom sdYsCustom);

  /**
   * 结算
   * @param sdJsdetailCustom
   * @return
   */
  BaseResult createJs(SdJsdetailCustom sdJsdetailCustom);

  /**
   * 根据合同id查询结算明细
   * @param cid
   * @return
   */
  String querySdJsdetail(Integer cid);

  /**
   * 查询未记账预收
   * @return
   */
  List<SdYsCustom> queryForJz();

  /**
   * 预收记账
   * @param sdYsCustom
   * @return
   */
  BaseResult updateJz(SdYsCustom sdYsCustom);

  /**
   * 根据定金ID查询使用该定价的合同定金使用明细
   * @param id
   * @return
   */
  JSONArray queryHtDjDetail(Integer id);

  /**
   * 查询合同结算和开票信息
   * @param contractCustom
   * @return
   */
  List<Map> queryContractJsKp(SdContractCustom contractCustom);

  /**
   * 根据合同号查询客户名名下可用金额
   * @param contractNo
   * @return
   */
  List<SdYsCustom> queryKyMoneyByContNo(String contractNo);

  /**
   * 查询结算明细及款项明细
   * @param contractNo
   * @return
   */
  Map<String, Object> queryJsDetials(String contractNo);

  /**
   * 结算款退回或退款
   * @param yssyListCustom
   * @return
   */
  BaseResult createJsBack(SdYssyListCustom yssyListCustom);

  /**
   * 追加结算金额
   * @param jsonObject
   * @return
   */
  BaseResult createJsAdd(JSONObject jsonObject);

  /**
   * 更新结算备注和垫付人
   * @param jsonObject
   * @return
   */
  BaseResult updateJs(JSONObject jsonObject);

  /**
   * 新增结算强制完结
   * @param jsonObject
   * @return
   */
  BaseResult createJsQzWj(JSONObject jsonObject);

  /**
   * 预收退款
   * @param jsonObject
   * @return
   */
  BaseResult createYsTk(JSONObject jsonObject);
}
