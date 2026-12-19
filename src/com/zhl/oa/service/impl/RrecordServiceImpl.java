package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.mapper.SdRrecordMapper;
import com.zhl.oa.mapper.SdRrecordPersonMapper;
import com.zhl.oa.mapper.SdSpListMapper;
import com.zhl.oa.mapper.SdSpLogMapper;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.RrecordService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @ProjectName: oa
 * @Package: com.zhl.oa.service.impl
 * @ClassName: RrecordServiceImpl
 * @Author: zhl
 * @Description:
 * @Date: 2021-03-30 10:16
 */
public class RrecordServiceImpl implements RrecordService {

  private SdRrecordMapper sdRrecordMapper;
  private SdRrecordPersonMapper sdRrecordPersonMapper;
  private SdRrecordMapperCustom sdRrecordMapperCustom;
  private SdRrecordPersonMapperCustom sdRrecordPersonMapperCustom;
  private CommonService commonService;
  private SdSpListMapperCustom sdSpListMapperCustom;
  private SdSpListMapper sdSpListMapper;
  private GateMapperCustom gateMapperCustom;
  private SdSpLogMapper sdSpLogMapper;
  private SdSpLogMapperCustom sdSpLogMapperCustom;

  public SdSpLogMapperCustom getSdSpLogMapperCustom() {
    return sdSpLogMapperCustom;
  }

  public void setSdSpLogMapperCustom(SdSpLogMapperCustom sdSpLogMapperCustom) {
    this.sdSpLogMapperCustom = sdSpLogMapperCustom;
  }

  public SdSpLogMapper getSdSpLogMapper() {
    return sdSpLogMapper;
  }

  public void setSdSpLogMapper(SdSpLogMapper sdSpLogMapper) {
    this.sdSpLogMapper = sdSpLogMapper;
  }

  public SdSpListMapper getSdSpListMapper() {
    return sdSpListMapper;
  }

  public void setSdSpListMapper(SdSpListMapper sdSpListMapper) {
    this.sdSpListMapper = sdSpListMapper;
  }

  public GateMapperCustom getGateMapperCustom() {
    return gateMapperCustom;
  }

  public void setGateMapperCustom(GateMapperCustom gateMapperCustom) {
    this.gateMapperCustom = gateMapperCustom;
  }

  public SdSpListMapperCustom getSdSpListMapperCustom() {
    return sdSpListMapperCustom;
  }

  public void setSdSpListMapperCustom(SdSpListMapperCustom sdSpListMapperCustom) {
    this.sdSpListMapperCustom = sdSpListMapperCustom;
  }

  public CommonService getCommonService() {
    return commonService;
  }

  public void setCommonService(CommonService commonService) {
    this.commonService = commonService;
  }

  public SdRrecordPersonMapperCustom getSdRrecordPersonMapperCustom() {
    return sdRrecordPersonMapperCustom;
  }

  public void setSdRrecordPersonMapperCustom(SdRrecordPersonMapperCustom sdRrecordPersonMapperCustom) {
    this.sdRrecordPersonMapperCustom = sdRrecordPersonMapperCustom;
  }

  public SdRrecordMapper getSdRrecordMapper() {
    return sdRrecordMapper;
  }

  public void setSdRrecordMapper(SdRrecordMapper sdRrecordMapper) {
    this.sdRrecordMapper = sdRrecordMapper;
  }

  public SdRrecordPersonMapper getSdRrecordPersonMapper() {
    return sdRrecordPersonMapper;
  }

  public void setSdRrecordPersonMapper(SdRrecordPersonMapper sdRrecordPersonMapper) {
    this.sdRrecordPersonMapper = sdRrecordPersonMapper;
  }

  public SdRrecordMapperCustom getSdRrecordMapperCustom() {
    return sdRrecordMapperCustom;
  }

  public void setSdRrecordMapperCustom(SdRrecordMapperCustom sdRrecordMapperCustom) {
    this.sdRrecordMapperCustom = sdRrecordMapperCustom;
  }

