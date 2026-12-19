
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.utils.BaseResult;

import java.util.List;
import java.util.Map;

// ~ Comments
// ==================================================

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
public interface ContractService {

  // ~ Static Fields
  // ==================================================

  // ~ Methods
  // ==================================================

  /**
   * <pre>
   * 2019年7月25日 zhangl
   * 	获取领用的客户信息
   * </pre>
   *
   * @param uid
   * @return
   */
  List<TelCustom> getCustomers(Integer uid);

  /**
   * 根据名称查询客户信息
   * @param name
   * @return
   */
  List<TelCustom> getCustomersByName(String name);

  /**
   * <pre>
   * 2019年7月25日 zhangl
   * 	获取客户联系人
   * </pre>
   *
   * @param customerId
   * @return
   */
  List<PersonCustom> getPersons(Integer customerId);

  /**
   * <pre>
   * 2019年7月30日 zhangl
   * 	获取模板字段
   * </pre>
   *
   * @param hid
   * @return
   */
  Map<String, List<SdOptionCustom>> getModelOptions(int hid);

  /**
   * <pre>
   * 2019年8月1日 zhangl
   * 	查询业务员所在区域
   * </pre>
   *
   * @param uid
   * @return
   */
  List<SdYwqyCustom> getYwqy(int uid);

  /**
   * <pre>
   * 2019年8月5日 zhangl
   * 	创建合同
   * </pre>
   *
   * @param contractListCustom
   * @return
   */
  Map<String, String> createContract(SdContractListCustom contractListCustom);

  /**
   * <pre>
   * 2019年8月10日 zhangl
   * 	根据合同主表id查询合同明细
   * </pre>
   *
   * @param id
   * @return
   */
  SdContractListCustom getContractDetail(int id);

  /**
   * @Description 根据合同号查询数据生成派工单
   * @Param conListId
   * @Return
   * @Date 2020-11-29 14:59
   * @Author
   */
  Map<String, Object> getDispatch(Integer conListId);


  /**
   * <pre>
   * 2019年8月10日 zhangl
   * 	根据合同主表id查询合同明细及投降
   * </pre>
   *
   * @param id
   * @param uid 登录者id
   * @return
   */
  SdContractListCustom getContractSurrenderById(int id, int uid);

  /**
   * <pre>
   * 2019年8月12日 zhangl
   * 	查询合同列表
   * </pre>
   *
   * @param user               登录者信息
   * @param status             审批状态
   * @param type               类型： 1：我审批 2：范围内查看
   * @param cstatus            合同主表状态
   * @param contractListCustom
   * @return
   */
  List<SdContractListCustom> getHtList(Gate user, Integer status, Integer type, Integer cstatus, Integer version, SdContractListCustom contractListCustom);

  /**
   * <pre>
   * 2019年8月14日 zhangl
   * 	根据合同id查询明细id及版本号
   * </pre>
   *
   * @param hid
   * @return
   */
  List<SdContractListCustom> getContractListIds(int hid);

  /**
   * <pre>
   * 2019年8月19日 zhangl
   * 	修改合同（含变更）
   * </pre>
   *
   * @param contractList
   * @return
   */
  int updateContractList(SdContractListCustom contractList);

  /**
   * <pre>
   * 2019年8月26日 zhangl
   * 	查看变更选配和变更其他选配
   * </pre>
   *
   * @param version 版本号
   * @param status  审批状态
   * @param id      合同明细id
   * @param uid     登录人员id
   * @param flag    标识：1查询；2修改
   * @return
   */
  Map<String, Object> getConBg(int version, int status, int id, int uid, int flag);

  /**
   * <pre>
   * 2019年9月18日 zhangl
   * 	获取审批人员列表
   * </pre>
   *
   * @param contractDetail
   * @return
   */
  List<Map<String, Object>> getSpUsers(SdContractListCustom contractDetail);

  /**
   * <pre>
   * 2019年9月19日 zhangl
   * 	新增合同审批
   * </pre>
   *
   * @param spDetailCustom 审批明细
   * @param ggxxCustom     公告明细
   */
  BaseResult createHtSp(SdSpDetailCustom spDetailCustom, SdGgxxCustom ggxxCustom);

