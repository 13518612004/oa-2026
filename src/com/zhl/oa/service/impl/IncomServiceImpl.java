package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson2.JSONObject;
import com.zhl.oa.mapper.*;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.IncomeService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.util.CollectionUtils;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;
import java.util.*;

/**
 * 收入
 *
 * @author zhanglong
 * @date 2020/3/14 15:05
 */
public class IncomServiceImpl implements IncomeService {

  private SdBankMapperCustom sdBankMapperCustom;
  private SdYsMapper sdYsMapper;
  private SdYsMapperCustom sdYsMapperCustom;
  private SdYssyMapper sdYssyMapper;
  private SdYssyListMapper sdYssyListMapper;
  private SdYssyMapperCustom sdYssyMapperCustom;
  private SdYssyListMapperCustom sdYssyListMapperCustom;
  private SdContractMapperCustom sdContractMapperCustom;
  private SdContractListMapperCustom sdContractListMapperCustom;
  private SdContractListMapper sdContractListMapper;
  private SdSwitchMapper sdSwitchMapper;
  private SdJsdetailMapper sdJsdetailMapper;
  private SdJsdetailMapperCustom sdJsdetailMapperCustom;
  private SdContractMapper sdContractMapper;
  private CommonService commonService;

  public SdContractListMapper getSdContractListMapper() {
    return sdContractListMapper;
  }

  public void setSdContractListMapper(SdContractListMapper sdContractListMapper) {
    this.sdContractListMapper = sdContractListMapper;
  }

  public SdContractListMapperCustom getSdContractListMapperCustom() {
    return sdContractListMapperCustom;
  }

  public void setSdContractListMapperCustom(SdContractListMapperCustom sdContractListMapperCustom) {
    this.sdContractListMapperCustom = sdContractListMapperCustom;
  }

  public CommonService getCommonService() {
    return commonService;
  }

  public void setCommonService(CommonService commonService) {
    this.commonService = commonService;
  }

  public SdContractMapper getSdContractMapper() {
    return sdContractMapper;
  }

  public void setSdContractMapper(SdContractMapper sdContractMapper) {
    this.sdContractMapper = sdContractMapper;
  }

  public SdJsdetailMapperCustom getSdJsdetailMapperCustom() {
    return sdJsdetailMapperCustom;
  }

  public void setSdJsdetailMapperCustom(SdJsdetailMapperCustom sdJsdetailMapperCustom) {
    this.sdJsdetailMapperCustom = sdJsdetailMapperCustom;
  }

  public SdJsdetailMapper getSdJsdetailMapper() {
    return sdJsdetailMapper;
  }

  public void setSdJsdetailMapper(SdJsdetailMapper sdJsdetailMapper) {
    this.sdJsdetailMapper = sdJsdetailMapper;
  }

  public SdSwitchMapper getSdSwitchMapper() {
    return sdSwitchMapper;
  }

  public void setSdSwitchMapper(SdSwitchMapper sdSwitchMapper) {
    this.sdSwitchMapper = sdSwitchMapper;
  }

  public SdYssyListMapper getSdYssyListMapper() {
    return sdYssyListMapper;
  }

  public void setSdYssyListMapper(SdYssyListMapper sdYssyListMapper) {
    this.sdYssyListMapper = sdYssyListMapper;
  }

  public SdContractMapperCustom getSdContractMapperCustom() {
    return sdContractMapperCustom;
  }

  public void setSdContractMapperCustom(SdContractMapperCustom sdContractMapperCustom) {
    this.sdContractMapperCustom = sdContractMapperCustom;
  }

  public SdYssyListMapperCustom getSdYssyListMapperCustom() {
    return sdYssyListMapperCustom;
  }

  public void setSdYssyListMapperCustom(SdYssyListMapperCustom sdYssyListMapperCustom) {
    this.sdYssyListMapperCustom = sdYssyListMapperCustom;
  }

  public SdYssyMapper getSdYssyMapper() {
    return sdYssyMapper;
  }

  public void setSdYssyMapper(SdYssyMapper sdYssyMapper) {
    this.sdYssyMapper = sdYssyMapper;
  }

  public SdYssyMapperCustom getSdYssyMapperCustom() {
    return sdYssyMapperCustom;
  }

  public void setSdYssyMapperCustom(SdYssyMapperCustom sdYssyMapperCustom) {
    this.sdYssyMapperCustom = sdYssyMapperCustom;
  }

  public SdYsMapperCustom getSdYsMapperCustom() {
    return sdYsMapperCustom;
  }

  public void setSdYsMapperCustom(SdYsMapperCustom sdYsMapperCustom) {
    this.sdYsMapperCustom = sdYsMapperCustom;
  }

  public SdYsMapper getSdYsMapper() {
    return sdYsMapper;
  }

  public void setSdYsMapper(SdYsMapper sdYsMapper) {
    this.sdYsMapper = sdYsMapper;
  }

  public SdBankMapperCustom getSdBankMapperCustom() {
    return sdBankMapperCustom;
  }

  public void setSdBankMapperCustom(SdBankMapperCustom sdBankMapperCustom) {
    this.sdBankMapperCustom = sdBankMapperCustom;
  }

  /**
   * 查询所有账号
   *
   * @return
   */
  @Override
  public List<SdBank> getAllBank() {
    return this.getSdBankMapperCustom().selectAll();
  }

  /**
   * 新增预收
   *
   * @param ysCustom
   * @return
   */
  @Override
  public BaseResult createYs(SdYsCustom ysCustom) {
    BaseResult baseResult = new BaseResult();
    try {
      Map<String, Object> data = new HashMap<>();
      ysCustom.setTitle(this.getMaxNo(ysCustom.getTitle()));
      ysCustom.setIndate(DateUtil.parseDate(ysCustom.getIndateStr()));

      // 如果为已记账状态，则为财务补录之前的定金
      if (ysCustom.getIsuse() != null) {
        ysCustom.setStatus(CodeUtil.FIVE); // 5：手动退
        ysCustom.setSpUid(ysCustom.getCreateUid());
        ysCustom.setSpDate(ysCustom.getIndate()); // 审批日期=到账日期
        ysCustom.setKymoney(ysCustom.getMoney()); // 可用金额=录入金额
        ysCustom.setSpBz(ysCustom.getRemark()); // 审批备注=备注
        ysCustom.setZzr(OaUtil.keepChineseOnly(ysCustom.getZzr()));

        // 获取调车明细，修改定金退款状态为【手动退回】
        SdSwitch sdSwitch = this.getSdSwitchMapper().selectByPrimaryKey(ysCustom.getSwitchId());
        if (sdSwitch != null) {
          sdSwitch.setVersion(CodeUtil.FOUR); // 手动退回
          this.getSdSwitchMapper().updateByPrimaryKey(sdSwitch);
          data.put("switchId", ysCustom.getSwitchId());
          baseResult.setMsg("定金退回成功!");
        } else {
          throw new RuntimeException("调车明细丢失，手动退款失败！");
        }
      } else {
        ysCustom.setStatus(CodeUtil.ONE); // 1:未入账 2：已入账
        ysCustom.setIsuse(CodeUtil.ONE); // 1：未记账 2：已记账
      }

      this.sdYsMapper.insertSelective(ysCustom);

      data.put("ysId", ysCustom.getId());
      baseResult.setData(data);
    } catch (Exception e) {
      baseResult.setStatus(false);
      baseResult.setMsg(OaUtil.rollBack(e));
    }
    return baseResult;
  }