  /**
   * 新增返利备案
   *
   * @param rrecordCustom
   * @return
   */
  public BaseResult createRrecord(SdRrecordCustom rrecordCustom) {

    BaseResult baseResult = new BaseResult();
    if (this.sdRrecordMapperCustom.selectCountByCompany(rrecordCustom.getCompany()) > 0) {
      baseResult.setStatus(false);
      baseResult.setMsg(PropUtil.getMsg("M100", "该公司备案"));
      return baseResult;
    }

    try {
      // 备案编号
      rrecordCustom.setRno(this.getMaxRNo());
      // 删除状态：正常
      rrecordCustom.setDel(CodeUtil.ONE);
      // 版本
      rrecordCustom.setVersion(CodeUtil.ONE);
      // 审批状态：待审0，通过1，不过2
      rrecordCustom.setState(CodeUtil.ZERO);
      // 版本号
      rrecordCustom.setVersion(CodeUtil.ONE);
      // 返利: 整车返利,单车返利,上装返利
//      rrecordCustom.setRrecord(rrecordCustom.getZcfl() + "," + rrecordCustom.getDcfl() + "," + rrecordCustom.getSzfl());
      rrecordCustom.setRrecord(rrecordCustom.getXbfl() + ","  +rrecordCustom.getZcfl() + "," + rrecordCustom.getDcfl() + "," + rrecordCustom.getSzfl());
      LogUtil.debug("公司备注：" + rrecordCustom.toString());
      this.sdRrecordMapper.insert(rrecordCustom);

      Map map = new HashMap<>();
      map.put("recordId", rrecordCustom.getId());
      baseResult.setData(map);

      // 新增个人返利
      this.createRecordPerson(rrecordCustom);

      baseResult.setMsg(PropUtil.getMsg("M001", "返利备案"));
    } catch (Exception e) {
      baseResult.setStatus(false);
      if (StringUtils.isEmpty(baseResult.getMsg())) {
        baseResult.setMsg(OaUtil.rollBack(e));
      }
    }

    return baseResult;
  }

  /**
   * 新增个人返利
   *
   * @param rrecordCustom
   * @return
   */
  private void createRecordPerson(SdRrecordCustom rrecordCustom) {

    if (rrecordCustom.getPersonList() != null) {
      String[] personList = rrecordCustom.getPersonList();
      LogUtil.debug("个人备案个数:" + personList.length);

      for (int i = 0; i < personList.length - 1; i++) {
        JSONObject jsonPerson = (JSONObject) JSONObject.parse(rrecordCustom.getPersonList()[i]);
        SdRrecordPerson rrecordPerson = new SdRrecordPerson();
        // 备案id
        rrecordPerson.setRecordId(rrecordCustom.getId());
        // 个人id
        rrecordPerson.setBperson(jsonPerson.getInteger("bperson"));
        //姓名
        rrecordPerson.setBname(jsonPerson.getString("bname"));
        //手机号
        rrecordPerson.setBmobile(jsonPerson.getString("bmobile"));
        // 个人身份证号
        rrecordPerson.setIdNum(jsonPerson.getString("idNum"));
        // 个人账号或微信
        rrecordPerson.setBankId(jsonPerson.getString("bankId"));
        // 返利： 新国标, 板簧车,单车,上装
        rrecordPerson.setRrecord(jsonPerson.getString("pxbfl") + "," + jsonPerson.getString("pzcfl") + "," + jsonPerson.getString("pdcfl") + "," + jsonPerson.getString("pszfl"));
        // 删除状态
        rrecordPerson.setDel(CodeUtil.ONE);
        // 版本号
        rrecordPerson.setVersion(CodeUtil.ONE);
        // 新增人员、日期
        rrecordPerson.setCreateDate(rrecordCustom.getCreateDate());
        rrecordPerson.setCreateUid(rrecordCustom.getCreateUid());

        // 新增个人备案
        this.sdRrecordPersonMapper.insert(rrecordPerson);
        LogUtil.debug(rrecordPerson.toString());
      }
    }
  }