  /**
   * <pre>
   * 2019年9月21日 zhangl
   * 	根据合同明细Id查询公告信息
   * </pre>
   *
   * @param contListId
   * @return
   */
  SdGgxxCustom getGgxx(Integer contListId);

  /**
   * <pre>
   * 2019年12月6日 zhangl
   * 	根据条件查询库存信息（手机）
   * </pre>
   *
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> getKucun(SdContractCustom contractCustom);

  /**
   * 查看共享库存（手机）
   *
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> getGxkc(SdContractCustom contractCustom);

  /**
   * 查询带排序的挂车配置
   *
   * @return
   */
  List<SdFields> getFieldsBySort();

  /**
   * 查询合同配置信息
   *
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> getPzxx(SdContractCustom contractCustom);

  /**
   * 根据合同号查询需要提车的信息
   *
   * @param contractNo
   * @return
   */
  List<Map<String, Object>> getForTiche(String contractNo);

  /**
   * 新增提车计划
   *
   * @param planTicheCustom
   * @return
   */
  String creatPlanTiche(SdPlanTicheCustom planTicheCustom);

  /**
   * 查询提车计划列表
   *
   * @param planTicheCustom
   * @return
   */
  List getTicheList(SdPlanTicheCustom planTicheCustom);

  /**
   * 根据id查询提车信息
   *
   * @param id
   * @return
   */
  SdPlanTicheCustom getTicheById(Integer id);

  /**
   * 修改公告信息
   *
   * @param sdGgxx
   * @return
   */
  BaseResult updateGgxx(SdGgxx sdGgxx);

  /**
   * 新增装配下计划
   *
   * @param contract
   * @return
   */
  BaseResult createZpplan(SdContract contract);

  /**
   * <pre>
   * description:根据合同号查询调车信息
   * author: zhanglong
   * date: 2020/4/16 14:21
   * </pre>
   *
   * @param contractNo
   * @return com.zhl.oa.model.SdContractListCustom
   **/
  SdContractListCustom getContForTc(String contractNo);

  /**
   * <pre>
   * description: 新增调车
   * author: zhanglong
   * date: 2020/4/19 16:12
   * </pre>
   *
   * @param switchCustom
   * @return com.zhl.oa.utils.BaseResult
   **/
  BaseResult createSwitch(SdSwitchCustom switchCustom);

  /**
   * <pre>
   * description: 查询调车列表
   * author: zhanglong
   * date: 2020/4/25 16:57
   * </pre>
   *
   * @param sdSwitchCustom
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  List<SdSwitchCustom> getSwitchList(SdSwitchCustom sdSwitchCustom);

  /**
   * <pre>
   * description: 根据id查询调车明细
   * author: zhanglong
   * date: 2020/4/26 11:15
   * </pre>
   *
   * @param id
   * @return com.zhl.oa.model.SdSwitchCustom
   **/
  SdSwitchCustom getSwitchDetail(Integer id);

  /**
   * <pre>
   * description: 提交审批调车
   * author: zhanglong
   * date: 2020/4/28 10:53
   * </pre>
   *
   * @param switchCustom
   * @return com.zhl.oa.utils.BaseResult
   **/
  BaseResult updateSpSwitch(SdSwitchCustom switchCustom);

  /**
   * <pre>
   * description: 根据条件查询调车明细
   * author: zhanglong
   * date: 2020/5/12 11:16
   * </pre>
   *
   * @param switchCustom
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  List<SdSwitchCustom> getSwitchByParams(SdSwitchCustom switchCustom);

  /**
   * <pre>
   * description: 查询所有银行账号
   * author: zhanglong
   * date: 2020/5/12 16:09
   * </pre>
   *
   * @param
   * @return java.util.List<com.zhl.oa.model.SdBank>
   **/
  List<SdBank> getAllBank();