  /**
   * 获取当前日期的最大编号
   *
   * @param title
   * @return
   */
  private String getMaxNo(String title) {

    String name = title.replaceAll("\\d+$","");
    String code = title.replaceAll("[\u4e00-\u9fa5]+","");
    String date = code.length() > 8 ? StringUtils.left(code, 8) : code;


    String maxNo = "001";
    String currentNo = this.sdYsMapperCustom.selectMaxNo(date);
    if (StringUtils.isNotEmpty(currentNo)) {
      maxNo = StringUtils.leftPad(((Integer.valueOf(currentNo) + 1) + ""), 3, "0");
    }
    return name +date + maxNo;
  }


  /**
   * 根据id查询预收明细
   * @param id
   * @return
   */
  @Override
  public SdYsCustom getById(int id) {
    return this.getSdYsMapperCustom().selectById(id);
  }

  /**
   * 根据条件查询预收列表
   *
   * @param ysCustom
   * @return
   */
  @Override
  public List<SdYsCustom> getYsList(SdYsCustom ysCustom) {
//    return OaUtil.hasRole(ysCustom.getRole()) ? this.getSdYsMapperCustom().selectYsList(ysCustom) : null;
    List<SdYsCustom> sdYsCustoms = new ArrayList<>();
    String roleStr = ysCustom.getRole();
    if (OaUtil.hasRole(roleStr)) {
      List<String> assetList = Arrays.asList(roleStr.split(","));
      ysCustom.setRoleIds(assetList);

    }
    sdYsCustoms = this.getSdYsMapperCustom().selectYsList(ysCustom);

    return sdYsCustoms;

  }

  /**
   * 预收审批
   *
   * @param ysCustom
   * @return
   */
  @Override
  public BaseResult createYsSp(SdYsCustom ysCustom) {
    BaseResult br = new BaseResult();
    LogUtil.debug("预收编号：" + ysCustom.getId());
    SdYs sdYs = this.sdYsMapper.selectByPrimaryKey(ysCustom.getId());
    Date currentDate = new Date();
    if (sdYs != null) {
      // 如果审批结果：同意。 则预收状态改为’已入账‘，可用金额调整为入账金额
      switch (ysCustom.getSpjg()) {
        case CodeUtil.TWO + "":
          sdYs.setStatus(Integer.valueOf(ysCustom.getSpjg()));
          sdYs.setKymoney(sdYs.getMoney());

          // 剩余金额等于到账金额261030
          sdYs.setSymoney(sdYs.getMoney());

          sdYs.setSpBz(ysCustom.getSpBz());
          sdYs.setSpUid(ysCustom.getSpUid());
          sdYs.setSpDate(currentDate);

          this.sdYsMapper.updateByPrimaryKeySelective(sdYs);
          break;

        // 如果审核结果：否决。则预收状态改为’审核不过‘，可用金额维持不变
        case CodeUtil.THREE + "":
          sdYs.setStatus(Integer.valueOf(ysCustom.getSpjg()));
          sdYs.setSpBz(ysCustom.getSpBz());
          sdYs.setSpUid(ysCustom.getSpUid());
          sdYs.setSpDate(currentDate);

          this.sdYsMapper.updateByPrimaryKeySelective(sdYs);
          break;
        default:
          br.setStatus(false);
          br.setMsg(PropUtil.getMsg("999"));
      }

      /*if (ysCustom.getSpjg().equals(CodeUtil.TWO + "")) {
        sdYs.setStatus(Integer.valueOf(ysCustom.getSpjg()));
        sdYs.setKymoney(sdYs.getMoney());
        sdYs.setSpBz(ysCustom.getSpBz());
        sdYs.setSpUid(ysCustom.getSpUid());
        sdYs.setSpDate(currentDate);

        this.sdYsMapper.updateByPrimaryKeySelective(sdYs);
      }
      // 如果审核结果：否决。则预收状态改为’审核不过‘，可用金额维持不变
      else if (ysCustom.getSpjg().equals(CodeUtil.THREE + "")) {
        sdYs.setStatus(Integer.valueOf(ysCustom.getSpjg()));
        sdYs.setSpBz(ysCustom.getSpBz());
        sdYs.setSpUid(ysCustom.getSpUid());
        sdYs.setSpDate(currentDate);

        this.sdYsMapper.updateByPrimaryKeySelective(sdYs);
      }
      else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("999"));
      }*/
    } else {
      br.setStatus(false);
      br.setMsg(PropUtil.getMsg("M011"));
    }

    return br;
  }