  /**
   * 获取最大返利编号
   * 20210330
   */
  private String getMaxRNo() {

    // 根据当前日期查询最大编号
    String rNo = this.getSdRrecordMapperCustom().selectMaxRNo(DateUtil.formatDateUnPattern());

    if (rNo == null) {
      rNo = DateUtil.formatDateUnPattern() + "001";
    } else {
      rNo = rNo.substring(0, 2) + (Integer.valueOf(rNo.substring(2)) + 1);

    }
    return rNo;
  }

  /**
   * 20210428
   * 修改返利备案
   *
   * @param rrecordCustom
   * @return
   */
  @Override
  public BaseResult updateRrecord(SdRrecordCustom rrecordCustom) {

    BaseResult baseResult = new BaseResult();

    try {
      // 根据id查询经销商返利备案
      SdRrecord sdRrecord = this.getSdRrecordMapper().selectByPrimaryKey(rrecordCustom.getId());

      // 判断返利备案是否存在
      if (sdRrecord == null) {
        baseResult.setStatus(false);
        baseResult.setMsg(PropUtil.getMsg("M028", "返利备案"));
        return baseResult;
      }
      else {
        sdRrecord.setCompany(rrecordCustom.getCompany());
        sdRrecord.setArea(rrecordCustom.getArea());
        sdRrecord.setRperson(rrecordCustom.getRperson());
        sdRrecord.setRname(rrecordCustom.getRname());
        sdRrecord.setMobile1(rrecordCustom.getMobile1());
        sdRrecord.setMobile2(rrecordCustom.getMobile2());
        sdRrecord.setSalesUid(rrecordCustom.getSalesUid());
        sdRrecord.setLegalPerson(rrecordCustom.getLegalPerson());
        sdRrecord.setRrecord(rrecordCustom.getXbfl()+","+rrecordCustom.getZcfl() + "," + rrecordCustom.getDcfl() + "," + rrecordCustom.getSzfl());
        sdRrecord.setRemark(rrecordCustom.getRemark());
        sdRrecord.setState(CodeUtil.ZERO);
        sdRrecord.setCurrentAudit(null);
        sdRrecord.setUpdateUid(rrecordCustom.getUpdateUid());
        sdRrecord.setUpdateDate(rrecordCustom.getUpdateDate());

        // 修改经销商返利备案
        this.getSdRrecordMapper().updateByPrimaryKey(sdRrecord);
        // 修改个人返利备案
        this.updateRrperson(rrecordCustom, sdRrecord.getVersion());
      }

      baseResult.setMsg(PropUtil.getMsg("M002", "返利备案"));
      Map<String, Object> map = new HashMap<>();
      map.put("recordId", sdRrecord.getId());
      baseResult.setData(map);
    } catch (Exception e) {
      baseResult.setStatus(false);
      baseResult.setMsg(OaUtil.rollBack(e));
    }

    return baseResult;
  }