  /**
   * <pre>
   * description: 查询调车记录
   * author: zhanglong
   * date: 2020/5/25 9:29
   * </pre>
   *
   * @param contractId
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  List<SdSwitchCustom> getSwitchLog(Integer contractId);

  /**
   * <pre>
   * description: 根据合同id查询定金
   * author: zhanglong
   * date: 2020/6/15 11:39
   * </pre>
   *
   * @param contractId
   * @return java.util.List<com.zhl.oa.model.SdYsCustom>
   **/
  List<SdYsCustom> getHtDj(int contractId);

  /**
   * 查询提车信息
   *
   * @param params
   * @return
   */
  List<Map<String, Object>> getTiCheInfo(Map<String, Object> params);

  /**
   * 查询待装配列表
   *
   * @param sdTaskCustom
   * @return
   */
  List<SdTask> getZhuangpei(SdTaskCustom sdTaskCustom);

  /**
   * 查询公告待审列表
   *
   * @param sdGgxxCustom
   * @return
   */
  List<SdGgxxCustom> queryGGSpList(SdGgxxCustom sdGgxxCustom);

  /**
   * 查询公告审核记录明细
   *
   * @param sdGgxxCustom
   * @return
   */
  List<SdGgxxCustom> queryGGSpDetail(SdGgxxCustom sdGgxxCustom);

  /**
   * 公告审批
   *
   * @param sdGgxxCustom
   * @return
   */
  BaseResult updateGGSp(SdGgxxCustom sdGgxxCustom);

  /**
   * 合同审批通过且未下派工前，车间合同审批退回
   *
   * @param sdSpDetailCustom
   * @return
   */
  BaseResult updateCjhtBack(SdSpDetailCustom sdSpDetailCustom);

  /**
   * 根据合同号查询结算明细
   *
   * @param sdContractListCustom
   * @return
   */
  SdContractListCustom queryJsDetail(SdContractListCustom sdContractListCustom);

  /**
   * 根据合同号或车架号或生产号查询车辆信息
   *
   * @param vp
   * @return
   */
  String queryVP(String vp);

  /**
   * 查询已结算完成的合同用于开出门证
   *
   * @return List
   */
  String queryForCMZ();

  /**
   * 新增查询出门证
   *
   * @param sdPass
   * @return
   */
  String createQueryPass(SdPass sdPass);

  /**
   * 修改客服出门证
   * 220722 zhl
   *
   * @param sdPass
   * @return
   */
  String updatePass(SdPass sdPass);

  /**
   * 修改结算状态为待待结算
   *
   * @param sdContract
   * @return
   */
  String updateJsStatus(SdContract sdContract);

  /**
   * 根据合同号查询是否还有库存
   *
   * @param contNos
   * @return
   */
  String selectForShowUpdate(String contNos);

  /**
   * 查询销售日报数据
   *
   * @param day 当前日期 yyyMMdd
   * @return
   */
  Map<String, Object> queryContDays(String day);

  /**
   * 新增合同投降
   *
   * @param surrenderCustom
   * @param appProcessCustom
   * @return
   */
  BaseResult createSurrender(SdSurrenderCustom surrenderCustom, SdAppProcessCustom appProcessCustom);

  /**
   * 查询投降列表
   *
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> querySurrenderList(SdContractCustom contractCustom);

  /**
   * 新增投降审批
   *
   * @param appProcessCustom
   * @return
   */
  BaseResult createSurrenderSp(SdAppProcessCustom appProcessCustom);

  /**
   * 查询合同模板配置
   *
   * @param pid
   * @return
   */
  List<SdStModelCustom> queryStModel(int pid);

  /**
   * 复制合同生成新合同
   *
   * @param contractListCustom
   * @return
   */
  BaseResult createCopyHt(SdContractListCustom contractListCustom);

  /**
   * 生成装配派工单
   * @param zppgd
   * @return
   */
//  BaseResult createZppgd(SdZppgd zppgd);

  /**
   * 新建提车预约
   *
   * @param tcyyCustom
   * @return
   */
  BaseResult createTcyy(SdTcyyCustom tcyyCustom);

  /**
   * 生成标准合同模板（用于签署）
   *
   * @param contract
   * @param conBg
   * @return
   */
  JSONObject createHtGlobalSign(SdContractListCustom contract, Map<String, Object> conBg);