  /**
   * 修改预收
   *
   * @param ysCustom
   * @return
   */
  @Override
  public BaseResult updateYs(SdYsCustom ysCustom) {
    BaseResult br = new BaseResult();

    try {
      Date currentDate = new Date();
      SdYs sdYs = this.sdYsMapper.selectByPrimaryKey(ysCustom.getId());
      if (sdYs != null) {
        ysCustom.setUpdateDate(currentDate);
        ysCustom.setStatus(CodeUtil.ONE); // 未入账，即待审
//
//        LogUtil.debug("到账日期：" + ysCustom.getIndateStr());
//        LogUtil.debug("预收主题：" + ysCustom.getTitle());
//        LogUtil.debug("最新主题：" + ysCustom.getTitle() + getMaxNo(ysCustom.getTitle()));

        ysCustom.setTitle(getMaxNo(ysCustom.getTitle()));
        ysCustom.setIndate(DateUtil.parseDate(ysCustom.getIndateStr()));
        this.sdYsMapper.updateByPrimaryKeySelective(ysCustom);
      } else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("999"));
      }
    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }

    return br;
  }

  /**
   * 根据客户id查询预收
   *
   * @param companyId
   * @return
   */
  @Override
  public List<SdYsCustom> getCompanyYs(int companyId) {
    return this.getSdYsMapperCustom().selectCompanyYs(companyId);
  }

  /**
   * 查询待审预收
   *
   * @param yssyCustom
   * @return
   */
  @Override
  public List<SdYssyCustom> getYsForAudit(SdYssyCustom yssyCustom) {
    return this.getSdYssyMapperCustom().selectYsForAudit(yssyCustom);
  }

  /**
   * <pre>
   * description: 根据条件查询合同预收信息导出到excel
   * author: zhanglong
   * date: 2020/5/27 17:41
   * </pre>
   *
   * @param yssyCustom
   * @return java.util.List<com.zhl.oa.model.SdYssyCustom>
   **/
  @Override
  public String getYsForAuditDownload(SdYssyCustom yssyCustom) {

    /*[
    {
      //第一个sheet
      sheetData:[{one:'一行一列',two:'一行二列'},{one:'二行一列',two:'二行二列'}],
      sheetName:'sheet',
              sheetFilter:['two','one'],
      sheetHeader:['第一列','第二列']
    },
    {
      //第二个sheet
      sheetData:[{one:'一行一列',two:'一行二列'},{one:'二行一列',two:'二行二列'}]
    }js/JsonExportExcel.min.js
      ]*/

    List<SdYssyCustom> details = this.getSdYssyMapperCustom().selectYsForAuditDownload(yssyCustom);

    Map<String, Object> yssyMap = new HashMap<>();
    List<Map<String, Object>> yssyList = new ArrayList<>();

    int serNum = 1;

    Integer ysId = 0;

    for (SdYssyCustom yssy : details) {
      LogUtil.debug(yssy.toString());
      LogUtil.debug(yssy.getContractNo());

      LinkedHashMap linkedMap = new LinkedHashMap();


      // 不是同一个合同上用的定金显示合同号相关数据和明细；相同的话只显示明细
      if (!yssy.getId().equals(ysId)) {

        // 序号
        linkedMap.put("serNum", serNum++);
        // 区域名称
        linkedMap.put("areaName", yssy.getAreaName());
        // 合同号
        linkedMap.put("contractNo", yssy.getContractNo());

        // 类型
        String type = "";
        if (yssy.getType().equals(CodeUtil.ONE)) {
          type = "原车定金";
        } else if (yssy.getType().equals(CodeUtil.TWO)) {
          type = "调车定金";
        }

        linkedMap.put("type", type);

        // 状态
        String status = "";
        if (yssy.getStatus().equals(CodeUtil.TWO)) {
          status = "已确认";
        } else if (yssy.getStatus().equals(CodeUtil.THREE)) {
          status = "已结算";
        }
        linkedMap.put("status", status);

        // 合同总定金
        DecimalFormat decimalFormat = new DecimalFormat("0.00");
        decimalFormat.setRoundingMode(RoundingMode.HALF_UP);
        linkedMap.put("money", decimalFormat.format(yssy.getMoney().doubleValue()));

        // 提报人
        linkedMap.put("ysUser", yssy.getYsUser());
      }

      // 以下为合同定金明细内容
      // 客户
      linkedMap.put("companyName", yssy.getCompanyName());
      // 转账人
      linkedMap.put("zzr", yssy.getZzr());
      // 明细金额
      linkedMap.put("detailMoney", yssy.getDetailMoney());

      System.out.println("==============银行账号：" + yssy.getBank());
      // 账号
      linkedMap.put("bank", yssy.getBank().split("-")[1]);
      // 到账日期
      linkedMap.put("indate", DateUtil.formatDate(yssy.getIndate()));

      // 给预收id重新赋值
      ysId = yssy.getId();

      yssyList.add(linkedMap);
    }

    yssyMap.put("sheetData", yssyList);
//    yssyMap.put("sheetName", "sheet1");
    yssyMap.put("sheetHeader", Arrays.asList("序号,销售区域,合同号,类型,状态,合同定金,提报人,客户名称,转账人,定金明细,账号,到账日期".split(",")));
    yssyMap.put("sheetFilter", Arrays.asList("serNum,areaName,contractNo,type,status,money,ysUser,companyName,zzr,detailMoney,bank,indate".split(",")));

    String jsonStr = JSONObject.toJSONString(yssyMap);

    return "[" + jsonStr + "]";
  }

  /**
   * 查询预收使用明细
   *
   * @param id
   * @return
   */
  @Override
  public List<SdYssyCustom> getYssyList(Integer id) {
    return this.getSdYssyMapperCustom().selectYssyList(id);
  }

  /**
   * 预收定金使用确认或记账
   *
   * @param yssyCustom
   * @return
   */
  @Override
  public BaseResult updateYsUseConfirm(SdYssyCustom yssyCustom) {
    BaseResult br = new BaseResult();
    try {
      Date currentDate = new Date();
      SdYssy sdYssy = this.getSdYssyMapper().selectByPrimaryKey(yssyCustom.getId());

      if (sdYssy != null) {

        // 2、如果状态为待记账（2），挂起为挂起（1）， 则预收状态为确认；做记账处理
        if (sdYssy.getStatus() == CodeUtil.TWO && sdYssy.getStop() == CodeUtil.ONE) {

          sdYssy.setIsuse(CodeUtil.TWO); // 记账
          sdYssy.setJzUid(yssyCustom.getUpdateUid());
          sdYssy.setJzDate(currentDate);
          sdYssy.setJzBz(yssyCustom.getQrBz()); // 记账备注
          this.getSdYssyMapper().updateByPrimaryKey(sdYssy);

          // 预收记账
          List<SdYssyList> sdYssyLists = this.getSdYssyListMapperCustom().selectByYssyId(sdYssy.getId());

          if (sdYssyLists != null) {

            for (SdYssyList list : sdYssyLists) {
              list.setIsuse(CodeUtil.TWO); // 已记账
              list.setUseUid(yssyCustom.getUpdateUid());
              list.setUseDate(currentDate);
              this.getSdYssyListMapper().updateByPrimaryKey(list);
            }
          } else {
            throw new RuntimeException(PropUtil.getMsg("M011"));
          }

          br.setMsg(PropUtil.getMsg("M024"));
        }

        // 1、如果状态为财务待审（1），挂起为正常（1）， 则预收状态为确认
        if (sdYssy.getStatus() == CodeUtil.ONE && sdYssy.getStop() == CodeUtil.ONE) {

          sdYssy.setStatus(CodeUtil.TWO); // 已确认
          sdYssy.setQrspUid(yssyCustom.getUpdateUid()); // 确认人
          sdYssy.setQrBz(yssyCustom.getQrBz()); // 确认备注
          sdYssy.setQrDate(currentDate);
          this.getSdYssyMapper().updateByPrimaryKeySelective(sdYssy);
          br.setMsg(PropUtil.getMsg("M022", yssyCustom.getContractNo()));
        }
      } else {
        throw new RuntimeException(PropUtil.getMsg("M011"));
      }

    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }

    return br;
  }

  /**
   * <pre>
   * description: 查询结算合同
   * author: zhanglong
   * date: 2020/4/30 16:51
   * </pre>
   *
   * @param contractNo
   * @return com.zhl.oa.model.SdContractCustom
   **/
  @Override
  public SdContractCustom getForIncome(String contractNo) {
    return this.getSdContractMapperCustom().selectForIncome(contractNo.trim());
  }

  /**
   * 根据条件查询预收明细
   * 20201026
   *
   * @param sdYsCustom
   * @return
   */
  @Override
  public List<SdYsCustom> getListByParams(SdYsCustom sdYsCustom) {
    LogUtil.info("是否可用：" + sdYsCustom.getIsKy());
    return this.getSdYsMapperCustom().selectListByParams(sdYsCustom);
  }

  /**
   * 跟条件查询预收使用明细
   *
   * @param sdYsCustom
   * @return
   */
  @Override
  public List<SdYsCustom> queryYsDetail(SdYsCustom sdYsCustom) {

//    List<SdYsCustom> sdYsCustoms = this.sdYsMapperCustom.selectYsDetail(sdYsCustom);
    List<SdYsCustom> sdYsCustoms = this.sdYsMapperCustom.selectYsDetail(sdYsCustom);
    for (SdYsCustom ysCustom : sdYsCustoms
    ) {
      // 未结算时查询是否存在维修项目
      if (ysCustom.getJs() != 2) {

        /*List<SdPostSaleCustom> sdPostSaleCustoms = sdPostSaleMapperCustom.selectByContractNo(ysCustom.getContractNo());
        String wxRemark = "";
        int flag = 0;
        for (SdPostSaleCustom postSale : sdPostSaleCustoms
        ) {
          wxRemark += postSale.getPsNo() + ":" + postSale.getTmoney().setScale(0, BigDecimal.ROUND_HALF_UP) + "元";
          if (flag > 0) {
            wxRemark += "\n";
          }
          flag++;
        }*/

        ysCustom.setWxRemark(this.commonService.queryWxInfo(ysCustom.getContractNo()));
      }
    }


    return this.sdYsMapperCustom.selectYsDetail(sdYsCustom);
  }