  /**
   * 20210429
   * 修改个人返利备案
   * @param rrecordCustom
   * @param version 备案版本号
   */
  private void updateRrperson(SdRrecordCustom rrecordCustom, Integer version) {

    // 根据经销商返利id查询个人返利
    SdRrecordPersonCustom rrecordPersonCustom = new SdRrecordPersonCustom();
    rrecordPersonCustom.setDel(CodeUtil.ONE);
    rrecordPersonCustom.setRecordId(rrecordCustom.getId());
    List<SdRrecordPersonCustom> sdRrecordPersonList = this.getSdRrecordPersonMapperCustom().selectByRrecordId(rrecordPersonCustom);

    if (sdRrecordPersonList.size() > 0 && rrecordCustom.getPersonList() != null) {

      String[] personList = rrecordCustom.getPersonList();
      LogUtil.debug("个人备案个数:" + personList.length);

      List<SdRrecordPerson> sdRrecordPersonListUpdat = new ArrayList<>();
      for (int i = 0; i < personList.length - 1; i++) {
        JSONObject jsonPerson = (JSONObject) JSONObject.parse(rrecordCustom.getPersonList()[i]);
        SdRrecordPerson rrecordPerson = new SdRrecordPerson();

        Integer bpId = jsonPerson.getInteger("bpId");
        // 若个人备案id为null， 则新增个人返利备案
        if (bpId == null) {
          this.updatePersonToCreate(rrecordCustom, jsonPerson, version);
        }
        else {
          // 若当前个人备案id在已备案的列表中，则修改并且从列表中清空
          for (int j = 0; j < sdRrecordPersonList.size(); j++) {
            SdRrecordPersonCustom rpc = sdRrecordPersonList.get(j);
            if (bpId.equals(rpc.getId())) {

              // 个人id
              rpc.setBperson(jsonPerson.getInteger("bperson"));
              //姓名
              rpc.setBname(jsonPerson.getString("bname"));
              //手机号
              rpc.setBmobile(jsonPerson.getString("bmobile"));
              // 个人身份证号
              rpc.setIdNum(jsonPerson.getString("idNum"));
              // 个人账号或微信
              rpc.setBankId(jsonPerson.getString("bankId"));
              // 返利： 整车,单车,上装
              rpc.setRrecord(jsonPerson.getString("pzcfl") + "," + jsonPerson.getString("pdcfl") + "," + jsonPerson.getString("pszfl"));
              // 修改人员
              rpc.setUpdateDate(rrecordCustom.getUpdateDate());
              // 修改日期
              rpc.setUpdateUid(rrecordCustom.getUpdateUid());

              // 修改个人备案
              this.getSdRrecordPersonMapper().updateByPrimaryKeySelective(rpc);

              // 清除此对象
              sdRrecordPersonList.remove(j);
            }
          }

          // 如果修改完成后，已备案列表中还存在，说明此备案需要删除
          if (sdRrecordPersonList.size() > 0) {
            for (SdRrecordPersonCustom rpc : sdRrecordPersonList
                 ) {
              // 状态改为删除
              rpc.setDel(CodeUtil.TWO);
              // 修改人员
              rpc.setUpdateDate(rrecordCustom.getUpdateDate());
              // 修改日期
              rpc.setUpdateUid(rrecordCustom.getUpdateUid());

              // 修改个人备案
              this.getSdRrecordPersonMapper().updateByPrimaryKeySelective(rpc);
            }
          }
        }
      }
    }
  }

  /**
   * 20210429
   * 修改备案时新增个人返利
   * @param rrecordCustom
   * @param jsonPerson
   * @param version
   */
  private void updatePersonToCreate(SdRrecordCustom rrecordCustom, JSONObject jsonPerson, Integer version) {

    SdRrecordPerson rrecordPerson = new SdRrecordPerson();

    // 备案经销商id
    rrecordPerson.setRecordId(rrecordCustom.getId());
    // 版本号
    rrecordPerson.setVersion(version);
    // 删除状态
    rrecordPerson.setDel(CodeUtil.ONE);
    // 个人id
    rrecordPerson.setBperson(jsonPerson.getInteger("bperson"));
    //姓名
    rrecordPerson.setBname(jsonPerson.getString("bname"));
    //手机号
    rrecordPerson.setBmobile(jsonPerson.getString("bmobile"));
    // 个人身份证号
    rrecordPerson.setIdNum(jsonPerson.getString("idNum"));
    // 个人账号或微信
    rrecordPerson.setBankId(jsonPerson.getString("bankId"));
    // 返利： 整车,单车,上装
    rrecordPerson.setRrecord(jsonPerson.getString("pzcfl") + "," + jsonPerson.getString("pdcfl") + "," + jsonPerson.getString("pszfl"));
    // 新增人员
    rrecordPerson.setCreateUid(rrecordCustom.getCreateUid());
    // 新增日期
    rrecordPerson.setCreateDate(rrecordCustom.getCreateDate());

    this.getSdRrecordPersonMapper().insert(rrecordPerson);
  }