  /**
   * 查询签署状态并更新
   *
   * @return
   */
  void updateSignStatus();

  /**
   * 创建派工单
   *
   * @param contractDispatch
   * @return
   */
  BaseResult createDispatch(SdContractDispatchCustom contractDispatch);

  /**
   * 修改派工单
   *
   * @param contractDispatch
   * @return
   */
  BaseResult updateDispatch(SdContractDispatchCustom contractDispatch);

  /**
   * 查询审批记录
   *
   * @param disId
   * @return
   */
  List<SdContractDisSpCustom> getDispatchSpList(Integer disId);

  /**
   * 派工单审批
   *
   * @param sdContractDispatch
   * @return
   */
  BaseResult createDispatchSp(SdContractDispatch sdContractDispatch);

  /**
   * @return com.zhl.oa.model.SdContractDispatchCustom
   * @Author ZhangLong
   * @Description 查询派工单明细
   * @Date 2024/4/9 15:55
   * @Param [contractId]
   **/
  SdContractDispatchCustom queryDispatchDetails(int contractId);

  /**
   * 根据批量单id查询合同号
   *
   * @param batchId
   * @return
   */
  List<String> queryContractNoByBatchId(int batchId);

  /**
   * 变更客户主表信息
   *
   * @param tel
   * @return
   */
  boolean updateTel(Tel tel);

  /**
   * 根据合同备注内容查询合同列表
   *
   * @param contractListCustom
   * @return
   */
  List<Map<String, Object>> getContractByParams(SdContractListCustom contractListCustom);

  /**
   * 跳过E签宝签署
   *
   * @param sdContractListCustom
   * @return
   */
  BaseResult jumpESign(SdContractListCustom sdContractListCustom);

  /**
   * 查询近七天的预约提车计划
   *
   * @return
   */
  List<String> getTcyyPlan();

  /**
   * 新增外贸车架号
   *
   * @param ggxxCustom
   * @return
   */
  BaseResult createWmVin(SdGgxxCustom ggxxCustom);

  /**
   * 根据合同id查询包含的子合同
   *
   * @param batchId
   * @return
   */
  List<SdContractCustom> getBatchContract(int batchId);


  void CalcSpTime();

  /**
   * 计算出车日期
   *
   * @return
   */
  String calcDeliveryDate();

  /**
   * 计算工期后5天剩余产能
   *
   * @return
   */
  List<SdContractListCustom> calcDeliveryDates();

  /**
   * 查询未开票的的合同
   *
   * @param conLid
   * @return
   */
  Map<String, Object> queryForInvoice(int conLid);

  /**
   * 新增开票申请
   *
   * @param invoiceApply
   * @return
   */
  BaseResult createInvoiceApply(InvoiceApplyCustom invoiceApply);

  /**
   * 查询开票明细
   *
   * @param id
   * @return
   */
  Map<String, Object> queryInvoice(int id);

  /**
   * 查询开票申请列表
   *
   * @param invoiceApply
   * @return
   */
  List<InvoiceApplyCustom> queryInvoiceList(InvoiceApplyCustom invoiceApply);

  /**
   * 新增开票审批
   *
   * @param invoiceApplySpCustom
   * @return
   */
  BaseResult createInvoiceCheck(InvoiceApplySpCustom invoiceApplySpCustom) throws Exception;

  /**
   * 查询审批不过的开票申请
   * @param invoiceApply
   * @return
   */
  InvoiceApplyCustom queryForChange(InvoiceApplyCustom invoiceApply);

  /**
   * 变更开票申请
   * @param invoiceApply
   */
  BaseResult updateInvoiceApply(InvoiceApplyCustom invoiceApply) throws Exception;

  /**
   * 开票作废
   * @param invoiceApply
   * @return
   */
  BaseResult updateInvoiceZf(InvoiceApplyCustom invoiceApply);

  /**
   * 查询开票待审数量
   * @param checkUsers
   * @return
   */
  int queryInvoiceDsCount(String checkUsers);
}