//  public BaseResult createJs(SdJsdetailCustom sdJsdetailCustom) {
//    BaseResult br = new BaseResult();
//    try {
//      // 判断是否有结算明细
//      if (this.queryJsdetail(sdJsdetailCustom).size() == 0) {
//        // 新增结算
//        // 正常
//        sdJsdetailCustom.setDel(CodeUtil.ONE);
//        this.getSdJsdetailMapper().insert(sdJsdetailCustom);
//        SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(sdJsdetailCustom.getContractId());
//        if (sdContract != null) {
//          // 如果原状态为1：未结算，则变更为2已结算；若原状态为-1待结算，则变更为3已结算(TQK) 220725
//          if (sdContract.getJs() == CodeUtil.ONE) {
//            sdContract.setJs(CodeUtil.TWO);
//          } else if (sdContract.getJs() == CodeUtil.MINUS_ONE) {
//            sdContract.setJs(CodeUtil.THREE);
//          }
//
//          this.getSdContractMapper().updateByPrimaryKey(sdContract);
//          br.setMsg(PropUtil.getMsg("M031"));
//
//          SdYssy sdYssy = this.getSdYssyMapper().selectByPrimaryKey(sdJsdetailCustom.getYssyId());
//          // 结算完成
//          sdYssy.setYsStatus(CodeUtil.TWO);
//          sdYssy.setStatus(CodeUtil.THREE);
//          // 结算人 220705 add
//          sdYssy.setJsUid(sdJsdetailCustom.getJsUid());
//          // 结算日期  220705 add
//          sdYssy.setJsDate(sdJsdetailCustom.getJsDate());
//          this.getSdYssyMapper().updateByPrimaryKey(sdYssy);
//
//          // 20230605 add 更新使用明细状态和预收的结算金额
//          List<SdYssyList> sdYssyList = this.getSdYssyListMapperCustom().selectByYssyId(sdYssy.getId());
//          for (SdYssyList yssyList : sdYssyList
//          ) {
//            SdYs sdYs = this.sdYsMapper.selectByPrimaryKey(yssyList.getYsId());
//            sdYs.setJsmoney((sdYs.getJsmoney() == null) ? yssyList.getMoney() : sdYs.getJsmoney().add(yssyList.getMoney()));
//            sdYs.setUpdateDate(sdJsdetailCustom.getJsDate());
//            sdYs.setUpdateUid(sdJsdetailCustom.getJsUid());
//            this.sdYsMapper.updateByPrimaryKey(sdYs);
//          }
//          // 20230605 end
//        } else {
//          br.setStatus(false);
//          br.setMsg(PropUtil.getMsg("M028", sdJsdetailCustom.getContractNo()));
//        }
//      } else {
//        br.setStatus(false);
//        br.setMsg(PropUtil.getMsg("M032"));
//      }
//    } catch (Exception e) {
//      br.setStatus(false);
//      br.setMsg(OaUtil.rollBack(e));
//    }
//    return br;
//  }

  /**
   * 结算
   *
   * @param sdJsdetailCustom
   * @return
   */
  @Override
  public BaseResult createJs(SdJsdetailCustom sdJsdetailCustom) {

    LogUtil.debug(JSONObject.toJSONString(sdJsdetailCustom));

    BaseResult br = new BaseResult();

    try {

      sdJsdetailCustom.setContractId(AesCbcUtil.decryptInt(sdJsdetailCustom.getContractIdStr()));

      // 判断是否有结算明细
      if (this.queryJsdetail(sdJsdetailCustom).size() == 0) {
        // 新增结算
        // 正常
        SdContractListCustom contractListCustom = sdJsdetailCustom.getContractList();
        if (contractListCustom != null) {
          sdJsdetailCustom.setDel(CodeUtil.ONE);
          sdJsdetailCustom.setCjje(contractListCustom.getCjj());
          sdJsdetailCustom.setDj(contractListCustom.getDj());
          sdJsdetailCustom.setKhfl(OaUtil.objToBigdecimal(contractListCustom.getKhfl()));
          sdJsdetailCustom.setGrfl(OaUtil.objToBigdecimal(contractListCustom.getGrfl()));
          sdJsdetailCustom.setDsje(sdJsdetailCustom.getSsje().subtract(sdJsdetailCustom.getSjys()));
          sdJsdetailCustom.setDfr(OaUtil.trimAllSpace(sdJsdetailCustom.getDfr()));

          this.getSdJsdetailMapper().insert(sdJsdetailCustom);
        }
        else {
          return br.rollBackNotice(br, "结算成交价查询异常！");
        }

        SdContract sdContract = this.getSdContractMapperCustom().selectByIdForUpdate(sdJsdetailCustom.getContractId());
        if (sdContract != null) {
          // 如果原状态为1：未结算，则变更为2已结算；若原状态为-1待结算，则变更为3已结算(TQK) 220725
          if (sdContract.getJs() == CodeUtil.ONE) {
            sdContract.setJs(CodeUtil.TWO);
          }
          else if (sdContract.getJs() == CodeUtil.MINUS_ONE) {
            sdContract.setJs(CodeUtil.THREE);
          }

          // 多收金额
//          sdJsdetailCustom.setDsje(sdJsdetailCustom.getSsje().subtract(sdJsdetailCustom.getSjys()));

          // 结算：定金明细处理
          br = this.createJsYssy(br, sdJsdetailCustom);

          if (!br.getStatus()) {
            return br;
          }
          // 实收金额大于零计算尾款
          else if (sdJsdetailCustom.getSsje().compareTo(BigDecimal.ZERO) > 0){

            // 结算：尾款明细
            br = this.createCalcWk(br, sdJsdetailCustom);
            if (!br.getStatus()) {
              return br;
            }
          }

          // 20230605 end


          // 验证结算完结
          br = checkJsWj(br, sdContract);
          if (br.getStatus()) {
            sdContract.setWj(CodeUtil.ONE);
            sdContract.setWjDate(new Date());
          }

          // 更新合同主表
          this.getSdContractMapper().updateByPrimaryKey(sdContract);
          br.setMsg(br.getMsg()+","+PropUtil.getMsg("M031"));

        } else {
          br.setStatus(false);
          br.setMsg(PropUtil.getMsg("M028", sdJsdetailCustom.getContractNo()));
        }
      } else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("M032"));
      }
    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  /**
   * 结算预收定金
   * @param sdJsdetailCustom
   * @return
   */
  private BaseResult createJsYssy(BaseResult br, SdJsdetailCustom sdJsdetailCustom) {

//    SdYssy sdYssy = this.getSdYssyMapper().selectByPrimaryKey(sdJsdetailCustom.getYssyId());
    SdYssy sdYssy = this.getSdYssyMapperCustom().selectByContForUpdate(sdJsdetailCustom.getContractId());

    // 如果有定金则做以下操作
    if (sdYssy != null) {
      // 结算完成
      sdYssy.setYsStatus(CodeUtil.TWO);
      sdYssy.setStatus(CodeUtil.THREE);

      // 结算人 220705 add
      sdYssy.setJsUid(sdJsdetailCustom.getJsUid());
      // 结算日期  220705 add
      sdYssy.setJsDate(sdJsdetailCustom.getJsDate());
      this.getSdYssyMapper().updateByPrimaryKey(sdYssy);

      // 20230605 add 更新使用明细状态和预收的结算金额
      List<SdYssyList> sdYssyList = this.getSdYssyListMapperCustom().selectByYssyId(sdYssy.getId());
      if (!CollectionUtils.isEmpty(sdYssyList)) {
        for (SdYssyList yssyList : sdYssyList
        ) {
          SdYs sdYs = this.sdYsMapperCustom.selectForUpdate(yssyList.getYsId());
          if (sdYs != null && sdYs.getMoney().compareTo(yssyList.getMoney()) >= 0) {
            sdYs.setJsmoney((sdYs.getJsmoney() == null) ? yssyList.getMoney() : sdYs.getJsmoney().add(yssyList.getMoney()));
            sdYs.setUpdateDate(sdJsdetailCustom.getJsDate());
            sdYs.setUpdateUid(sdJsdetailCustom.getJsUid());
            // 剩余金额
            sdYs.setSymoney(sdYs.getSymoney().subtract(yssyList.getMoney()));

            this.sdYsMapper.updateByPrimaryKey(sdYs);
          } else {
            br.setMsg("预收主表数据异常！", false);
            OaUtil.rollBack();
            return br;
          }
        }
      }
    }

    return br;
  }

  /**
   * 计算尾款
   * @param br
   * @param sdJsdetailCustom
   * @return
   */
  private BaseResult createCalcWk(BaseResult br, SdJsdetailCustom sdJsdetailCustom) {

    // 已选定金“aa@bb,cc@dd”
    if (StringUtils.isNotEmpty(sdJsdetailCustom.getUseMoney())) {

      // 1、 拆分定金id和使用金额
      String[] yxdjArray = sdJsdetailCustom.getUseMoney().split(",");
      List<Map<String, Object>> djList = new ArrayList<>();

      // 用于合计
      BigDecimal chooseDj = BigDecimal.ZERO;
      for (String djobject : yxdjArray) {
        if (djobject.contains("@")) {

          String[] ysArray = djobject.split("@");
          Integer ysId = AesCbcUtil.decryptInt(ysArray[0]);
          BigDecimal ysMoney = new BigDecimal(ysArray[1]);
          chooseDj = chooseDj.add(ysMoney);

          Map<String, Object> dj = new HashMap<>();
          dj.put("ysId", ysId);
          dj.put("ysMoney", ysMoney);
          djList.add(dj);
        } else {
          br.setMsg(PropUtil.getMsg("M021"), false);
          OaUtil.rollBack();
          return br;
        }
      }

      // 2、判断合计所选金额跟总金额相同，做新增使用表数据
      if (chooseDj.compareTo(sdJsdetailCustom.getSsje()) == 0) {

        SdYssy sdYssy = new SdYssy();
        // 合同id
        sdYssy.setContractId(sdJsdetailCustom.getContractId());
        // 金额
        sdYssy.setMoney(sdJsdetailCustom.getSsje());
        // 类型：1、原车定金 2、调车定金 3、合同尾款 4、合同扣款
        sdYssy.setType(CodeUtil.THREE);
        // 状态：-1：销售待审 1、财务待审 2、使用 3、结算 4、退回
        sdYssy.setStatus(CodeUtil.THREE);
        // 是否挂起：1、正常 2、挂起
        sdYssy.setStop(CodeUtil.ONE);
        // 1：未结算 2：已结算 3：已退回 4：已冻结
        sdYssy.setYsStatus(CodeUtil.TWO);
        sdYssy.setCreateUid(sdJsdetailCustom.getJsUid());
        sdYssy.setCreateDate(sdJsdetailCustom.getJsDate());
        // 结算日期和结算人
        sdYssy.setJsUid(sdJsdetailCustom.getJsUid());
        sdYssy.setJsDate(sdJsdetailCustom.getJsDate());
        sdYssy.setDel(CodeUtil.ONE);

        // 新增预收使用
        this.getSdYssyMapper().insertSelective(sdYssy);

        // 3、用于判断是否显示记账，如果多个明细中有一个是1，则显示需要记账
        int ysIsuse = 2;
        for (Map<String, Object> djObj : djList) {

          // 查询预收原数据，如果使用数小于等于
          Integer ysId = (int) (djObj.get("ysId"));
          BigDecimal ysMoney = (BigDecimal) djObj.get("ysMoney");

          SdYs sdYs = this.getSdYsMapperCustom().selectForUpdate(ysId);
          if (sdYs != null && (ysMoney.compareTo(sdYs.getKymoney()) < 1)) {
            // 1、减掉已经使用的定金
            BigDecimal kyMoney = sdYs.getKymoney().subtract(ysMoney);
            if (kyMoney.compareTo(BigDecimal.ZERO) >= 0) {
              sdYs.setKymoney(kyMoney);
            }
            else {
              return br.rollBackNotice(br, PropUtil.getMsg("M021"));
            }

            // 2、剩余金额
            BigDecimal syMoney = NumUtil.nullToBigdecimal(sdYs.getSymoney()).subtract(ysMoney);
            if (syMoney.compareTo(BigDecimal.ZERO) >= 0) {
              sdYs.setSymoney(syMoney);
            }
            else {
              return br.rollBackNotice(br, PropUtil.getMsg("M021"));
            }

            // 3、结算金额
            sdYs.setJsmoney(NumUtil.nullToBigdecimal(sdYs.getJsmoney()).add(ysMoney));

            this.getSdYsMapper().updateByPrimaryKeySelective(sdYs);

            // 新增使用列表明细
            SdYssyList yssyList = new SdYssyList();
            yssyList.setYsId(sdYs.getId());
            yssyList.setYssyId(sdYssy.getId());
            yssyList.setMoney(ysMoney);
            // 1：未记账 2：已记账
            yssyList.setIsuse(sdYs.getIsuse());
            yssyList.setCreateUid(sdJsdetailCustom.getJsUid());
            yssyList.setCreateDate(sdJsdetailCustom.getJsDate());
            yssyList.setContractId(sdYssy.getContractId()); // 20220114 add
            this.getSdYssyListMapper().insertSelective(yssyList);

            if (sdYs.getIsuse() == 1) {
              ysIsuse = 1;
            }
          } else {
            return br.rollBackNotice(br, PropUtil.getMsg("M021"));
          }
        }

        // 如果明细中有一个显示为未记账，则使用显示未记账
        sdYssy.setIsuse(ysIsuse);
        // 修改预收使用的记账状态
        this.getSdYssyMapper().updateByPrimaryKey(sdYssy);
      } else {
        return br.rollBackNotice(br, PropUtil.getMsg("M021"));
      }
    } else {
      return br.rollBackNotice(br, PropUtil.getMsg("M021"));
    }

    return br;
  }

  /**
   * 验证结算完结
   * @param contract
   * @return
   */
  protected BaseResult checkJsWj(BaseResult br, SdContract contract) {

    Map<String, Object> kpSsMoney = this.sdJsdetailMapperCustom.selectKpSsMoney(contract.getId());
    // 1、判断已结算
    if (CollectionUtils.isEmpty(kpSsMoney)) {
      return br.returnMsg(br, "未查到结算信息！");
    }
    else {
      // 2、判断多收金额为零
      BigDecimal dsje = OaUtil.objToBigdecimal(kpSsMoney.get("dsje"));
      if (dsje.compareTo(BigDecimal.ZERO) == 0) {
        // 开票抬头
        /*String title = OaUtil.trimAllSpace(kpSsMoney.get("title"));
        String dfr = OaUtil.trimAllSpace(kpSsMoney.get("dfr"));
        // 若垫付人不为空，则已垫付人为准
        title = StringUtils.isEmpty(dfr) ? title : dfr;*/

        // 开票金额
        BigDecimal taxMoney = OaUtil.objToBigdecimal(kpSsMoney.get("taxAmount"));
        // 3、查询转账人公户结算总额
        BigDecimal ghMoney = this.sdContractMapperCustom.selectGhMoney(contract.getId());
        ghMoney = NumUtil.nullToBigdecimal(ghMoney);

        // 根据是否开票判断 1:开 2：不开
        if (null == contract.getJsType() || contract.getJsType() == 2) {
          if (ghMoney.compareTo(BigDecimal.ZERO) > 0) {
            return br.returnMsg(br, "无需开票,但公户打款为" + MoneyUtils.formatCny(ghMoney));
          }
        }
        else if (contract.getJsType() == 1) {
          if (ghMoney.compareTo(BigDecimal.ZERO) == 0) {
            return br.returnMsg(br, "公户打款为零！");
          }
          else {
            // 公户数据转型
            if (ghMoney.compareTo(taxMoney) > 0){
              return br.returnMsg(br, "公户金额大于开票金额！");
            }
            else if (ghMoney.compareTo(taxMoney) < 0){
              return br.returnMsg(br, "公户金额小于开票金额！");
            }
          }
        }
      }
      else if (dsje.compareTo(BigDecimal.ZERO) > 0) {
        return br.returnMsg(br, "多收款金额大于零！");
      }
      else if (dsje.compareTo(BigDecimal.ZERO) < 0) {
        return br.returnMsg(br, "多收款金额小于零！");
      }
    }
    return br;
  }

  public static void main(String[] args) {

    String source = "平邑县恒大农牧科技有限公司20261120005";
    String name = source.replaceAll("\\d+$","");
    String code = source.replaceAll("[\u4e00-\u9fa5]+","");
    System.out.println(name);
    System.out.println(code);

    /*String ab = "啊 二莲 富 大 厦a b￥￥%%…………@#￥@￥aaa 123 2  ";
    System.out.println(OaUtil.keepChineseOnly(ab));


    BigDecimal a = null;
    BigDecimal b = BigDecimal.ONE;
    System.out.println(a.add(b));
*/
    /*SdYs ys = new SdYs();
    ys.setJsmoney(null);
    SdYs ys2 = new SdYs();
    ys2.setJsmoney(new BigDecimal(20));
    System.out.println(ys.getJsmoney().add(ys2.getJsmoney()));*/

    Map<String, Object> yssyMap = new HashMap<>();
//    yssyMap.put("sheetData", yssyList);
//    yssyMap.put("sheetName", "sheet1");
    yssyMap.put("sheetHeader", Arrays.asList("序号,销售区域,合同号,类型,状态,合同定金,提报人,客户名称,转账人,定金明细,账号,到账日期".split(",")));
    yssyMap.put("sheetFilter", Arrays.asList("serNum,areaName,contractNo,type,status,money,ysUser,companyName,zzr,detailMoney,bank,indate".split(",")));

    String jsonStr = JSONObject.toJSONString(yssyMap);
    System.out.println(jsonStr);
  }

  /**
   * 根据合同id查询结算明细
   *
   * @param sdJsdetailCustom
   * @return
   */
  private List<SdJsdetail> queryJsdetail(SdJsdetailCustom sdJsdetailCustom) {
    return this.getSdJsdetailMapperCustom().selectByContractId(sdJsdetailCustom);
  }

  /**
   * 根据合同id查询结算明细
   *
   * @param cid
   * @return
   */
  @Override
  public String querySdJsdetail(Integer cid) {
    SdJsdetailCustom jsdetail = new SdJsdetailCustom();
    jsdetail.setContractId(cid);
    List<SdJsdetail> sdJsdetails = this.queryJsdetail(jsdetail);
    return JSON.toJSONString(sdJsdetails.get(0));
  }

  /**
   * 查询未记账预收
   *
   * @return
   */
  @Override
  public List<SdYsCustom> queryForJz() {
    return this.getSdYsMapperCustom().selectForJz();
  }

  /**
   * 预收记账
   *
   * @param sdYsCustom
   * @return
   */
  @Override
  public BaseResult updateJz(SdYsCustom sdYsCustom) {
    BaseResult br = new BaseResult(false);
    try {

      LogUtil.debug("待记账：" + JSON.toJSONString(sdYsCustom));
      int count = this.getSdYsMapperCustom().selectCountForJz(sdYsCustom);
      LogUtil.debug("========>>>查询待记账数量：" + count);
      if (count == sdYsCustom.getJzIds().length) {
        sdYsCustom.setJzDate(new Date());
        sdYsCustom.setIsuse(CodeUtil.TWO);
        int upCount = this.getSdYsMapperCustom().updateJzs(sdYsCustom);
        LogUtil.debug("========>>>修改记账数量：" + upCount);
        if (upCount > 0) {
          br.setStatus(true);
          br.setMsg(PropUtil.getMsg("M031"));
        } else {
          throw new Exception(PropUtil.getMsg("996"));
        }
      } else {
        br.setMsg(PropUtil.getMsg("M028", "待记账"));
      }
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
    }
    LogUtil.debug("提示信息：" + br.getMsg());

    return br;
  }

  /**
   * 根据定金ID查询使用该定价的合同定金使用明细
   *
   * @param id
   * @return
   */
  @Override
  public JSONArray queryHtDjDetail(Integer id) {
    List<SdYsCustom> sdYsCustomList = this.sdYsMapperCustom.selectHtDjDetail(id);

    JSONArray htDjArray = new JSONArray();
    JSONObject htDjHeader = new JSONObject();
    JSONArray djArray = new JSONArray();

    String contractNo = "";
    for (int i = 0; i < sdYsCustomList.size(); i++) {
      SdYsCustom ysCustom = sdYsCustomList.get(i);

      // 定金合同明细数量为1
      if (sdYsCustomList.size() == 1) {
        htDjHeader.put("contractNo", ysCustom.getContractNo());
        htDjHeader.put("dj", ysCustom.getDj());
        djArray.add(geHtDjDetail(ysCustom));

        htDjHeader.put("data", djArray);
        htDjArray.add(htDjHeader);
      } else {
        if (i == 0) {
          contractNo = ysCustom.getContractNo();
          htDjHeader.put("contractNo", ysCustom.getContractNo());
          htDjHeader.put("dj", ysCustom.getDj());
          // 定金明细
          djArray.add(geHtDjDetail(ysCustom));
        } else {
          if (contractNo.equals(ysCustom.getContractNo())) {
            djArray.add(geHtDjDetail(ysCustom));
            contractNo = ysCustom.getContractNo();
          } else {
            htDjHeader.put("data", djArray);
            htDjArray.add(htDjHeader);

            htDjHeader = new JSONObject();
            djArray = new JSONArray();
            htDjHeader.put("contractNo", ysCustom.getContractNo());
            htDjHeader.put("dj", ysCustom.getDj());
            djArray.add(geHtDjDetail(ysCustom));

            contractNo = ysCustom.getContractNo();
          }
        }

        if (i == (sdYsCustomList.size() - 1)) {
          htDjHeader.put("data", djArray);
          htDjArray.add(htDjHeader);
        }
      }
    }

    LogUtil.debug("放回数据：" + htDjArray.toJSONString());

    return htDjArray;
  }

  /**
   * 填充合同定金明细
   *
   * @param ysCustom
   * @return
   */
  private JSONObject geHtDjDetail(SdYsCustom ysCustom) {
    JSONObject htDjDetail = new JSONObject();
    htDjDetail.put("syMoney", ysCustom.getSyMoney().setScale(2, BigDecimal.ROUND_HALF_UP));
    htDjDetail.put("indate", DateUtil.formatDate(ysCustom.getIndate()));
    htDjDetail.put("bankName", ysCustom.getBankName());
    htDjDetail.put("zzr", ysCustom.getZzr());
    htDjDetail.put("title", ysCustom.getTitle());
    htDjDetail.put("rzMoney", ysCustom.getRzMoney());
    htDjDetail.put("id", ysCustom.getId());

    return htDjDetail;
  }

  /**
   * 查询合同结算和开票信息
   * @param contractCustom
   * @return
   */
  @Override
  public List<Map> queryContractJsKp(SdContractCustom contractCustom) {
    return this.sdContractMapperCustom.selectContractJsKp(contractCustom);
  }

  @Override
  public List<SdYsCustom> queryKyMoneyByContNo(String contractNo) {
    List<SdYsCustom> sdYsCustoms = this.sdYsMapperCustom.selectkyMoneyByContNo(contractNo);
    for (SdYsCustom ysCustom : sdYsCustoms
         ) {
      ysCustom.setIdStr(AesCbcUtil.encrypt(ysCustom.getId()));
    }
    return sdYsCustoms;
  }

  @Override
  public Map<String, Object> queryJsDetials(String contractNo) {

    Map<String, Object> model = new HashMap<>();
    // 1、查询结算明细
    SdJsdetailCustom jsdetail = this.sdJsdetailMapperCustom.selectJsDetail(contractNo);
    if (jsdetail != null) {
      jsdetail.setIdStr(AesCbcUtil.encrypt(jsdetail.getId()));
      model.put("jsDetail", jsdetail);
      model.put("wj", jsdetail.getWj() != null && jsdetail.getWj() == 1 ? 1 : 0);

      // 2、查询款项使用明细
      if (jsdetail.getContractId() != null) {
        List<Map<String, Object>> moneyDetails = this.sdJsdetailMapperCustom.selectJsMoneyDetail(jsdetail.getContractId());
        for (Map<String, Object> map: moneyDetails
             ) {
          map.put("listId", AesCbcUtil.encrypt(map.get("listId").toString()));
        }
        model.put("moneyDetails", moneyDetails);
      }
      else {
        model.put("msg", "原结算数据异常！");
      }
    }
    else {
      model.put("msg", "查无资料！");
    }

    return model;
  }

  @Override
  public BaseResult createJsBack(SdYssyListCustom yssyListCustom) {

    BaseResult br = new BaseResult();

    int flag = yssyListCustom.getFlag();
    int id = AesCbcUtil.decryptInt(yssyListCustom.getListOrd());
    // 1、查询使用明细
    SdYssyList sdYssyList = this.sdYssyListMapperCustom.selectByIdForUpdate(id);
    if (sdYssyList == null) {
      br.setMsgFalse("结算使用明细异常！");
    }
    else {
      // 2、查询结算明细
      SdJsdetail sdJsdetail = this.sdJsdetailMapperCustom.selectByContractId4Update(sdYssyList.getContractId());
      if (sdJsdetail == null) {
        br.setMsgFalse("结算主表数据丢失！");
      }
      else {

        // 4、更新使用表数据
        SdYssy sdYssy = this.sdYssyMapperCustom.selectById4Update(sdYssyList.getYssyId());
        if (sdYssy == null) {
          return br.rollBackNotice(br, "使用主表数据丢失！");
        }
        else {
          // 5、减掉退回或退款的金额
          BigDecimal newMoney = sdYssy.getMoney().subtract(sdYssyList.getMoney());
          if (newMoney.compareTo(BigDecimal.ZERO) < 0) {
            return br.rollBackNotice(br, "使用主表金额不能小于零！");
          }
          sdYssy.setMoney(newMoney);
          sdYssy.setDel(newMoney.compareTo(BigDecimal.ZERO) == 0 ? CodeUtil.TWO : CodeUtil.ONE);
          sdYssy.setUpdateDate(yssyListCustom.getUpdateDate());
          sdYssy.setUpdateUid(yssyListCustom.getUpdateUid());
          this.sdYssyMapper.updateByPrimaryKey(sdYssy);
          // 6、查询关联的预收表
          SdYsCustom ysCustom = this.sdYsMapperCustom.selectById4Udpate(sdYssyList.getYsId());

          if (ysCustom == null) {
            return br.rollBackNotice(br, "原预收主表数据丢失！");
          }

          // 判断金额类型为定金并且为销售使用
          if (ysCustom.getType() == 1 && sdYssy.getUseType() == 1) {
            // 7、判断定金类型为定金，则需要要调整合同明细中的定金金额
            SdContractList sdContractList = this.sdContractListMapperCustom.selectContractListIdByContId(sdYssyList.getContractId());
            if (sdContractList == null) {
              return br.rollBackNotice(br, "合同明细表数据丢失！");
            }
            BigDecimal dj = sdContractList.getDj();
            // 判断新预收使用金额=合同明细定金-退回金额
            if (newMoney.compareTo(dj.subtract(sdYssyList.getMoney())) == 0) {
              // 更改合同定金
              sdContractList.setDj(newMoney);
              this.sdContractListMapper.updateByPrimaryKey(sdContractList);

              // 更改结算定金
              sdJsdetail.setDj(newMoney);
              // 更改应收金额
              sdJsdetail.setYsje(sdJsdetail.getYsje().add(sdYssyList.getMoney()));
              // 更改实际应收
              sdJsdetail.setSjys(sdJsdetail.getSjys().add(sdYssyList.getMoney()));
            }
            else {
              return br.rollBackNotice(br,"合同明细中新定金与退回定金不符！差值为："+newMoney.subtract(dj.subtract(sdYssyList.getMoney())).toString());
            }
          }
          else {
            // 实收金额
            sdJsdetail.setSsje(sdJsdetail.getSsje().subtract(sdYssyList.getMoney()));
          }
          // 多收金额
          sdJsdetail.setDsje(sdJsdetail.getDsje().subtract(sdYssyList.getMoney()));

          this.sdJsdetailMapper.updateByPrimaryKey(sdJsdetail);

          // flag: 1 退回，可用； 2 退款，不能用
          switch (flag) {
            case 1:
              // 结算退回
              // 2退回； 3扣除；4退款
              sdYssyList.setType1(CodeUtil.TWO);
              // 增加可用金额
              ysCustom.setKymoney(ysCustom.getKymoney().add(sdYssyList.getMoney()));
              // 剩余金额
              ysCustom.setSymoney(ysCustom.getSymoney().add(sdYssyList.getMoney()));
              System.out.println("计算完成后"+ysCustom.getSyMoney());
              // 结算
              ysCustom.setJsmoney(ysCustom.getJsmoney().subtract(sdYssyList.getMoney()));
              break;
            case 2:
              // 已结算款退款
              sdYssyList.setType1(CodeUtil.FOUR);
              // 退回
              ysCustom.setThmoney(OaUtil.objToBigdecimal(ysCustom.getThmoney()).add(sdYssyList.getMoney()));
              // 结算
              ysCustom.setJsmoney(ysCustom.getJsmoney().subtract(sdYssyList.getMoney()));
              break;
            default:
              return br.rollBackNotice(br,"前端flag数据异常");
          }
          // 8、更新预收主表
          ysCustom.setUpdateDate(sdYssyList.getUpdateDate());
          ysCustom.setUpdateUid(sdYssyList.getCreateUid());
          this.sdYsMapper.updateByPrimaryKey(ysCustom);

          // 9、删除结算明细
          sdYssyList.setDel(CodeUtil.TWO);
          sdYssyList.setUpdateDate(yssyListCustom.getUpdateDate());
          sdYssyList.setUpdateUid(yssyListCustom.getUpdateUid());
          this.sdYssyListMapper.updateByPrimaryKey(sdYssyList);

          // 10、验证结算完结
          SdContractCustom contractCustom = this.sdContractMapperCustom.selectByIdForUpdate(sdYssyList.getContractId());
          if (contractCustom == null) {
            return br.rollBackNotice(br,"合同主表数据丢失！");
          }

          br = this.checkJsWj(br, contractCustom);
          if (br.getStatus()) {
            contractCustom.setWj(CodeUtil.ONE);
            contractCustom.setWjDate(sdYssyList.getUpdateDate());
            this.sdContractMapper.updateByPrimaryKey(contractCustom);
          }
          else {
            contractCustom.setWj(CodeUtil.TWO);
            contractCustom.setWjDate(null);
            this.sdContractMapper.updateByPrimaryKey(contractCustom);
          }
        }
      }
    }
    return br;
  }

  @Override
  public BaseResult createJsAdd(JSONObject jsonObject) {

    BaseResult br = new BaseResult();

    String jsStr = jsonObject.getString("jsStr");
    if (StringUtils.isEmpty(jsStr)) {
      return  br.returnMsg(br,"结算ID回传失败！");
    }

    // 查看结算明细
    SdJsdetail sdJsdetail = this.sdJsdetailMapperCustom.selectById4Update(AesCbcUtil.decryptInt(jsStr));
    if (sdJsdetail == null) {
      return  br.returnMsg(br,"结算明细表丢失！");
    }

    // 所选金额为
    BigDecimal useMoney = jsonObject.getBigDecimal("useMoney");
    if (useMoney == null) {
      return  br.returnMsg(br,"所选使用金额丢失！");
    }

    // 预收id为
    String ysStr = jsonObject.getString("ysStr");
    if (ysStr == null) {
      return  br.returnMsg(br,"所选预收ID丢失！");
    }

    // 查询预收主表
    SdYsCustom ysCustom = this.sdYsMapperCustom.selectById4Udpate(AesCbcUtil.decryptInt(ysStr));
    if (ysCustom == null) {
      return  br.returnMsg(br,"预收主表丢失！");
    }

    // 判断使用金额不大于可用金额
    BigDecimal kyMoney = ysCustom.getKymoney().subtract(useMoney);
    if (kyMoney.compareTo(BigDecimal.ZERO) < 0) {
      return br.returnMsg(br,"所选金额大于可用金额！");
    }

    // 1、新增预收使用
    SdYssy sdYssy = new SdYssy();
    // 合同id
    sdYssy.setContractId(sdJsdetail.getContractId());
    // 金额
    sdYssy.setMoney(useMoney);
    // 类型：1、原车定金 2、调车定金 3、合同尾款 4、合同扣款
    sdYssy.setType(ysCustom.getType());
    // 状态：-1：销售待审 1、财务待审 2、使用 3、结算 4、退回
    sdYssy.setStatus(CodeUtil.THREE);
    // 是否挂起：1、正常 2、挂起
    sdYssy.setStop(CodeUtil.ONE);
    // 1：未结算 2：已结算 3：已退回 4：已冻结
    sdYssy.setYsStatus(CodeUtil.TWO);
    sdYssy.setIsuse(ysCustom.getIsuse());
    sdYssy.setRemark("结算追加");
    sdYssy.setCreateUid(jsonObject.getInteger("uid"));
    sdYssy.setCreateDate(new Date());
    // 结算日期和结算人
    sdYssy.setJsUid(sdYssy.getCreateUid());
    sdYssy.setJsDate(sdYssy.getCreateDate());
    sdYssy.setDel(CodeUtil.ONE);
    // 增加使用人类型261128 1:销售 2：财务
    sdYssy.setUseType(CodeUtil.TWO);
    this.sdYssyMapper.insert(sdYssy);

    // 2、新增预收使用明细
    SdYssyList yssyList = new SdYssyList();
    yssyList.setYsId(ysCustom.getId());
    yssyList.setYssyId(sdYssy.getId());
    yssyList.setMoney(useMoney);
    yssyList.setContractId(sdJsdetail.getContractId());
    yssyList.setType1(CodeUtil.ONE);
    yssyList.setIsuse(sdYssy.getIsuse());
    yssyList.setDel(CodeUtil.ONE);
    yssyList.setCreateUid(sdYssy.getCreateUid());
    yssyList.setCreateDate(sdYssy.getCreateDate());
    // 增加使用人类型261128 1:销售 2：财务
    yssyList.setUseType(CodeUtil.TWO);
    this.sdYssyListMapper.insert(yssyList);

    ysCustom.setKymoney(kyMoney);
    ysCustom.setSymoney(ysCustom.getSymoney().subtract(useMoney));
    ysCustom.setJsmoney(NumUtil.nullToBigdecimal(ysCustom.getJsmoney()).add(useMoney));
    ysCustom.setUpdateUid(sdYssy.getCreateUid());
    ysCustom.setUpdateDate(sdYssy.getCreateDate());
    this.sdYsMapper.updateByPrimaryKey(ysCustom);

    // 3、结算表
    sdJsdetail.setSsje(sdJsdetail.getSsje().add(useMoney));
    sdJsdetail.setDsje(sdJsdetail.getDsje().add(useMoney));
    this.sdJsdetailMapper.updateByPrimaryKey(sdJsdetail);

    SdContractCustom contractCustom = this.sdContractMapperCustom.selectByIdForUpdate(sdJsdetail.getContractId());
    br = checkJsWj(br, contractCustom);
    if (br.getStatus()) {
      contractCustom.setWj(CodeUtil.ONE);
      contractCustom.setWjDate(sdYssy.getCreateDate());
      this.sdContractMapper.updateByPrimaryKey(contractCustom);
    }
    else {
      contractCustom.setWj(CodeUtil.TWO);
      contractCustom.setWjDate(null);
      this.sdContractMapper.updateByPrimaryKey(contractCustom);
    }

    return br;
  }

  @Override
  public BaseResult updateJs(JSONObject jsonObject) {
    BaseResult br = new BaseResult();
    String idStr = jsonObject.getString("jsStr");
    if (StringUtils.isEmpty(idStr)) {
      return br.returnMsg(br, "结算id数据丢失！");
    }

    SdJsdetail sdJsdetail = this.sdJsdetailMapperCustom.selectById4Update(AesCbcUtil.decryptInt(idStr));
    if (sdJsdetail == null) {
      return br.returnMsg(br, "结算数据丢失！");
    }

    sdJsdetail.setJsBz(jsonObject.getString("jsBz"));
    sdJsdetail.setDfr(OaUtil.trimAllSpace(jsonObject.getString("dfr")));
    sdJsdetail.setJsUid(jsonObject.getInteger("uid"));
    sdJsdetail.setJsDate(new Date());
    this.sdJsdetailMapper.updateByPrimaryKey(sdJsdetail);

    return br;
  }

  @Override
  public BaseResult createJsQzWj(JSONObject jsonObject) {
    BaseResult br = new BaseResult();

    String idStr = jsonObject.getString("jsStr");
    if (StringUtils.isEmpty(idStr)) {
      return br.returnMsg(br, "结算id数据丢失！");
    }

    SdJsdetail sdJsdetail = this.sdJsdetailMapperCustom.selectById4Update(AesCbcUtil.decryptInt(idStr));
    if (sdJsdetail == null) {
      return br.returnMsg(br, "结算数据丢失！");
    }

    sdJsdetail.setJsBz(jsonObject.getString("jsBz"));
    sdJsdetail.setDfr(OaUtil.trimAllSpace(jsonObject.getString("dfr")));
    sdJsdetail.setQzwjUid(jsonObject.getInteger("uid"));
    sdJsdetail.setQzwjDate(new Date());
    this.sdJsdetailMapper.updateByPrimaryKey(sdJsdetail);

    SdContractCustom contractCustom = this.sdContractMapperCustom.selectByIdForUpdate(sdJsdetail.getContractId());
    contractCustom.setWj(CodeUtil.ONE);
    contractCustom.setWjDate(sdJsdetail.getQzwjDate());
    this.sdContractMapper.updateByPrimaryKey(contractCustom);

    return br;
  }

  @Override
  public BaseResult createYsTk(JSONObject jsonObject) {

    BaseResult br = new BaseResult();
    String idStr = jsonObject.getString("ysId");
    if (StringUtils.isEmpty(idStr)) {
      return br.returnMsg(br, "预收id数据丢失！");
    }
    BigDecimal tkMoney = OaUtil.objToBigdecimal(jsonObject.getString("tkMoney"));
    if (tkMoney.compareTo(BigDecimal.ZERO) <= 0) {
      return br.returnMsg(br, "退款金额不能小于等于零！");
    }

    SdYsCustom ysCustom = this.sdYsMapperCustom.selectById4Udpate(Integer.valueOf(idStr));
    if (ysCustom == null) {
      return br.returnMsg(br, "预收数据丢失！");
    }

    if (tkMoney.compareTo(ysCustom.getKymoney()) > 0) {
      return br.returnMsg(br, "退款金额不能大于可用金额【"+ysCustom.getKymoney()+"】！");
    }

    ysCustom.setKymoney(ysCustom.getKymoney().subtract(tkMoney));
    ysCustom.setThmoney(OaUtil.objToBigdecimal(ysCustom.getThmoney()).add(tkMoney));
    ysCustom.setUpdateDate(new Date());
    ysCustom.setUpdateUid(jsonObject.getInteger("uid"));
    this.sdYsMapper.updateByPrimaryKey(ysCustom);
    br.setMsg("退款【"+MoneyUtils.formatCny(tkMoney)+"】成功！");
    return br;
  }
}