  /**
   * 根据条件查询返利
   *
   * @param sdRrecordCustom
   * @return
   */
  @Override
  public List<SdRrecordCustom> getRrecordByParam(SdRrecordCustom sdRrecordCustom) {

    // 组合查询条件(查看权限）
    String baR = sdRrecordCustom.getSdRoles().getBaR();
    if (null != baR) {
      sdRrecordCustom.setCreateUids(this.getCommonService().getQueryPart(baR));
    }
    else {
      return new ArrayList<>();
    }

    // 判断是否查询待我审批的,如果当前登录者的id在第一审批人中，则查询所有待审为null的，否则查询当前登录者待审的
    if (sdRrecordCustom.getSpr() == CodeUtil.ONE) {
      String dyspr = PropUtil.getString("BA.DYSPR");
      String[] dysprs = dyspr.split(",");
      boolean flag = true;
      for (String sprId: dysprs
           ) {
        if (sprId.equals(sdRrecordCustom.getLoginUid().toString())) {
          flag = false;
          break;
        }
      }
      if (flag) {
        sdRrecordCustom.setCurrentAudit(sdRrecordCustom.getLoginUid());
      }
    }

    LogUtil.debug("state值："+sdRrecordCustom.getState());
    sdRrecordCustom.setState(sdRrecordCustom.getState());
    List<SdRrecordCustom> resultRrecord = this.sdRrecordMapperCustom.selectByParam(sdRrecordCustom);
    LogUtil.debug(resultRrecord.toString());

    return resultRrecord;
  }

  /**
   * 根据条件查询返利明细
   * @param sdRrecordCustom
   * @return
   */
  public SdRrecordCustom queryBADetail(SdRrecordCustom sdRrecordCustom){

    sdRrecordCustom.setDel(CodeUtil.ONE);
    List<SdRrecordCustom> rrecordDetail = this.getSdRrecordMapperCustom().selectByParam(sdRrecordCustom);
    SdRrecordCustom rrecordCustom = new SdRrecordCustom();
    if (rrecordDetail.size() >0) {
      SdRrecordPersonCustom personCustom = new SdRrecordPersonCustom();
      personCustom.setDel(CodeUtil.ONE);
      personCustom.setRecordId(sdRrecordCustom.getId());
      List<SdRrecordPersonCustom> personList = this.getSdRrecordPersonMapperCustom().selectByRrecordId(personCustom);

      rrecordCustom = rrecordDetail.get(0);
      rrecordCustom.setRrPersonList(personList);
    }
    return rrecordCustom;
  }

  /**
   * 20210423
   * 跟条件查询当前审批人
   *
   * @param sdSpListCustom
   * @return
   */
  @Override
  public SdSpListCustom getCurrentAudits(SdSpListCustom sdSpListCustom) {

    // 若当前审批人为空，查询ord=1的数据，若不为空查询roles包含当前审批人的数据，获取next字段，做为查询条件查询下级审批人。
    /**
     * 用于匹配当前审批人的查询条件
     */
    sdSpListCustom.setLeftRole(sdSpListCustom.getRoles());
    sdSpListCustom.setRightRole(sdSpListCustom.getRoles());
    sdSpListCustom.setBoothRole(sdSpListCustom.getRoles());

    SdSpListCustom currentSpAudit = new SdSpListCustom();

    // 当前审审批人信息
    currentSpAudit = this.getSdSpListMapperCustom().selectCurrentSp(sdSpListCustom);
    LogUtil.debug("当前审审批人信息:::"+currentSpAudit);

    // 若当前审批人信息不为null，则状态显示正常
    if (currentSpAudit != null) {
      currentSpAudit.setStatus(true);

      // 如果下级审批人next为0，则审批结束
      if (currentSpAudit.getNext() == CodeUtil.ZERO) {
        currentSpAudit.setEnd(true);
      }
      else {
        // 根据下级审id查询，下级审批人信息
        SdSpList sdSpList = this.getSdSpListMapper().selectByPrimaryKey(currentSpAudit.getNext());
        if (sdSpList != null) {
          currentSpAudit.setListGate(this.getGateMapperCustom().selectByIds(sdSpList.getRoles()));
        }
      }
    }

    return currentSpAudit;
  }

  /**
   * 20210425
   * 新增备案审批
   *
   * @param rrecordCustom
   * @param spLogCustom
   * @param sdSpList
   * @return
   */
  @Override
  public BaseResult createBaSP(SdRrecordCustom rrecordCustom, SdSpLogCustom spLogCustom, SdSpList sdSpList) {

    BaseResult baseResult = new BaseResult();
    try {
      // 根据回传id查询备案主表
      SdRrecord sdRrecord = this.getSdRrecordMapper().selectByPrimaryKey(rrecordCustom.getId());

      // 审批结果若为2（否），备案状态改为审核不过2，当前审批人为null
      if (spLogCustom.getSpjg() == CodeUtil.TWO) {
        sdRrecord.setState(CodeUtil.TWO);
        sdRrecord.setCurrentAudit(null);
        this.getSdRrecordMapper().updateByPrimaryKey(sdRrecord);
      }
      else if (spLogCustom.getSpjg() == CodeUtil.ONE) {
        // 更新当前审批人,实际为下级审批人；若为1，则审批结束
        sdRrecord.setCurrentAudit(spLogCustom.getXjsp());


        // 若下级审批listId为0，则审批流程结束，备案状态调整为1通过，并更新审批通过日期
        if (sdSpList.getNext() == 0) {
          sdRrecord.setState(CodeUtil.ONE);
          sdRrecord.setThroughDate(spLogCustom.getSpDate());
        }
        this.getSdRrecordMapper().updateByPrimaryKey(sdRrecord);
      }

      // 新增审批记录表
      spLogCustom.setFunId(sdRrecord.getId());
      this.getSdSpLogMapper().insert(spLogCustom);
    }
    catch (Exception e) {
      baseResult.setMsg(OaUtil.rollBack(e));
    }
    return baseResult;
  }

  /**
   * 20210426
   * 根据备案id查询审批记录
   *
   * @param funId
   * @return
   */
  @Override
  public List<SdSpLogCustom> getSpLogByFunId(Integer funId) {

    return this.getSdSpLogMapperCustom().selectSpLogByFunId(funId);
  }

  /**
   * 根据条件查询备案的公司和返利金额
   *
   * @param json
   * @return
   */
  @Override
  public Map<String, Integer> getBAMoney(JSONObject json) {

    Integer recordId = json.getInteger("company");
    Integer flag = json.getInteger("flag");

    // 根据公司ID查询最新审核通过的备案信息，并且返回备案金额
    SdRrecordCustom rrecordCustom = this.getSdRrecordMapperCustom().selectMoney(recordId);

    Map<String, Integer> map = new HashMap<>();
    Integer cMoney = 0;
    Integer pMoney = 0;

    if (rrecordCustom != null) {

      String[] crecordArray = rrecordCustom.getRrecord().split(",");
      cMoney = getMoney(flag, crecordArray);

      // 根据公司ID和个人姓名查询，个人备案返利金额
      SdRrecordPersonCustom rrecordPersonCustom = new SdRrecordPersonCustom();
      rrecordPersonCustom.setRecordId(rrecordCustom.getId());
      rrecordPersonCustom.setBname(json.getString("person"));
      SdRrecordPersonCustom rrecordPersonCustom1 = this.getSdRrecordPersonMapperCustom().selectMoney(rrecordPersonCustom);
      if (rrecordPersonCustom1 != null) {
        String[] precordArray = rrecordPersonCustom1.getRrecord().split(",");
        pMoney = getMoney(flag, precordArray);
      }
    }

    map.put("cMoney", cMoney);
    map.put("pMoney", pMoney);
    return map;
  }

  /**
   * 根据不同情况返回返利金额
   * @param flag
   * @param recordArray
   * @return
   */
  private Integer getMoney(Integer flag, String[] recordArray) {
    int record = 0;
    switch (flag) {
        // 新国标
      case 0 :
        record = Integer.parseInt(recordArray[0]);
        break;
        // 板簧和骨架车
      case 1 :
        record = Integer.parseInt(recordArray[1]);
        break;
        // 单车
      case 2 :
        record = Integer.parseInt(recordArray[2]);
        break;
        // 置换维修
      case 3 :
        record = Integer.parseInt(recordArray[3]);
        break;
    }

    return record;
  }
}
