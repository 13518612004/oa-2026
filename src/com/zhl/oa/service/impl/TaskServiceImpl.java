/**
 *
 */
package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.mapper.*;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.TaskService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.transaction.interceptor.TransactionAspectSupport;

import java.math.BigDecimal;
import java.nio.charset.Charset;
import java.time.LocalDate;
import java.util.*;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/**
 * 车间生产。
 *
 * @author 张龙
 * @date 2019-02-28
 */
public class TaskServiceImpl implements TaskService {

  private SdContractMapper sdContractMapper;
  private SdContractMapperCustom sdContractMapperCustom;
  private SdCarTypeMapperCustom sdCarTypeMapperCustom;
  private SdCarTypeMapper sdCarTypeMapper;
  private SdTeamMapperCustom sdTeamMapperCustom;
  private SdTaskMapperCustom sdTaskMapperCustom;
  private SdTaskMapper sdTaskMapper;
  private SdUnitPayMapperCustom sdUnitPayMapperCustom;
  private SdProcessMapperCustom sdProcessMapperCustom;
  private KuinMapperCustom kuinMapperCustom;
  private KuinlistMapperCustom kuinlistMapperCustom;
  private KuMapperCustom kuMapperCustom;
  private SortonehyMapperCustom sortonehyMapperCustom;
  private SdZhouMapperCustom sdZhouMapperCustom;
  private SdTaskZhouMapperCustom sdTaskZhouMapperCustom;
  private SdXxtMapper sdXxtMapper;
  private SdMcostMapper sdMcostMapper;
  private SdMcostMapperCustom sdMcostMapperCustom;
  private McostinfoMapper mcostinfoMapper;
  private McostlogMapper mcostlogMapper;
  private SdTcyyMapper sdTcyyMapper;
  private SdTcyyMapperCustom sdTcyyMapperCustom;
  private SdZppgdMapper sdZppgdMapper;
  private SdZppgdMapperCustom sdZppgdMapperCustom;
  private SdContractListMapperCustom sdContractListMapperCustom;
  private SdTaskJpgsMapperCustom sdTaskJpgsMapperCustom;
  private SdTaskDetailMapper sdTaskDetailMapper;
  private SdTaskDetailMapperCustom sdTaskDetailMapperCustom;
  private CommonService commonService;
  private SdContractListMapper sdContractListMapper;

  public SdContractListMapper getSdContractListMapper() {
    return sdContractListMapper;
  }

  public void setSdContractListMapper(SdContractListMapper sdContractListMapper) {
    this.sdContractListMapper = sdContractListMapper;
  }

  public CommonService getCommonService() {
    return commonService;
  }

  public void setCommonService(CommonService commonService) {
    this.commonService = commonService;
  }

  public SdTaskDetailMapperCustom getSdTaskDetailMapperCustom() {
    return sdTaskDetailMapperCustom;
  }

  public void setSdTaskDetailMapperCustom(SdTaskDetailMapperCustom sdTaskDetailMapperCustom) {
    this.sdTaskDetailMapperCustom = sdTaskDetailMapperCustom;
  }

  public SdTaskDetailMapper getSdTaskDetailMapper() {
    return sdTaskDetailMapper;
  }

  public void setSdTaskDetailMapper(SdTaskDetailMapper sdTaskDetailMapper) {
    this.sdTaskDetailMapper = sdTaskDetailMapper;
  }

  public SdTaskJpgsMapperCustom getSdTaskJpgsMapperCustom() {
    return sdTaskJpgsMapperCustom;
  }

  public void setSdTaskJpgsMapperCustom(SdTaskJpgsMapperCustom sdTaskJpgsMapperCustom) {
    this.sdTaskJpgsMapperCustom = sdTaskJpgsMapperCustom;
  }

  public SdTcyyMapper getSdTcyyMapper() {
    return sdTcyyMapper;
  }

  public void setSdTcyyMapper(SdTcyyMapper sdTcyyMapper) {
    this.sdTcyyMapper = sdTcyyMapper;
  }

  public SdContractListMapperCustom getSdContractListMapperCustom() {
    return sdContractListMapperCustom;
  }

  public void setSdContractListMapperCustom(SdContractListMapperCustom sdContractListMapperCustom) {
    this.sdContractListMapperCustom = sdContractListMapperCustom;
  }

  public SdZppgdMapper getSdZppgdMapper() {
    return sdZppgdMapper;
  }

  public void setSdZppgdMapper(SdZppgdMapper sdZppgdMapper) {
    this.sdZppgdMapper = sdZppgdMapper;
  }

  public SdZppgdMapperCustom getSdZppgdMapperCustom() {
    return sdZppgdMapperCustom;
  }

  public void setSdZppgdMapperCustom(SdZppgdMapperCustom sdZppgdMapperCustom) {
    this.sdZppgdMapperCustom = sdZppgdMapperCustom;
  }

  public SdTcyyMapperCustom getSdTcyyMapperCustom() {
    return sdTcyyMapperCustom;
  }

  public void setSdTcyyMapperCustom(SdTcyyMapperCustom sdTcyyMapperCustom) {
    this.sdTcyyMapperCustom = sdTcyyMapperCustom;
  }

  public McostinfoMapper getMcostinfoMapper() {
    return mcostinfoMapper;
  }

  public void setMcostinfoMapper(McostinfoMapper mcostinfoMapper) {
    this.mcostinfoMapper = mcostinfoMapper;
  }

  public McostlogMapper getMcostlogMapper() {
    return mcostlogMapper;
  }

  public void setMcostlogMapper(McostlogMapper mcostlogMapper) {
    this.mcostlogMapper = mcostlogMapper;
  }

  public SdMcostMapper getSdMcostMapper() {
    return sdMcostMapper;
  }

  public void setSdMcostMapper(SdMcostMapper sdMcostMapper) {
    this.sdMcostMapper = sdMcostMapper;
  }

  public SdMcostMapperCustom getSdMcostMapperCustom() {
    return sdMcostMapperCustom;
  }

  public void setSdMcostMapperCustom(SdMcostMapperCustom sdMcostMapperCustom) {
    this.sdMcostMapperCustom = sdMcostMapperCustom;
  }

  public SdXxtMapper getSdXxtMapper() {
    return sdXxtMapper;
  }

  public void setSdXxtMapper(SdXxtMapper sdXxtMapper) {
    this.sdXxtMapper = sdXxtMapper;
  }

  /**
   * @return 传回 sdTaskZhouMapperCustom。
   */
  public SdTaskZhouMapperCustom getSdTaskZhouMapperCustom() {

    return sdTaskZhouMapperCustom;
  }

  /**
   * @param sdTaskZhouMapperCustom 要设定的 sdTaskZhouMapperCustom。
   */
  public void setSdTaskZhouMapperCustom(SdTaskZhouMapperCustom sdTaskZhouMapperCustom) {

    this.sdTaskZhouMapperCustom = sdTaskZhouMapperCustom;
  }

  /**
   * @return 传回 sdZhouMapperCustom。
   */
  public SdZhouMapperCustom getSdZhouMapperCustom() {

    return sdZhouMapperCustom;
  }

  /**
   * @param sdZhouMapperCustom 要设定的 sdZhouMapperCustom。
   */
  public void setSdZhouMapperCustom(SdZhouMapperCustom sdZhouMapperCustom) {

    this.sdZhouMapperCustom = sdZhouMapperCustom;
  }

  /**
   * @return 传回 sortonehyMapperCustom。
   */
  public SortonehyMapperCustom getSortonehyMapperCustom() {

    return sortonehyMapperCustom;
  }

  /**
   * @param sortonehyMapperCustom 要设定的 sortonehyMapperCustom。
   */
  public void setSortonehyMapperCustom(SortonehyMapperCustom sortonehyMapperCustom) {

    this.sortonehyMapperCustom = sortonehyMapperCustom;
  }

  /**
   * @return 传回 kuinlistMapperCustom。
   */
  public KuinlistMapperCustom getKuinlistMapperCustom() {

    return kuinlistMapperCustom;
  }

  /**
   * @param kuinlistMapperCustom 要设定的 kuinlistMapperCustom。
   */
  public void setKuinlistMapperCustom(KuinlistMapperCustom kuinlistMapperCustom) {

    this.kuinlistMapperCustom = kuinlistMapperCustom;
  }

  /**
   * @return 传回 kuMapperCustom。
   */
  public KuMapperCustom getKuMapperCustom() {

    return kuMapperCustom;
  }

  /**
   * @param kuMapperCustom 要设定的 kuMapperCustom。
   */
  public void setKuMapperCustom(KuMapperCustom kuMapperCustom) {

    this.kuMapperCustom = kuMapperCustom;
  }

  /**
   * @return 传回 kuinMapperCustom。
   */
  public KuinMapperCustom getKuinMapperCustom() {

    return kuinMapperCustom;
  }

  /**
   * @param kuinMapperCustom 要设定的 kuinMapperCustom。
   */
  public void setKuinMapperCustom(KuinMapperCustom kuinMapperCustom) {

    this.kuinMapperCustom = kuinMapperCustom;
  }

  public SdProcessMapperCustom getSdProcessMapperCustom() {

    return sdProcessMapperCustom;
  }

  public void setSdProcessMapperCustom(SdProcessMapperCustom sdProcessMapperCustom) {

    this.sdProcessMapperCustom = sdProcessMapperCustom;
  }

  public SdUnitPayMapperCustom getSdUnitPayMapperCustom() {

    return sdUnitPayMapperCustom;
  }

  public void setSdUnitPayMapperCustom(SdUnitPayMapperCustom sdUnitPayMapperCustom) {

    this.sdUnitPayMapperCustom = sdUnitPayMapperCustom;
  }

  public SdTaskMapper getSdTaskMapper() {

    return sdTaskMapper;
  }

  public void setSdTaskMapper(SdTaskMapper sdTaskMapper) {

    this.sdTaskMapper = sdTaskMapper;
  }

  public SdTaskMapperCustom getSdTaskMapperCustom() {

    return sdTaskMapperCustom;
  }

  public void setSdTaskMapperCustom(SdTaskMapperCustom sdTaskMapperCustom) {

    this.sdTaskMapperCustom = sdTaskMapperCustom;
  }

  public SdTeamMapperCustom getSdTeamMapperCustom() {

    return sdTeamMapperCustom;
  }

  public void setSdTeamMapperCustom(SdTeamMapperCustom sdTeamMapperCustom) {

    this.sdTeamMapperCustom = sdTeamMapperCustom;
  }

  public SdCarTypeMapperCustom getSdCarTypeMapperCustom() {

    return sdCarTypeMapperCustom;
  }

  public void setSdCarTypeMapperCustom(SdCarTypeMapperCustom sdCarTypeMapperCustom) {

    this.sdCarTypeMapperCustom = sdCarTypeMapperCustom;
  }

  /**
   * @return 传回 sdCarTypeMapper。
   */
  public SdCarTypeMapper getSdCarTypeMapper() {

    return sdCarTypeMapper;
  }

  /**
   * @param sdCarTypeMapper 要设定的 sdCarTypeMapper。
   */
  public void setSdCarTypeMapper(SdCarTypeMapper sdCarTypeMapper) {

    this.sdCarTypeMapper = sdCarTypeMapper;
  }

  public SdContractMapperCustom getSdContractMapperCustom() {

    return sdContractMapperCustom;
  }

  public void setSdContractMapperCustom(SdContractMapperCustom sdContractMapperCustom) {

    this.sdContractMapperCustom = sdContractMapperCustom;
  }

  public SdContractMapper getSdContractMapper() {

    return sdContractMapper;
  }

  public void setSdContractMapper(SdContractMapper sdContractMapper) {

    this.sdContractMapper = sdContractMapper;
  }

  /*
   * 2019年4月19日 zhangl
   *
   * @see com.zhl.oa.service.TaskService#getSortByGate2(int)
   */
  @Override
  public List<Sortonehy> getSortByGate2(int gate2) {

    return this.getSortonehyMapperCustom().selectByGate2(gate2);
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#createPlan(com.zhl.oa.model.SdContractCustom)
   */
  @Override
  public int createPlan(SdContractCustom sdContractCustom) {

    int rowCount = 0;
    // 如果不为空，则新增
    if (null != sdContractCustom) {
      // 验证该合同号是否存在
      if (this.sdContractMapperCustom.checkContractNo(sdContractCustom.getContractNo()) == 0) {
        LogUtil.debug("合同号不重复" + sdContractCustom.getContractNo());

        // 下计划日期、完成进度、合同状态
        String planDateStr = sdContractCustom.getPlanDateStr();
        sdContractCustom.setPlanDate((planDateStr.isEmpty()) ? new Date() : DateUtil.parseDate(planDateStr));
        sdContractCustom.setDegree(CodeUtil.ZERO);
        sdContractCustom.setKuin(CodeUtil.ZERO);
        sdContractCustom.setStatus(SdContractCustom.JHWC);
        sdContractCustom.setTcStatus(CodeUtil.ZERO);
        sdContractCustom.setDel(CodeUtil.UN_DEL);

        String conNo = sdContractCustom.getContractNo();
        String yearMonth = null;
        // 根据合同编号获取yearMonth。合同号两种：1903-2-25和D1903-1
//				String[] conNos = conNo.split("-");
//				String str = conNos[0];
//				// 合同号格式:1903-2-25
//				if (conNos.length == 3 && str.length() == 4) {
//					yearMonth = this.getYearMont(str);
//				}
//				// TODO: 合同号格式:D1903-1
//				else if (conNos.length == 2 && str.length() == 5 && str.substring(0, 1).toUpperCase().equals("D")) {
//					yearMonth = this.getYearMont(str.substring(1, str.length()));
//				}


        // 根据合同编号获取yearMonth。合同号两种：20191231001和D20191231001

        if (conNo.length() == 11) {
          StringBuilder sb = new StringBuilder(conNo.substring(0, 6));
          yearMonth = sb.insert(4, "-").toString();

        } else {
          StringBuilder sb = new StringBuilder(conNo.substring(1, 7));
          yearMonth = sb.insert(4, "-").toString();
        }

        String xj = "XJ"
          + CodeUtil.POINT
          + yearMonth
          + CodeUtil.POINT
          + (StringUtils.left(sdContractCustom.getTrans().toString(), 1));
        LogUtil.debug("新旧系数：" + xj);

        // 根据状态、合同年月获取新旧车系数值
        String trans = PropUtil.getString(xj);
        if (null == trans) {
          return -2; // 新旧车系数不存在，请联系系统管理员添加！
        }
        sdContractCustom.setTransNum(Double.valueOf(trans));
        String lx = "LX"
          + CodeUtil.POINT
          + yearMonth
          + CodeUtil.POINT
          + (sdContractCustom.getSalesType());
        // 根据销售类型、合同年月获取新旧车系数值
        String salesType = PropUtil.getString(lx);
        if (null == salesType) {
          return -3; // 销售类型系数不存在，请联系系统管理员添加！
        }
        sdContractCustom.setSalesTypeNum(Double.valueOf(salesType));

        // 车辆已定状态，添加yearMonth
        if (sdContractCustom.getSalesStatus() == 0) {

          sdContractCustom.setYearMonth(yearMonth);
        }

        rowCount = this.sdContractMapper.insertSelective(sdContractCustom);
      } else {
        rowCount = -1; // 合同号重复
      }
    }
    return rowCount;
  }

  /**
   * <pre>
   * 2019年5月30日 zhangl
   * 	根据合同号获取生效年月
   * </pre>
   *
   * @param str
   * @return
   */
  private String getYearMont(String str) {

    return "20" + str.substring(0, 2) + "-" + str.substring(2, 4);
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#createPush(com.zhl.oa.model. SdContractCustom)
   */
  @Override
  public int createPush(SdContractCustom contractCustom) {

    int count = 0;
    if ((contractCustom != null) && (contractCustom.getContractIds() != null)) {

      for (String id : contractCustom.getContractIds()) {

        SdContract contract = this.sdContractMapper.selectByPrimaryKey(Integer.valueOf(id));

        if (contract != null) {

          contract.setStatus(SdContractCustom.PGWC); // 派工完成
          contract.setPushUid(contractCustom.getPushUid()); // 派工人

          contract
            .setPushDate((contractCustom.getPushDateStr().isEmpty()) ? new Date()
              : DateUtil.parseDate(contractCustom.getPushDateStr())); // 派工日期
          // 生成生产号
          contract.setProdNo(this.generateProdNo(contract));

          count += this.sdContractMapper.updateByPrimaryKey(contract);
        } else {
          return -1;
        }
      }
    }
    return count;
  }

  private String generateProdNo(SdContract contract) {

    String newProdNo = "";

    // 获取系统中最大的生产号
    String currentMaxProdNo = this.getSdContractMapperCustom().selectMaxProdNo(contract.getId());

    if (currentMaxProdNo == null) {
      SdCarType sdCarType = this.getSdCarTypeMapper().selectByPrimaryKey(contract.getTypeId());

      // 格式为19T0001
      newProdNo = DateUtil.formatShortYear() + sdCarType.getTypeNo() + "0001";
    } else {

      Integer curNo = Integer.valueOf(StringUtils.substring(currentMaxProdNo, 3));
      String last = "";
      if (curNo < 9999) {
        // 补齐4位数
        last = StringUtils.leftPad(String.valueOf(++curNo), 4, "0");
      } else {
        // 默认当前位
        last = String.valueOf(++curNo);
      }
      newProdNo = StringUtils.left(currentMaxProdNo, 3) + last;
      LogUtil.debug("last:" + last);
      LogUtil.debug("newProdNo:" + newProdNo);
    }

    return newProdNo;
  }

  /*
   * @see com.zhl.oa.service.TaskService#getAll()
   */
  @Override
  public List<SdCarType> getAll() {

    return this.sdCarTypeMapperCustom.selectAll();
  }

  /*
   * @see com.zhl.oa.service.TaskService#checkContractNo(com.zhl.oa.model. SdContract)
   */
  @Override
  public boolean checkContractNo(SdContract sdContract) {

    return this.getSdContractMapperCustom().checkContractNo(sdContract.getContractNo()) > 0;
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#getPlanContracts()
   */
  @Override
  public List<SdContractCustom> getPlanContracts() {

    SdContractCustom contractCustom = new SdContractCustom();
    contractCustom.setStatus(SdContractCustom.JHWC);
//    contractCustom.setOrderBy(SdContractCustom.PLAN_DATE);
//
//		List<SdContractCustom> list = this.getSdContractMapperCustom().getPlanContract(contractCustom);
//
//		for (SdContractCustom sdContractCustom : list) {
//			LogUtil.debug("合同号：" + sdContractCustom.getContractNo());
//			if (null != sdContractCustom.getPlanDate()) {
////				long a = Calendar.getInstance().getTimeInMillis();
////				long b = sdContractCustom.getPlanDate().getTime();
////				LogUtil.debug("当前：" + a);
////				LogUtil.debug("计划:" + b);
//				long planDays = (Calendar.getInstance().getTimeInMillis() - sdContractCustom.getPlanDate().getTime())
//						/ (60 * 60 * 1000 * 24);
//				LogUtil.debug("time:" + planDays);
//				sdContractCustom.setPlanDays(planDays);
////				LogUtil.debug("毫秒---SumDays:" + sdContractCustom.getPlanDays());
//			}
//		}
    return this.getSdContractMapperCustom().selectContToPush(contractCustom);
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#getPushContracts(com.zhl.oa.model. SdContractCustom)
   */
  @Override
  public List<SdContractCustom> getPushContracts(SdContractCustom sdContractCustom) {

    LogUtil.debug("getContractIdsStr():::>>>" + sdContractCustom.getContractIdsStr());

    if (StringUtils.isEmpty(sdContractCustom.getOrderBy())) {
      sdContractCustom.setOrderBy(SdContractCustom.PUSH_DATE);
    }

    sdContractCustom.setAd("desc");
    List<SdContractCustom> list = this.getSdContractMapperCustom().getPlanContract(sdContractCustom);

    // 查询进度时不需要计算
    if (sdContractCustom.getFlag() != 1) {
      for (SdContractCustom contractCustom : list) {
        LogUtil.debug("合同号：" + contractCustom.getContractNo());

        if (null != contractCustom.getPushDate()) {

          long planDays = (Calendar.getInstance().getTimeInMillis() - contractCustom.getPushDate().getTime())
            / (60 * 60 * 1000 * 24);
//				LogUtil.debug("time:" + planDays);
          sdContractCustom.setPlanDays(planDays);
//				LogUtil.debug("毫秒---SumDays:" + contractCustom.getPlanDays());
        }
      }
    }

    return list;
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#getAllTeams()
   */
  @Override
  public List<SdTeam> getAllTeams() {

    return this.getSdTeamMapperCustom().selectAll();
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#getPushContractByTeam(com.zhl.oa.model. SdTaskCustom)
   */
  @Override
  public List<SdTaskCustom> getPushContractByTeam(SdTaskCustom sdTaskCustom) {

    LogUtil.debug("sdTaskCustom>>sss>>" + sdTaskCustom);
    LogUtil.debug("sdTaskCustom.getTeamId>>sss>>" + sdTaskCustom.getTeamId());
    OaUtil.contains(PropUtil.getString("task.checkin.team"), sdTaskCustom.getTeamId() + "");
    return OaUtil.contains(PropUtil.getString("task.checkin.team"), sdTaskCustom.getTeamId() + "") ?
      this.sdTaskMapperCustom.selectByTeamAfterKuin(sdTaskCustom) : this.sdTaskMapperCustom.selectByTeam(sdTaskCustom);
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#createTask(com.zhl.oa.model.SdTaskCustom)
   */
  /*@Override
  public int createTask(SdTaskCustom sdTaskCustom) {

    int count = 0;

    try {

      // 验证数据不为空
      if ((sdTaskCustom != null) && (sdTaskCustom.getDataList() != null)) {
        String[] dataList = sdTaskCustom.getDataList();
        for (int i = 0; i < dataList.length; i++) {
          // 至少有合同号、工时费号、班组号、工艺号、工时费、车型（contractId,payId,teamId,processId,typeId,money）
          String[] taskDetail = dataList[i].split("\\^");
          if (dataList[i].length() > 0 && (taskDetail.length >= 6)) {
            SdTask task = new SdTask();
            task.setContractId(Integer.valueOf(taskDetail[0]));
            task.setPayId(Integer.valueOf(taskDetail[1]));
            task.setTeamId(Integer.valueOf(taskDetail[2]));
            task.setProcessId(Integer.valueOf(taskDetail[3]));

            // 根据合同id和工艺id查询，如果有数据说明已经登记过了
            List<SdTask> selectBySelective = this.sdTaskMapperCustom.selectBySelective(task);
            LogUtil.debug("查询结果：" + selectBySelective.size());

            // 如果数据存在就不在重复记录
            if (selectBySelective.size() > 0) {
              continue;
            }

            task.setStatus(SdContractCustom.SCWC);
            task.setMoney(new BigDecimal(taskDetail[5]));
            task.setCreateUid(sdTaskCustom.getCreateUid());
            task.setCreateDate(new Date());
            task.setRecordUid(sdTaskCustom.getRecordUid());
            task.setRecordDate(DateUtil.parseDate(sdTaskCustom.getRecordDateStr()));
            task.setDel(CodeUtil.UN_DEL);
            LogUtil.debug("记录日期：" + sdTaskCustom.getRecordDateStr());
            // 有填写备注信息
            if (taskDetail.length == 7) {
              task.setRemark(taskDetail[6]);
            }

            // 新增生产登记
            this.sdTaskMapperCustom.insert(task);

            *//**
   * 如果为车厢装配工序，则同时新增下料、龙门架制作、立柱制作、锁杆制作、蓬杆制作 五个工序
   *//*
            // 五个工序id字符串
            ArrayList<String> gxList = new ArrayList<String>();
            if (task.getProcessId() == 10) {
              gxList = this.createFiveProcess(task);
            }
            gxList.add(taskDetail[3]);

            *//**
   * 如果是装轴工序，则新增装轴工序明细

   // 判断是装轴工序并且数据长短相同
   String[] zhouDetails = sdTaskCustom.getZhouDetails();
   if ((task.getProcessId() == 14) && (zhouDetails != null) && (zhouDetails.length == dataList.length)) {

   // 获取合同号对应的装轴明细
   String detail = zhouDetails[i].substring(0, zhouDetails[i].length() - 1);
   // 遍历明细新增装轴选项
   for (String zhou : detail.split(",")) {
   SdTaskZhou taskZhou = new SdTaskZhou();
   taskZhou.setTaskId(task.getId());
   taskZhou.setZhouOrd(Integer.valueOf(zhou.split("-")[0]));
   taskZhou.setCount(Integer.valueOf(zhou.split("-")[1]));
   taskZhou.setCreateUid(sdTaskCustom.getCreateUid());
   taskZhou.setCreateDate(new Date());
   this.getSdTaskZhouMapperCustom().insert(taskZhou);
   }
   }
   // 装轴明细完成
   TODO:暂时屏蔽装轴明细添加（20210715）		*//*
            count++;

            // 根据合同id查询合同内容
            SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(task.getContractId());

            *//**
   * 记录完成的工序及进度
   *//*
            if (sdContract != null) {

              // 已经完成的工序数量
              int countProcess = (sdContract.getProcessIds() != null) ? sdContract.getProcessIds().split(",").length
                      : 0;

              // 查询车型对应的工序数量
              int countTypeProcess = this.sdUnitPayMapperCustom.selectCountByCarType(Integer.valueOf(taskDetail[4]));

              // 计算进度
              sdContract
                      .setDegree((countProcess + gxList.size()) * 100 / ((countTypeProcess == 0) ? 1 : countTypeProcess));

              // 记录工序id
              String processIds = (StringUtils.isNotEmpty(sdContract.getProcessIds())) // (sdContract.getProcessIds() != null) 20211006update
                      ? (sdContract.getProcessIds() + "," + StringUtils.join(gxList, ","))
                      : StringUtils.join(gxList, ",");
// TODO
              sdContract.setProcessIds(processIds); // 工序列表
              //sdContract.setProcess(Integer.valueOf(taskDetail[3])); // 当前完成工序
              sdContract.setProcess(this.getMaxProcess(processIds)); // 20200418 修改获取最大工序号
              sdContract.setUpdateDate(new Date());
              sdContract.setUpdateUid(sdTaskCustom.getRecordUid());

              // 添加完成日期,修改状态为生产完成
              if (sdContract.getDegree() == 100) {
                sdContract.setFinishDate(DateUtil.parseDate(sdTaskCustom.getRecordDateStr()));
                sdContract.setStatus(SdContractCustom.SCWC);
              }

              this.sdContractMapper.updateByPrimaryKey(sdContract);
            }
            // 记录完成的工序及进度完成

          }
        }
      }

    } catch (Exception e) {
      e.printStackTrace();
      TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
    }

    return count;
  }*/

  /**
   * 生成登记
   *
   * @param sdTaskCustom
   * @param details
   * @return
   */
  @Override
  public BaseResult createTask(SdTaskCustom sdTaskCustom, JSONArray details) {
    BaseResult br = new BaseResult();
    LogUtil.debug("任务主表：" + JSONObject.toJSONString(sdTaskCustom));
    // 根据合同id和工艺id查询，如果有数据说明已经登记过了
    List<SdTask> selectBySelective = this.sdTaskMapperCustom.selectBySelective(sdTaskCustom);

    try {
      if (selectBySelective.size() > 0) {
        br.setStatus(false);
        br.setMsg("该工序已登记，请勿重复登记");
      } else {
        ArrayList<SdTaskDetail> taskDetails = new ArrayList<>();
        BigDecimal money1 = new BigDecimal(0);
        BigDecimal money2 = new BigDecimal(0);
        for (int i = 0; i < details.size(); i++) {
//          LogUtil.debug("明细串："+json.toString());
          SdTaskDetail taskDetail = JSONObject.parseObject(details.getJSONObject(i).toString(), SdTaskDetail.class);
          if (i == 0) {
            money1 = money1.add(taskDetail.getMoney());
          } else {
            money2 = money2.add(taskDetail.getMoney());
          }
          taskDetails.add(taskDetail);
        }

        sdTaskCustom.setDel(CodeUtil.ONE);
        sdTaskCustom.setStatus(SdContractCustom.SCWC);
        sdTaskCustom.setMoney1(money1);
        sdTaskCustom.setMoney2((null == money2) ? new BigDecimal("0") : money2);
        sdTaskCustom.setMoney(money1.add(money2));
        this.sdTaskMapper.insert(sdTaskCustom);

        for (SdTaskDetail taskDetail : taskDetails
        ) {
          taskDetail.setTaskId(sdTaskCustom.getId());
          taskDetail.setDel(CodeUtil.ONE);
          taskDetail.setTeamId(sdTaskCustom.getTeamId());
          taskDetail.setRecordDate(sdTaskCustom.getRecordDate());
          taskDetail.setCreateUid(sdTaskCustom.getCreateUid());
          taskDetail.setCreateDate(sdTaskCustom.getCreateDate());
          this.sdTaskDetailMapper.insert(taskDetail);
        }

        /**
         * 如果为车厢装配工序，则同时新增下料、龙门架制作、成品边梁、立柱制作、锁杆制作、蓬杆制作 六个工序
         */
        // 六个工序id字符串
        int currentProcess = sdTaskCustom.getProcessId();
        ArrayList<String> gxList = new ArrayList<String>();
        if (sdTaskCustom.getProcessId() == 10) {
          gxList = this.createFiveProcess(sdTaskCustom);
        }
        gxList.add(currentProcess + "");
        // 根据合同id查询合同内容
        SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(sdTaskCustom.getContractId());

        /**
         * 记录完成的工序及进度
         */
        if (sdContract != null) {

          // 已经完成的工序数量
          int countProcess = (sdContract.getProcessIds() != null) ? sdContract.getProcessIds().split(",").length
            : 0;

          // 查询车型对应的工序数量
          int countTypeProcess = this.sdUnitPayMapperCustom.selectCountByCarType(sdTaskCustom.getTypeId());

          // 计算进度
          sdContract
            .setDegree((countProcess + gxList.size()) * 100 / ((countTypeProcess == 0) ? 1 : countTypeProcess));

          // 记录工序id
          String processIds = (StringUtils.isNotEmpty(sdContract.getProcessIds()))
            ? (sdContract.getProcessIds() + "," + StringUtils.join(gxList, ","))
            : StringUtils.join(gxList, ",");
          // 工序列表
          sdContract.setProcessIds(processIds);
          // 20200418 修改获取最大工序号
          sdContract.setProcess(this.getMaxProcess(processIds));
          sdContract.setUpdateDate(new Date());
          sdContract.setUpdateUid(sdTaskCustom.getRecordUid());

          // 添加完成日期,修改状态为生产完成
          if (sdContract.getDegree() == 100) {
//            sdContract.setFinishDate(DateUtil.parseDate(sdTaskCustom.getRecordDateStr()));
            sdContract.setFinishDate(sdTaskCustom.getRecordDate());
            sdContract.setStatus(SdContractCustom.SCWC);
          }

          this.sdContractMapper.updateByPrimaryKey(sdContract);
        }
      }
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    LogUtil.debug("任务明细表：" + JSONObject.toJSONString(details));
    return br;
  }

  /**
   * 零工登记
   *
   * @param createUid
   * @param details
   * @return
   */
  @Override
  public BaseResult createTaskLggs(Integer createUid, JSONArray details) {
    BaseResult br = new BaseResult();
    try {
      int count = 0;
      Date createDate = new Date();
      for (int i = 0; i < details.size(); i++) {
        SdTaskDetail taskDetail = JSONObject.parseObject(details.getJSONObject(i).toString(), SdTaskDetail.class);
        taskDetail.setDel(CodeUtil.ONE);
        taskDetail.setCreateUid(createUid);
        taskDetail.setCreateDate(createDate);
        this.sdTaskDetailMapper.insert(taskDetail);
        count++;
        br.setMsg("提交成功" + count + "条数据！");
      }
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  /**
   * <pre>
   * description: 计算最大工序号（最新加工工序）
   * author: zhanglong
   * date: 2020/4/18 11:49
   * </pre>
   *
   * @param processIds 已完成的工序号
   * @return java.lang.Integer
   **/
  private Integer getMaxProcess(String processIds) {
//    String[] b = processIds.split(",");

//    int c = 1;
//    for (String x : b
//    ) {
//      int d = Integer.valueOf(x);
//      if (c < d) {
//        c = d;
//      }
//    }
    int c = 1;

    String[] b = bubbleSort(processIds.split(","));
    String[] a = PropUtil.getString("task.checkin.process.name").split(",");
    for (int i = 0; i < a.length; i++) {

      for (int j = b.length - 1; j >= 0; j--) {
        if (a[i].equals(b[j])) {
          c = Integer.valueOf(a[i]);
        }
      }
    }

    LogUtil.debug("最大工序号：" + c);
    return c;
  }

  // 冒泡排序方法
  static String[] bubbleSort(String arr[]) {
    int n = arr.length;
    for (int i = 0; i < n - 1; i++) {
      for (int j = 0; j < n - i - 1; j++) {
        if (Integer.valueOf(arr[j]) > Integer.valueOf(arr[j + 1])) {
          // 交换 arr[j+1] 和 arr[j]
          String temp = arr[j];
          arr[j] = arr[j + 1];
          arr[j + 1] = temp;
        }
      }
    }

    return arr;
  }

  /**
   * <pre>
   * 2019年7月23日 zhangl
   * 	新增下料、龙门架制作、立柱制作、锁杆制作、蓬杆制作 五个工序
   * </pre>
   *
   * @param task
   * @return
   */
  private ArrayList<String> createFiveProcess(SdTask task) {

    ArrayList<String> gxList = new ArrayList<String>();
    List<SdUnitPayCustom> processList = this.getSdUnitPayMapperCustom().selectByContId(task.getContractId());
    // 清空加配金额
    task.setMoney2(new BigDecimal(0));
    for (SdUnitPayCustom unitPay : processList) {
      // 工序编号
      task.setProcessId(unitPay.getProcessId());
      // 总工时费
      task.setMoney(unitPay.getUnitPay());
      // 标准工时费
      task.setMoney1(unitPay.getUnitPay());
      // unitPayId
      task.setPayId(unitPay.getId());
      // 班组id
      task.setTeamId(unitPay.getTeamId());
      // 新增登记
      this.getSdTaskMapper().insert(task);
      // 统计新增工序
      gxList.add(task.getProcessId() + "");

      // 新增标准工时明细
      SdTaskDetail taskDetail = new SdTaskDetail();
      taskDetail.setTaskId(task.getId());
      taskDetail.setTitle("标准工时");
      taskDetail.setUnit("台");
      taskDetail.setPrice(task.getMoney());
      taskDetail.setCount(CodeUtil.ONE * 1.0);
      taskDetail.setMoney(task.getMoney());
      taskDetail.setWorker("全组人员");
      taskDetail.setDel(CodeUtil.ONE);
      taskDetail.setRecordDate(task.getRecordDate());
      taskDetail.setTeamId(task.getTeamId());
      taskDetail.setDel(CodeUtil.ONE);
      taskDetail.setCreateUid(task.getCreateUid());
      taskDetail.setCreateDate(task.getCreateDate());
      this.sdTaskDetailMapper.insert(taskDetail);
    }

    return gxList;
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#selectSumMoney(java.lang.String)
   */
  @Override
  public List<SdTaskCustom> selectSumMoney(String recordMonth) {

    return this.sdTaskMapperCustom.selectSumMoney(recordMonth);
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#selectTaskDetails(com.zhl.oa.model. SdTaskCustom)
   */
  @Override
  public List<SdTaskCustom> selectTaskDetails(SdTaskCustom taskCustom) {

    return this.sdTaskMapperCustom.selectTaskDetails(taskCustom);
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#getProgress(java.lang.Integer)
   */
  @Override
  public Map<String, Object> getProgress(Integer contractId) {

    // 定义存储map
    Map<String, Object> map = new HashMap<>();

    // 根据合同id查询合同信息
    SdContractCustom contractCustom = this.sdContractMapperCustom.selectContractById(contractId);
    LogUtil.debug("contractCustom::" + contractCustom);

    // 根据车型编号查询工序列表
    List<SdProcessCustom> SdProcessList = this.sdProcessMapperCustom.selectByCarType(contractCustom.getTypeId());
    if (null != contractCustom) {
      // 合同信息
      map.put("contract", contractCustom);

      // 查询记录的任务
      SdTask task = new SdTask();
      task.setContractId(contractId);
      List<SdTask> taskList = this.sdTaskMapperCustom.selectBySelective(task);

      if (taskList.size() > 0) {

        // 将完成的工序对应到相应的工序列表中，并储存【登记日期】
        for (SdProcessCustom processCustom : SdProcessList) {

          for (SdTask sdTask : taskList) {
            LogUtil.debug(sdTask.getProcessId() + "==" + processCustom.getId());
            if (sdTask.getProcessId() == processCustom.getId()) {
              LogUtil.debug("sdTask.getRecordDate()>>" + sdTask.getRecordDate());
              processCustom.setRecordDate(sdTask.getRecordDate());
              continue;
            }
          }
        }
      }
    }

    map.put("progressList", SdProcessList);
    return map;
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl.oa.service.TaskService#getProgress(java.lang.String)
   */
  @Override
  public Map<String, Object> getProgress(String contractNo) {

    SdContractCustom contractCustom = this.getSdContractMapperCustom().selectByContractNo(contractNo);

    if (contractCustom != null) {

      return this.getProgress(contractCustom.getId());
    } else {

      Map<String, Object> map = new HashMap<>();
      map.put("message", "合同号不存在！");
      return map;
    }
  }

  /*
   * 2019年4月8日 zhangl
   *
   * @see com.zhl.oa.service.TaskService#getUnKuinCont()
   */
  @Override
  public List<SdContractCustom> getUnKuinCont() {

    return this.sdContractMapperCustom.selectUnKuinCont();
  }

  /*
   * 2019年4月15日 zhangl
   *
   * @see com.zhl.oa.service.TaskService#createKuin(com.zhl.oa.model.SdContractCustom)
   */
  @Override
  public String createKuin(SdContractCustom contractCustom) {

    String message = "";

    try {
      String[] contractIds = contractCustom.getContractIds();
      List<String> arrayList = Arrays.asList(contractIds);

      List<SdContractCustom> contracts = this.getSdContractMapperCustom().selectByContractIds(arrayList);

      LogUtil.debug("contractIds size >>" + contractIds.length);
      LogUtil.debug("contracts size >>" + contracts.size());

      // 验证页面传入数量，与系统中数量是否相同。
      if (contractIds.length == contracts.size()) {

        String rkNo = this.generateKuinNo();
        LogUtil.debug("入库编号>>" + rkNo);

        Kuin kuin = new Kuin();
        kuin.setTitle("生产入库" + rkNo);
        kuin.setCk(null);
        kuin.setComplete1(CodeUtil.COMPLETE1);
        kuin.setStatus(null);

        Date date = DateUtil.parseDate(contractCustom.getKuinDateStr());
        kuin.setDate3(date); // 申请入库时间
        kuin.setDate5(date); // 确认入库时间
        kuin.setCatein(contractCustom.getKuinUid());
        kuin.setSort(CodeUtil.ZJRK);
        kuin.setCateid(contractCustom.getKuinUid());
        kuin.setCateid2(0);
        kuin.setCateid3(0);
        kuin.setDel(1);
        kuin.setDate7(new Date()); // 实际操作时间
        kuin.setKg(contractCustom.getKuinUid());
        kuin.setSort1(CodeUtil.ZJRK);
        kuin.setRkbh(rkNo);

        // 新增入库
        int kuinOrd = this.kuinMapperCustom.insert(kuin);
        LogUtil.debug("kuinOrd>>>>" + kuinOrd);
        LogUtil.debug("kuin>getOrd>>>" + kuin.getOrd());

        int count = 0;

        // 新增kuinlist和ku
        for (SdContractCustom sdContractCustom : contracts) {

          // 序列号
          String xlh = sdContractCustom.getContractNo();

          // 验证合同号是否重复
          if (this.kuinlistMapperCustom.selectCountByXlh(xlh) == 0) {
            Kuinlist kuinlist = new Kuinlist();
            kuinlist.setOrd(sdContractCustom.getOrd());

            // 根据入库日期，取其年月作为入库单价，方便财务查询成本价
            BigDecimal price = new BigDecimal(DateUtil
              .formatShortYearMonth(DateUtil.parseDate(contractCustom.getKuinDateStr())));
            kuinlist.setPrice1(price); // 入库价格
            kuinlist.setPrice2(price); // 入库价格
            kuinlist.setNum1(new BigDecimal(1)); // 入库数量
            kuinlist.setNum2(new BigDecimal(1)); // 入库数量
            kuinlist.setMoney1(price);
            kuinlist.setMoney2(price);
            kuinlist.setKuin(kuin.getOrd()); // kuin_id
            kuinlist.setKu(CodeUtil.CPCK); // 仓库id
            kuinlist.setCaigou(0);
            kuinlist.setSort(CodeUtil.ZJRK); // 入库类型
            kuinlist.setDateadd(date); // 入库日期
            kuinlist.setDate7(new Date()); // 操作日期
            kuinlist.setDel(CodeUtil.UN_DEL); // 删除状态
            kuinlist.setAddcate(contractCustom.getKuinUid()); // 新增人员
            kuinlist.setBz(sdContractCustom.getArea()); // 销售大区
            kuinlist.setJs("0"); // 件数
            kuinlist.setUnit(CodeUtil.UNIT_TAI); // 单位
            kuinlist.setPh(DateUtil.formatDateUnPattern(DateUtil.parseDate(contractCustom.getKuinDateStr()))); // 批号
            kuinlist.setXlh(xlh); // 序列号
            kuinlist.setSort1(CodeUtil.ZJRK); // 入库类型
            kuinlist.setZdy1(CodeUtil.PP); // 品牌
            kuinlist.setStorecode(CodeUtil.CPCKBH); // 仓库编号

            // 新增入库明细
            this.kuinlistMapperCustom.insert(kuinlist);
            // 新增库存
            Ku ku = new Ku();
            ku.setOrd(sdContractCustom.getOrd());
            ku.setNum1(new BigDecimal(1));
            ku.setCk(CodeUtil.CPCK); // 仓库id
            ku.setPrice1(kuinlist.getPrice1());
            ku.setMoney1(ku.getPrice1());
            ku.setUnit(CodeUtil.UNIT_TAI); // 产品单位
            ku.setPh(kuinlist.getPh()); // 批号
            ku.setXlh(kuinlist.getXlh()); // 序列号
            ku.setBz(sdContractCustom.getArea()); // 销售大区编号
            ku.setJs(new BigDecimal(0)); // 件数
            ku.setCaigoulist(0); // 采购列表
            ku.setGys(0); // 供应商
            ku.setKuinlist(kuinlist.getId()); // 入库明细id
            ku.setNum2(new BigDecimal(1)); // 库存数
            ku.setDaterk(date); // 入库日期（页面回传）
            ku.setNum3(new BigDecimal(1));
            ku.setCaigoulist2(0);
            this.kuMapperCustom.insert(ku);
//            this.kuMapper.insert(ku);

            ku = this.kuMapperCustom.selectByKuinlist(kuinlist.getId());
            LogUtil.debug("入库编号Id：" + ku.getId());
            LogUtil.debug("入库主表编号Id：" + kuinlist.getId());

//            this.kuMapperCustom.

            // 新增入库成本
            this.createRkCb(ku, kuinlist);

            // 修改合同状态为入库
            sdContractCustom.setKuin(SdContractCustom.KUIN_IN);
            sdContractCustom.setKuinUid(contractCustom.getKuinUid());
            sdContractCustom.setKuinDate(date);
            sdContractCustom.setUpdateDate(new Date());
            sdContractCustom.setUpdateUid(contractCustom.getKuinUid());
            this.sdContractMapper.updateByPrimaryKeySelective(sdContractCustom);
            count++;
          } else {
            message = "合同号为【" + xlh + "】的车辆已存在，本次所有车辆入库失败！请重新提交入库单！";
            throw new RuntimeException(message);
          }
        }

        return "共计【" + count + "】台车入库成功！";
      } else {

        return "数据传输异常，请重新提交！";
      }
    } catch (Exception e) {
      e.printStackTrace();
      TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
      return message;
    }
  }

  /**
   * <pre>
   * 2019年4月13日 zhangl
   * 	生产入库编号
   * </pre>
   *
   * @return
   */
  private String generateKuinNo() {

    String rkDateStr = DateUtil.formatDateUnPattern();
    String maxNo = this.kuinMapperCustom.selectMaxRkbh(rkDateStr);
    LogUtil.debug("maxNo:" + maxNo);
    LogUtil.debug("maxNo is empty:" + (StringUtils.isEmpty(maxNo)));
    String rk = "SCRK_";

    if (StringUtils.isEmpty(maxNo)) {
      return rk + rkDateStr + CodeUtil.RK_ONE;
    } else {
      return rk + (Long.valueOf(maxNo) + 1);
    }
  }

  /**
   * 新增入库成本
   *
   * @param ku
   * @param kuinlist
   * @date 2022-11-20
   */
  private void createRkCb(Ku ku, Kuinlist kuinlist) {

    // 2.新增成本信息表
    BigDecimal zeroBig = new BigDecimal(0);
    Mcostinfo mcostinfo = new Mcostinfo();
    mcostinfo.setProductid(ku.getOrd());
    mcostinfo.setUnit(ku.getUnit());
    mcostinfo.setProductattr1(CodeUtil.ZERO);
    mcostinfo.setProductattr2(CodeUtil.ZERO);
    mcostinfo.setCommunitattr(null);
    mcostinfo.setCkid(ku.getCk());
    mcostinfo.setKuinlistid(ku.getKuinlist());
    mcostinfo.setKuid(ku.getId());
    mcostinfo.setCosttype(CodeUtil.ZERO);
    mcostinfo.setDate1(this.getFirstDay(ku.getDaterk()));
    mcostinfo.setDate2(DateUtil.parseDate("2100-01-01"));
    mcostinfo.setIslocked(false); // false：0 待确认
    mcostinfo.setCurrprice(ku.getPrice1());
    mcostinfo.setStocknum(ku.getNum1());
    mcostinfo.setOnwaynum(zeroBig);
    mcostinfo.setCurrnum(ku.getNum2());
    mcostinfo.setCurrmoney(ku.getMoney1());
    mcostinfo.setCurrMaterialM(zeroBig);
    mcostinfo.setCurrMaterialW(zeroBig);
    mcostinfo.setCurrLaborC(zeroBig);
    mcostinfo.setCurrLaborH(zeroBig);
    mcostinfo.setCurrOutlayW(zeroBig);
    mcostinfo.setCurrOutlayD(zeroBig);
    mcostinfo.setCurrOutlayO(zeroBig);
    mcostinfo.setLogcount(CodeUtil.ONE);
    // 新增成本信息表
    mcostinfoMapper.insert(mcostinfo);

    Mcostlog mcostlog = new Mcostlog();
    mcostlog.setCostid(mcostinfo.getId());
    mcostlog.setLogtype((short) 10);
    mcostlog.setJoinbilllistid(ku.getKuinlist());
    mcostlog.setJoinbillid(kuinlist.getKuin()); // 入库主表id
    mcostlog.setRootbilllistid(CodeUtil.ZERO); // 默认0
    mcostlog.setRootbillid(CodeUtil.ZERO); // 默认0
    mcostlog.setRootkuinlistid(mcostlog.getJoinbilllistid()); // 第一个Joinbilllistid入库明细表id
    mcostlog.setRootchglistid(CodeUtil.ZERO); // 默认0
    mcostlog.setRootchgtype((short) CodeUtil.ZERO); // 默认0
    mcostlog.setPdlogid(CodeUtil.ZERO); // 默认0
    mcostlog.setDeletetoid(CodeUtil.ZERO); // 默认0
    mcostlog.setIshidden((short) CodeUtil.ZERO); // 默认0
    mcostlog.setBindlogid(CodeUtil.ZERO); // 默认0
    mcostlog.setDeductlogid(CodeUtil.ZERO); // 默认0，首行id（调拨出库行id）
    mcostlog.setDeductdeepindex(CodeUtil.ONE); // 默认1
    mcostlog.setVouchervirbillid(CodeUtil.ZERO); // 凭证id 默认0
    mcostlog.setRowindex(CodeUtil.ONE); // 默认1，累计
    mcostlog.setProductid(ku.getOrd()); // 产品id
    mcostlog.setKuintype((short) CodeUtil.FOUR); // 直接入库4
    mcostlog.setKuouttype((short) CodeUtil.ZERO); // 默认0
    mcostlog.setKuid(ku.getId()); // 库存id
    mcostlog.setDate1(kuinlist.getDate7()); // 入库日期（跟操作日期相同）
    mcostlog.setDate7(kuinlist.getDate7()); // 操作日期
    mcostlog.setLogprice(ku.getPrice1());
    mcostlog.setLognum(ku.getNum1());
    mcostlog.setLogmoney(ku.getMoney1());
    mcostlog.setFinamoney(ku.getMoney1());
    mcostlog.setMthfinamoney(ku.getMoney1());
    mcostlog.setLogunit(ku.getUnit());
    mcostlog.setLogunitbl(new BigDecimal(1)); // 单位换算比例
    mcostlog.setDirection((short) CodeUtil.ONE); // 方向 默认1
    mcostlog.setCkid(ku.getCk()); // 仓库id
    mcostlog.setOldprice(zeroBig);
    mcostlog.setOldstocknum(zeroBig);
    mcostlog.setOldonwaynum(zeroBig);
    mcostlog.setOldnum(zeroBig);
    mcostlog.setOldmoney(zeroBig);
    mcostlog.setNewprice(ku.getPrice1());
    mcostlog.setNewstocknum(ku.getNum1());
    mcostlog.setNewonwaynum(zeroBig);
    mcostlog.setNewnum(ku.getNum2());
    mcostlog.setNewmoney(ku.getMoney1());
    mcostlog.setRemark(null);
    mcostlog.setIslocked(false); // 默认0
    mcostlog.setLogassistunit(CodeUtil.ZERO);
    mcostlog.setLogassistunitnum(zeroBig);
    mcostlog.setLogassistunitbl(zeroBig);

    this.mcostlogMapper.insert(mcostlog);
  }

  /*
   * 2019年4月24日 zhangl
   *
   * @see com.zhl.oa.service.TaskService#getZhou(int)
   */
  @Override
  public List<SdZhou> getZhou(int trans) {

    LogUtil.debug("新旧标识>>>" + trans);
    SdZhouCustom custom = new SdZhouCustom();
    custom.setOrderBy((trans == 0) ? SdZhouCustom.XC : SdZhouCustom.JC);
    return this.getSdZhouMapperCustom().selectByParam(custom);
  }

  // TODO:main
//	public static void main(String[] args) {
//		String xx = "XJ"+CodeUtil.POINT+"2019-06"+CodeUtil.POINT+1;

//		System.out.println("xx>>>>"+xx);
//		String trans = PropUtil.getString(xx);
//		System.out.println("trans>>>>"+trans);
//		
//		Calendar c = Calendar.getInstance();
//		System.out.println(c.get(Calendar.YEAR));
//		String a = "1903";
//		System.out.println(a.substring(0,2));
//		System.out.println(a.substring(2,4));
//		
//		String str = "D1905";
//		//String[] bs = b.split("-");
//	//	System.out.println(bs[0].substring(1,bs[0].length()));
//		//System.out.println(b.substring(1,b.length()));
//		System.out.println(str.substring(0, 1).toUpperCase().equals("D"));
//		System.out.println(str.substring(0, 1).toUpperCase());

//		ArrayList<String> list = new ArrayList<String>();
//		list.add("a");
//		System.out.println(StringUtils.join(list, ","));
//
//		// StringUtils.jo
//		String a = "4";
//		System.out.println(StringUtils.leftPad(a, 3, "0"));
//	}

  /*
   * 2019年10月27日 zhangl
   *
   * @see com.zhl.oa.service.TaskService#getContractsToPlan()
   */
  @Override
  public List<SdContractCustom> getContractsToPlan(Integer uid) {
    // 查看区域
    String role = PropUtil.getString("HT.CK." + uid);
    List list = (CodeUtil.ZERO_STR.equals(role) || null == role) ? null : OaUtil.parseStoL(role);

    return this.getSdContractMapperCustom().selectContractsToPlan(list); //list
  }

  /*
   * 2019年10月28日 zhangl
   *
   * @see com.zhl.oa.service.TaskService#createNewPlan(com.zhl.oa.model.SdContractCustom)
   */
  @Override
  public String createNewPlan(SdContractCustom contractCustom) {

    // 需要预留的销售区域(不能排满) 当前外贸区
    int area = PropUtil.getInt("contract.duration.count.yl.area");
    // 需要预留的客户(不能排满) 当前首达公司
    int company = PropUtil.getInt("contract.duration.count.yl.company");

    String message = "";
    try {
      // 所选择的待下计划的合同id
      String[] contractIds = contractCustom.getContractIds();

      LogUtil.debug("contractIds is null:" + (contractIds == null));
      LogUtil.debug("contractIds.length:" + contractIds.length);

      // 判断是否选择合同
      if (contractIds != null && contractIds.length > 0) {
        ArrayList<Integer> intContIds = new ArrayList<Integer>();

        // 生成合同idlist
        for (String id : contractIds) {
          int contractId = Integer.valueOf(id);
          intContIds.add(contractId);

          SdContractList sdContractList = this.sdContractListMapperCustom.selectContractListIdByContId(contractId);
          if(area == sdContractList.getArea() || company == sdContractList.getCompany()) {
            /*// 计算出车日期
            SdContractList newSdContractList = this.calcContractDuration(sdContractList);
            // 更新出车日期
            this.sdContractListMapper.updateByPrimaryKey(newSdContractList);*/

            // 查询批量订单关联的子合同
            List<SdContractListCustom> contractListCustoms = this.sdContractListMapperCustom.selectByBatchId(sdContractList.getContractId());
            for (SdContractListCustom contractList : contractListCustoms
              ) {
              // 计算出车日期
              SdContractList newSdContractList = this.calcContractDuration(contractList);
              // 更新出车日期
              this.sdContractListMapper.updateByPrimaryKey(newSdContractList);
            }
          }
        }

        contractCustom.setIntContIds(intContIds);
        contractCustom.setStatus(CodeUtil.TWO);
        // 从页面选择时间调整为实际操作时间
        contractCustom.setPlanDate(new Date());
        int count = this.getSdContractMapperCustom().createNewPlan(contractCustom);
        LogUtil.debug("修改数量：" + count);
        message = "成功下【" + count + "】个合同的计划！";
      } else {
        message = "未选择下计划合同，请重新选择！";
      }
    } catch (Exception e) {
      message = OaUtil.rollBack(e);
    }

    return message;
  }

  /**
   * 更新（外贸区和首达公司样车）合同工期,在工期范围内预留当天3台标准车的产能。
   */
  private SdContractList calcContractDuration(SdContractList sdContractList) {

    // 读取工期
    int duration = PropUtil.getInt("contract.duration.day");
    // 读取产能（0.5算在当天完成）
    double count = PropUtil.getDouble("contract.duration.count") + 0.5;
    // 预留产能
    double yLcount = PropUtil.getDouble("contract.duration.count.yuliu");

    // 若为公司样车同国内排产计划，不预留产能
    yLcount = PropUtil.getInt("contract.duration.count.yl.company") == sdContractList.getCompany() ? 0 : yLcount;

    // 当前日期
    LocalDate localDate = LocalDate.now();
    sdContractList.setHtrq(new Date());
    LogUtil.debug("当前日期："+localDate);

    // 加上工期
    localDate = localDate.plusDays(duration);
    LogUtil.debug("计算出车："+localDate);

    // 约定出车日期
    String ydCcrq = DateUtil.formatDate(sdContractList.getCcrq());
    // 比对业务员填写日期与计算出车日期大小
    if (ydCcrq.compareTo(localDate.toString()) > 0) {
      localDate = LocalDate.parse(ydCcrq);
    }


    // 计算出车日期
//    Date ccrq = new Date();

    // 查询当前合同对应的rate
    int curRate = this.sdContractMapperCustom.selectContRate(sdContractList.getContractId());
    // 需要预留的客户
    yLcount = PropUtil.getInt("contract.duration.count.yl.company") == sdContractList.getCompany() ? 0 : yLcount;


    while (true) {

      // 已下合同所占产能数量
      Integer dayCount = this.sdContractMapperCustom.selectContDayCount(localDate.toString());
      dayCount = (dayCount == null) ? 0 : dayCount;
      LogUtil.debug("查询localDate.toString()已存排产的车数量："+dayCount);

      // 比对所占产能+所需产能与总产能与预留产能之和作比较
      if ((dayCount + curRate) <= (count - yLcount)) {
        sdContractList.setCcrq(DateUtil.parseDate(localDate.toString()));
        LogUtil.debug("第N次出车日期:"+sdContractList.getCcrq());
        break;
      }
      else {
        localDate = localDate.plusDays(1);
      }
    }

    LogUtil.debug(JSONObject.toJSONString(sdContractList));
    return sdContractList;
  }

  @Override
  public boolean updateZjtPrintCount(SdContractCustom contractCustom) {
    SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(contractCustom.getId());
    boolean flag = false;
    if (sdContract != null) {
      sdContract.setXxt(sdContract.getXxt() + 1);
      flag = (this.getSdContractMapper().updateByPrimaryKey(sdContract) > 0) ? true : false;
    }
    return flag;
  }

  /**
   * 新增打印车辆信息表
   *
   * @param sdContractCustom
   * @return
   */
  @Override
  public BaseResult createXxt(SdContractCustom sdContractCustom) {
    BaseResult br = new BaseResult();
    List<SdContractCustom> sdContractCustoms = this.sdContractMapperCustom.selectClxx(sdContractCustom);

    try {
      if (sdContractCustoms.size() > 0) {
        // 将删除状态为1的，修改为2
        sdContractCustom.setDel(CodeUtil.TWO);
        sdContractCustom.setUpdateUid(sdContractCustom.getCreateUid());
        sdContractCustom.setUpdateDate(new Date());
        int uc = this.sdContractMapperCustom.batchUpdateXxt(sdContractCustom);
        LogUtil.debug("修改条数：" + uc);

        for (SdContractCustom sd : sdContractCustoms) {

          String color = ((sd.getCxys() == null) ? "无" : sd.getCxys()) + " / " + sd.getDlys();

          SdXxt xxt = new SdXxt();
          xxt.setType(sd.getTypeName());
          xxt.setZjy(PropUtil.getString("xxt.zjy"));
          xxt.setColor(color);
          xxt.setXlh(sd.getProdNo());
          xxt.setHth(sd.getContractNo());
          xxt.setDel(CodeUtil.ONE);
          xxt.setCreateUid(sdContractCustom.getCreateUid());
          xxt.setCreateDate(new Date());
          xxt.setGgxx(sdContractCustom.getGgxx());

          this.sdXxtMapper.insert(xxt);

          // 修改信息帖打印次数
          SdContract sdContract = sdContractMapper.selectByPrimaryKey(sd.getId());
          sdContract.setXxt(sdContract.getXxt() + 1);
          sdContractMapper.updateByPrimaryKeySelective(sdContract);

          LogUtil.debug(sd.getContractNo() + "-" + sd.getDlys());
        }
      }
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  @Override
  public byte[] queryXxtToBytes(SdContractCustom sdContractCustom) {
    sdContractCustom.setList(OaUtil.parseStoL(sdContractCustom.getContractIdsStr()));
    List<SdContractCustom> sdContractCustoms = this.sdContractMapperCustom.selectClxx(sdContractCustom);
    StringBuilder sb = new StringBuilder();

    String myStr = "";

    if (sdContractCustoms.size() > 0) {

      for (SdContractCustom sc : sdContractCustoms
      ) {

        String color = ((sc.getCxys() == null) ? "无" : sc.getCxys()) + " / " + sc.getDlys() + "（" + sc.getQm() + "）";

        /**
         * 新增信息帖
         */
        SdXxt xxt = new SdXxt();
        xxt.setType(sc.getTypeName());
        xxt.setZjy(PropUtil.getString("xxt.zjy"));
        xxt.setColor(color);
        xxt.setXlh(sc.getProdNo());
        xxt.setHth(sc.getTrans() == 1 ? "W"+sc.getContractNo() : sc.getContractNo());
        LogUtil.debug("新旧："+sc.getTrans() + "  " +  xxt.getHth());
        xxt.setDel(CodeUtil.ONE);
        xxt.setCreateUid(sdContractCustom.getCreateUid());
        xxt.setCreateDate(new Date());
        xxt.setGgxx(sc.getGgxx());
        this.sdXxtMapper.insert(xxt);

        /**
         * 修改打印信息帖次数
         */
        SdContract sdContract = new SdContract();
        sdContract.setId(sc.getId());
        sdContract.setXxt(sc.getXxt() + 1);
        this.sdContractMapper.updateByPrimaryKeySelective(sdContract);


//        String codeNo = (sc.getContractNo().contains("D") ? (sc.getContractNo().replace("D", "01")) : ("00"+sc.getContractNo()));

        StringBuilder sbb = new StringBuilder();
        sbb.append(sc.getTypeName())
          .append(",")
          .append((StringUtils.isEmpty(sc.getCxys()) ? "无" : sc.getCxys()))
          .append(" / ")
          .append(sc.getDlys())
          .append("（")
          .append(sc.getQm())
          .append("）")
          .append(",")
          .append(sc.getProdNo())
          .append(",")
          .append(PropUtil.getString("xxt.zjy"))
          .append(",")
          .append(xxt.getHth())
          .append(",")
          .append(sc.getGgxx()) // add251017
//                .append(",")
//                .append(codeNo)  二维码编号
          .append("");

        sb.append(sbb);
      }
      //    https://blog.csdn.net/coolcoffee168/article/details/102834666?spm=1001.2101.3001.6650.1&utm_medium=distribute.pc_relevant.none-task-blog-2%7Edefault%7ECTRLIST%7Edefault-1.no_search_link&depth_1-utm_source=distribute.pc_relevant.none-task-blog-2%7Edefault%7ECTRLIST%7Edefault-1.no_search_link
      myStr = sb.toString();
    }

    return myStr.getBytes(Charset.forName("GBK"));
  }

  /**
   * 查询填写工序月报的工序名称
   *
   * @return
   */
  @Override
  public String queryForMcost() {
    return JSON.toJSONString(this.sdProcessMapperCustom.selectForMcost());
  }

  /**
   * 查询每月工序上报数量
   *
   * @param year
   * @return
   */
  @Override
  public String queryProcessNum(String year) {
    Map<String, Object> mdata = new HashMap<>();
    List<SdMcostCustom> sdMcostList = this.sdMcostMapperCustom.selectMcostByYear(year);
    List<String> months = this.genMcostMonths(sdMcostList);
    mdata.put("mcostMonths", months);
    mdata.put("mcostData", this.genMcostData(months.size(), sdMcostList));
    return JSON.toJSONString(mdata);
  }

  /**
   * 生成当前数据所包含的月份
   *
   * @param sdMcostList
   * @return
   */
  private List<String> genMcostMonths(List<SdMcostCustom> sdMcostList) {
    List<String> months = new ArrayList<>();
    if (sdMcostList.size() > 0) {
      String pname = sdMcostList.get(0).getPname();
      for (SdMcostCustom mcost : sdMcostList) {
        if (pname.equals(mcost.getPname())) {
//          String month = (mcost.getYearMonth().split("-")[1]).replace("0", "") + "月";
          String month = Integer.valueOf(mcost.getYearMonth().split("-")[1]) + "月";
//          System.out.println("月份："+month);
          months.add(month);
        } else {
          break;
        }
      }
    }
    return months;
  }

  /**
   * 根据月份格式化数据
   *
   * @param monthSize
   * @param sdMcostList
   * @return
   */
  private List<List<String>> genMcostData(int monthSize, List<SdMcostCustom> sdMcostList) {

    List<List<String>> mcostData = new ArrayList<>();
    List<String> list = new ArrayList<>();
    int mi = 1;
    for (SdMcostCustom mcost : sdMcostList) {
      if (mi == 1) {
        list = new ArrayList<>();
        list.add(mcost.getPname());
        list.add(CodeUtil.bTo2String(mcost.getNum()));
        if (monthSize == 1) {
          mi = 1;
          mcostData.add(list);
        } else {
          mi++;
        }
      } else if (mi < monthSize) {
        list.add(CodeUtil.bTo2String(mcost.getNum()));
        mi++;
      } else {
        list.add(CodeUtil.bTo2String(mcost.getNum()));
        mcostData.add(list);
        mi = 1;
      }
    }
    System.out.println(JSON.toJSONString(mcostData));
    return mcostData;
  }

  /**
   * 新增每月报产
   *
   * @param mcostCustom
   * @return
   */
  @Override
  public String createMcost(SdMcostCustom mcostCustom) {

    BaseResult br = new BaseResult();
    try {
      // 根据年月查询是否已经存在报产信息
      int count = this.sdMcostMapperCustom.selectCountByYM(mcostCustom.getYearMonth());
      if (count == 0) {
        // 新增报产信息
        this.createMcostDetail(mcostCustom);
        br.setMsg(PropUtil.getMsg("M001", "工序报产"));
      } else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("M005"));
      }
    } catch (Exception e) {
      e.printStackTrace();
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return JSON.toJSONString(br);
  }

  /**
   * 新增报产明细
   *
   * @param mcostCustom
   */
  private void createMcostDetail(SdMcostCustom mcostCustom) {
    List<String> pords = mcostCustom.getPords();
    for (int i = 0; i < pords.size(); i++) {
      SdMcost sdMcost = new SdMcost();
      sdMcost.setPid(Integer.valueOf(pords.get(i)));
      sdMcost.setNum(new BigDecimal(mcostCustom.getPcounts().get(i)));
      sdMcost.setDel(CodeUtil.ONE);
      sdMcost.setYearMonth(mcostCustom.getYearMonth());
      sdMcost.setCreateDate(mcostCustom.getCreateDate());
      sdMcost.setCreateUid(mcostCustom.getCreateUid());
      this.sdMcostMapper.insert(sdMcost);
    }
  }

  /**
   * 生成单台车的平均成本
   *
   * @param mcostCustom
   * @return
   */
  @Override
  public BaseResult updateMcost(SdMcostCustom mcostCustom) {
    BaseResult br = new BaseResult();

    try {
      List<SdMcostCustom> listMcosts = this.sdMcostMapperCustom.selectEmptyYb(mcostCustom.getYearMonth());
      LogUtil.debug("老母子数据：" + listMcosts.size());
      for (SdMcostCustom mcost : listMcosts
      ) {
        if (mcost.getPrice() != null) {
          br.setMsg(PropUtil.getMsg("M006")); // 单台成本数据已存在
          break;
        } else {
          LogUtil.debug(mcost.toString());
          BigDecimal price = this.sdMcostMapperCustom.selectProcessLL(this.getMonthBeinEnd(mcost));
          mcost.setPrice(price == null ? CodeUtil.B_ZERO : price);
          mcost.setMcost(price == null ? CodeUtil.B_ZERO : price.divide(mcost.getNum(), 8, BigDecimal.ROUND_HALF_UP));
          mcost.setUpdateUid(mcostCustom.getUpdateUid());
          mcost.setUpdateDate(mcostCustom.getUpdateDate());
          this.sdMcostMapper.updateByPrimaryKey(mcost);
          br.setMsg(PropUtil.getMsg("M007"));
        }
      }
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  /**
   * 根据年月获取当月第一天和最后一天
   *
   * @param mcostCustom
   * @return
   */
  private SdMcostCustom getMonthBeinEnd(SdMcostCustom mcostCustom) {
    int year = Integer.valueOf(mcostCustom.getYearMonth().split("-")[0]);
    int month = Integer.valueOf(mcostCustom.getYearMonth().split("-")[1]);
    Calendar c = Calendar.getInstance();
    c.set(year, (month - 1), 1);
    mcostCustom.setBeginDate(DateUtil.formatDate(c.getTime()));
    LogUtil.debug("begin:" + mcostCustom.getBeginDate());
    c.set(Calendar.DATE, c.getActualMaximum(Calendar.DATE));
    mcostCustom.setEndDate(DateUtil.formatDate(c.getTime()));
    LogUtil.debug("end:" + mcostCustom.getEndDate());
    return mcostCustom;
  }

  /**
   * 生成单台成本报表
   *
   * @param mcostCustom
   * @return
   */
  @Override
  public String queryMcost(SdMcostCustom mcostCustom) {

    Map<String, Object> main = new HashMap<>();

    if (this.sdMcostMapperCustom.selectCountByYear(mcostCustom.getYear()) > 0) {

      Map<String, Object> map = new HashMap<>();
      Map<String, Object> title = new HashMap<>();
      title.put("text", "工序成本/台");
      map.put("title", title);

      Map<String, Object> tooltip = new HashMap<>();
      tooltip.put("trigger", "axis");
      map.put("tooltip", tooltip);

      Map<String, Object> grid = new HashMap<>();
      grid.put("left", "3%");
      grid.put("right", "4%");
      grid.put("bottom", "3%");
      grid.put("containLabel", true);
      map.put("grid", grid);


      Map<String, Object> toolbox = new HashMap<>();
      Map<String, Object> feature = new HashMap<>();
      feature.put("feature", true);
      toolbox.put("toolbox", feature);
      map.put("toolbox", toolbox);

      Map<String, Object> yAxis = new HashMap<>();
      yAxis.put("type", "value");
      map.put("yAxis", yAxis);

      // 查询工序列表
      List<SdProcessCustom> sdProcessCustoms = this.sdProcessMapperCustom.selectForMcost();
      ArrayList<String> processList = new ArrayList<>();
      BigDecimal totalCost = new BigDecimal(0); // 成本之和
      int monthSize = 0;
      List<Map<String, Object>> mcostList = new ArrayList<>();
      for (SdProcessCustom processCustom : sdProcessCustoms
      ) {
        processList.add(processCustom.getName());
        mcostCustom.setPid(processCustom.getId());
        List<SdMcostCustom> sdMcostCustoms = this.sdMcostMapperCustom.selectProcessMcost(mcostCustom);
        List<String> costMoney = new ArrayList<String>();
        BigDecimal oneCost = new BigDecimal(0);
        for (SdMcostCustom sc : sdMcostCustoms
        ) {
          String b = CodeUtil.bTo2String(sc.getMcost());
          costMoney.add(b);
          oneCost = oneCost.add(new BigDecimal(b));
        }

        totalCost = totalCost.add(oneCost);
        Map<String, Object> xl = new HashMap<>();
        xl.put("name", processCustom.getName());
        xl.put("type", "line");
        xl.put("data", costMoney);

        monthSize = (monthSize == 0) ? costMoney.size() : monthSize;
        Map<String, Object> normal = new HashMap<>();
        Map<String, Object> label = new HashMap<>();
        label.put("show", true);
        normal.put("normal", label);
        xl.put("itemStyle", normal);
        mcostList.add(xl);

      }
      map.put("series", mcostList);

      // 工序名称
      Map<String, Object> legend = new HashMap<>();
      legend.put("data", processList);
      map.put("legend", legend);

      Map<String, Object> xAxis = new HashMap<>();
      xAxis.put("type", "category");
      xAxis.put("boundaryGap", false);

      ArrayList<String> monthList = new ArrayList<>(); // 月份列表
      for (int i = 1; i <= monthSize; i++) {
        monthList.add(i + "月");
      }
      xAxis.put("data", monthList);
      map.put("xAxis", xAxis);

      /**
       * 分配
       * 1、工序当年每月完成量和成本
       * 2、每月单台成本
       * 3、当年单台平均成本
       */

      // 当年成本数据明细
      List<SdMcostCustom> sdMcostCustoms = this.sdMcostMapperCustom.selectMcostByYear(mcostCustom.getYear());
      // 月份数量
      int months = monthList.size();

      List<List> details = new ArrayList<>(); // 成本明细
      for (String pname :
        processList) {
        List<String> list = new ArrayList<>();
        list.add(pname);
//      if (details.size() > 0) {
//        sdMcostCustoms.subList(0, months).clear();
//      }

        BigDecimal mMcost = new BigDecimal(0);
        for (SdMcostCustom mcostCustom1 : sdMcostCustoms) {
          if (pname.equals(mcostCustom1.getPname())) {
            list.add(String.format("%s / %s", CodeUtil.bToIntString(mcostCustom1.getNum()), CodeUtil.bToIntString(mcostCustom1.getMcost())));
            mMcost = mMcost.add(CodeUtil.bFormatB2(mcostCustom1.getMcost())); // 每月单台成本
            if (list.size() == (months + 1)) {
              details.add(list);
              break;
            }
          }
        }
      }

      // 月度成本/台统计
      List<String> monthlyMcost = new ArrayList<>();  // 月度单台成本
      BigDecimal flag = new BigDecimal(0);
      int realMonth = 0;
      int x = 1;
      while (x <= months) {

        String my = mcostCustom.getYear() + "-" + StringUtils.leftPad(x + "", 2, "0");
        BigDecimal mmcost = new BigDecimal(0);
        for (SdMcostCustom mcostCustom1 : sdMcostCustoms) {
          if (my.equals(mcostCustom1.getYearMonth())) {
            mmcost = mmcost.add(CodeUtil.bFormatB2(mcostCustom1.getMcost()));
          }
        }
        realMonth += mmcost.compareTo(flag);
        monthlyMcost.add(CodeUtil.bToIntString(mmcost));
        x++;
      }

      main.put("lineMap", map);
      main.put("details", details);
      main.put("monthlyMcost", monthlyMcost);
      main.put("monthList", monthList);
      main.put("avgCost", totalCost.divide(new BigDecimal(realMonth > 0 ? realMonth : 1), BigDecimal.ROUND_HALF_UP));
    }
    return JSON.toJSONString(main);
  }

  /**
   * 补充入库成本
   *
   * @param contractNo
   * @return
   */
  @Override
  public BaseResult createRkMCost(String contractNo) {
    BaseResult br = new BaseResult();
    try {
      // 1、根据合同号查询首达库中的合同
      List<Ku> kus = this.kuMapperCustom.selectByXlh(contractNo);
      if (kus.size() == 1) {
        Ku ku = kus.get(0);
        // 2.新增成本信息表
        BigDecimal zeroBig = new BigDecimal(0);
        Mcostinfo mcostinfo = new Mcostinfo();
        mcostinfo.setProductid(ku.getOrd());
        mcostinfo.setUnit(ku.getUnit());
        mcostinfo.setProductattr1(CodeUtil.ZERO);
        mcostinfo.setProductattr2(CodeUtil.ZERO);
        mcostinfo.setCommunitattr(null);
        mcostinfo.setCkid(ku.getCk());
        mcostinfo.setKuinlistid(ku.getKuinlist());
        mcostinfo.setKuid(ku.getId());
        mcostinfo.setCosttype(CodeUtil.ZERO);
        mcostinfo.setDate1(this.getFirstDay(ku.getDaterk()));
        mcostinfo.setDate2(DateUtil.parseDate("2100-01-01"));
        mcostinfo.setIslocked(false); // false：0 待确认
        mcostinfo.setCurrprice(ku.getPrice1());
        mcostinfo.setStocknum(ku.getNum1());
        mcostinfo.setOnwaynum(zeroBig);
        mcostinfo.setCurrnum(ku.getNum2());
        mcostinfo.setCurrmoney(ku.getMoney1());
        mcostinfo.setCurrMaterialM(zeroBig);
        mcostinfo.setCurrMaterialW(zeroBig);
        mcostinfo.setCurrLaborC(zeroBig);
        mcostinfo.setCurrLaborH(zeroBig);
        mcostinfo.setCurrOutlayW(zeroBig);
        mcostinfo.setCurrOutlayD(zeroBig);
        mcostinfo.setCurrOutlayO(zeroBig);
        mcostinfo.setLogcount(CodeUtil.ONE);
        // 新增成本信息表
        mcostinfoMapper.insert(mcostinfo);

        Mcostlog mcostlog = new Mcostlog();
        mcostlog.setCostid(mcostinfo.getId());
        mcostlog.setLogtype((short) 10);
        mcostlog.setJoinbilllistid(ku.getKuinlist());
        // 查询入库id，入库时间，操作时间
        Kuinlist kuinlist = this.kuinlistMapperCustom.selectByPk(ku.getKuinlist());
        mcostlog.setJoinbillid(kuinlist.getKuin()); // 入库主表id
        mcostlog.setRootbilllistid(CodeUtil.ZERO); // 默认0
        mcostlog.setRootbillid(CodeUtil.ZERO); // 默认0
        mcostlog.setRootkuinlistid(mcostlog.getJoinbilllistid()); // 第一个Joinbilllistid入库明细表id
        mcostlog.setRootchglistid(CodeUtil.ZERO); // 默认0
        mcostlog.setRootchgtype((short) CodeUtil.ZERO); // 默认0
        mcostlog.setPdlogid(CodeUtil.ZERO); // 默认0
        mcostlog.setDeletetoid(CodeUtil.ZERO); // 默认0
        mcostlog.setIshidden((short) CodeUtil.ZERO); // 默认0
        mcostlog.setBindlogid(CodeUtil.ZERO); // 默认0
        mcostlog.setDeductlogid(CodeUtil.ZERO); // 默认0，首行id（调拨出库行id）
        mcostlog.setDeductdeepindex(CodeUtil.ONE); // 默认1
        mcostlog.setVouchervirbillid(CodeUtil.ZERO); // 凭证id 默认0
        mcostlog.setRowindex(CodeUtil.ONE); // 默认1，累计
        mcostlog.setProductid(ku.getOrd()); // 产品id
        mcostlog.setKuintype((short) CodeUtil.FOUR); // 直接入库4
        mcostlog.setKuouttype((short) CodeUtil.ZERO); // 默认0
        mcostlog.setKuid(ku.getId()); // 库存id
        mcostlog.setDate1(kuinlist.getDate7()); // 入库日期（跟操作日期相同）
        mcostlog.setDate7(kuinlist.getDate7()); // 操作日期
        mcostlog.setLogprice(ku.getPrice1());
        mcostlog.setLognum(ku.getNum1());
        mcostlog.setLogmoney(ku.getMoney1());
        mcostlog.setFinamoney(ku.getMoney1());
        mcostlog.setMthfinamoney(ku.getMoney1());
        mcostlog.setLogunit(ku.getUnit());
        mcostlog.setLogunitbl(new BigDecimal(1)); // 单位换算比例
        mcostlog.setDirection((short) CodeUtil.ONE); // 方向 默认1
        mcostlog.setCkid(ku.getCk()); // 仓库id
        mcostlog.setOldprice(zeroBig);
        mcostlog.setOldstocknum(zeroBig);
        mcostlog.setOldonwaynum(zeroBig);
        mcostlog.setOldnum(zeroBig);
        mcostlog.setOldmoney(zeroBig);
        mcostlog.setNewprice(ku.getPrice1());
        mcostlog.setNewstocknum(ku.getNum1());
        mcostlog.setNewonwaynum(zeroBig);
        mcostlog.setNewnum(ku.getNum2());
        mcostlog.setNewmoney(ku.getMoney1());
        mcostlog.setRemark(null);
        mcostlog.setIslocked(false); // 默认0
        mcostlog.setLogassistunit(CodeUtil.ZERO);
        mcostlog.setLogassistunitnum(zeroBig);
        mcostlog.setLogassistunitbl(zeroBig);

        this.mcostlogMapper.insert(mcostlog);

        br.setMsg(JSON.toJSONString(ku));
      } else {
        br.setStatus(false);
        throw new Exception(kus.get(0).getXlh() + "存在个库存数据，请联系管理员！");
      }
    } catch (Exception e) {
      e.printStackTrace();
      br.setMsg(OaUtil.rollBack(e));
    }

    return br;
  }

  /**
   * 根据出入日期返回当月第一天的日期
   *
   * @param date
   * @return
   */
  private Date getFirstDay(Date date) {
    Calendar calendar = Calendar.getInstance();
    calendar.setTime(date);
    calendar.set(Calendar.DAY_OF_MONTH, 1);
    return calendar.getTime();
  }

  /**
   * @Description 根据合同号查询数据生成派工单
   * @Param conListId
   * @Return
   * @Date 2020-11-29 14:59
   * @Author
   */
  @Override
  public Map<String, Object> getDispatch(Integer conListId) {
    Map<String, Object> contractData = this.getSdContractListMapperCustom().selectForDispatch(conListId);

    // 查询选配备注信息
    if (contractData != null) {
      Map map = new HashMap();
      map.put("id", conListId);
      map.put("version", contractData.get("version"));
      contractData.put("xpbzList", this.getSdContractListMapperCustom().selectXpBzByParam(map));
    }

    return contractData;
  }

  /**
   * 查询装配派工单
   *
   * @param yyId
   * @return
   */
  @Override
  public SdZppgdCustom queryZppgd(int yyId) {
    return this.sdZppgdMapperCustom.selectByYyId(yyId);
  }

  /**
   * 查询提车预约列表
   *
   * @param tcyyCustom
   * @return
   */
  @Override
  public List<SdTcyyCustom> queryTcyy(SdTcyyCustom tcyyCustom) {

    tcyyCustom.setAd("desc");
    // 排序字段
    if (StringUtils.isEmpty(tcyyCustom.getOrderBy())) {
      tcyyCustom.setOrderBy("t.create_date");
    }
    LogUtil.debug("tcyyCustom >>> "+JSONObject.toJSONString(tcyyCustom));
    List<SdTcyyCustom> sdTcyyCustoms = this.sdTcyyMapperCustom.selectAllYY(tcyyCustom);
    if (tcyyCustom.getInku().equals("1")) {

//      /**
//       * 线程池
//       */
//      ThreadPoolExecutor executor = new ThreadPoolExecutor(5, 10, 2, TimeUnit.MINUTES, new LinkedBlockingDeque<>());
//
//
//      for(int i=0;i<=100;i++){
//        final int j=i;
//        //关键是这一句代码，将 i 转化为  j，这样j 还是final类型的参与线程，final修饰，也保证了线程安全
//        executor.execute(new Runnable() {
//          @Override
//          public void run() {
//            try{
//              System.out.println(String.valueOf(j));
//            }catch(Exception e){
//              e.printStackTrace();
//            }
//          }
//        });
//      }

      for (SdTcyyCustom tcyy : sdTcyyCustoms
      ) {

        tcyy.setWxRemark(this.commonService.queryWxInfo(tcyy.getContractNo()));
      }
    }
    return sdTcyyCustoms;
  }


  /**
   * 生成装配派工单
   *
   * @param zppgd
   * @return
   */
  @Override
  public BaseResult createZppgd(SdZppgd zppgd) {
    BaseResult br = new BaseResult();
    try {
      int i = this.sdZppgdMapperCustom.selectCountByConId(zppgd.getContractId());
      if (i == 0) {
        zppgd.setVersion(CodeUtil.ZERO);
        zppgd.setTempVer(CodeUtil.ONE);
        zppgd.setDel(CodeUtil.ONE);
        zppgd.setStatus(CodeUtil.ONE);
        zppgd.setDpNo(this.generateMaDpNo());
        this.sdZppgdMapper.insert(zppgd);

        SdTcyyCustom sdTcyyCustom = this.sdTcyyMapperCustom.selectById(zppgd.getYyId());
        // 修改预约状态为派工待审
        if (sdTcyyCustom != null) {
          sdTcyyCustom.setStatus(CodeUtil.TWO);
          this.sdTcyyMapper.updateByPrimaryKey(sdTcyyCustom);
        } else {
          // 数据丢失
          throw new Exception(PropUtil.getMsg("998"));
        }
      } else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("M100", "装配计划"));
      }
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }

    return br;
  }

  /**
   * 根据当期日期获取最大派工编号
   *
   * @return
   */
  private String generateMaDpNo() {
    String MaxDpNo = "";
    String head = "ZPPG_";
    String pdNoHead = head + DateUtil.formatDateUnPattern();
    String dpNo = this.sdZppgdMapperCustom.selectMaxDpNo(pdNoHead);
    if (null == dpNo) {
      MaxDpNo = pdNoHead + "001";
    } else {
      long end = 1 + Long.parseLong(StringUtils.substring(dpNo, 5));
      MaxDpNo = head + end;
    }
    return MaxDpNo;
  }

  /**
   * 查询装配派工明细
   *
   * @param yyId
   * @return
   */
  @Override
  public SdZppgdCustom queryZppgdForSU(int yyId) {
    return this.sdZppgdMapperCustom.selectByYyId(yyId);
  }

  /**
   * 装配派工单审核
   *
   * @param zppgdCustom
   * @return
   */
  @Override
  public BaseResult updateZppgdSH(SdZppgdCustom zppgdCustom) {
    BaseResult br = new BaseResult();
    SdZppgdCustom sdZppgdCustom = this.sdZppgdMapperCustom.selectByYyId(zppgdCustom.getYyId());
    try {
      if (sdZppgdCustom != null) {
        String oldShLog = sdZppgdCustom.getShLog();
        JSONArray objArray = (StringUtils.isEmpty(oldShLog) ? new JSONArray() : (JSONArray) JSONObject.parse(oldShLog));

        JSONObject shLog = JSON.parseObject(zppgdCustom.getShLog());
        LogUtil.debug("审批意见：" + shLog.getString("spyj"));
        shLog.put("date", DateUtil.formatDateTime());
        shLog.put("ver", sdZppgdCustom.getTempVer());
        LogUtil.debug("审批记录：" + JSON.toJSONString(shLog));
        objArray.add(shLog);
        // 新增审核记录
        sdZppgdCustom.setShLog(JSON.toJSONString(objArray));

        // 审核通过
        /**
         * 1：新增待审
         * 2：审核不过
         * 3：审核通过
         * 4：变更待审
         * 5、审过更不
         */
        // 新增派工审核
        if (sdZppgdCustom.getStatus() == CodeUtil.ONE) {
          if (shLog.getString("jg").equals("同意")) {
            sdZppgdCustom.setStatus(CodeUtil.THREE);
            // 更新版本号
            sdZppgdCustom.setVersion(sdZppgdCustom.getTempVer());
            // 审核人
            sdZppgdCustom.setShUser(shLog.get("spr").toString());
            sdZppgdCustom.setShDate(DateUtil.parseDateTime(shLog.get("date").toString()));
            // 派工通过日期
            sdZppgdCustom.setPgDate(sdZppgdCustom.getShDate());

            // 更新合同主表派工状态
            SdContractCustom contract = this.sdContractMapperCustom.seletByPk(sdZppgdCustom.getContractId());
            if (contract != null) {
              contract.setZpplanUid(sdZppgdCustom.getCreateUid());
              contract.setZpplanDate(sdZppgdCustom.getShDate());
              this.sdContractMapper.updateByPrimaryKeySelective(contract);
            } else {
              throw new Exception(PropUtil.getMsg("998"));
            }
          } else {
            sdZppgdCustom.setStatus(CodeUtil.TWO);
          }
        }
        // 变更派工审核
        else if (sdZppgdCustom.getStatus() == CodeUtil.FOUR) {
          if (shLog.getString("jg").equals("同意")) {
            sdZppgdCustom.setStatus(CodeUtil.THREE);
            // 更新版本号
            sdZppgdCustom.setVersion(sdZppgdCustom.getTempVer());
            sdZppgdCustom.setShUser(shLog.get("spr").toString());
            sdZppgdCustom.setShDate(DateUtil.parseDateTime(shLog.get("date").toString()));
            String remark = sdZppgdCustom.getRemark();
            remark += "\r\n\r\n——— 变更明细(v" + sdZppgdCustom.getVersion() + ") ———\r\n" + sdZppgdCustom.getBgTemp()
              + "\r\n[" + sdZppgdCustom.getUpdateUser() + " " + shLog.get("date").toString() + "]";
            sdZppgdCustom.setRemark(remark);
            sdZppgdCustom.setBgTemp(null);
            sdZppgdCustom.setBgTempJson(null);
          } else {
            sdZppgdCustom.setStatus(CodeUtil.FIVE);
          }
        }
        this.sdZppgdMapper.updateByPrimaryKey(sdZppgdCustom);

        // 派工单审核通过后，预约显示派工完成
        if (sdZppgdCustom.getStatus() == CodeUtil.THREE) {
          // 修改预约表
          SdTcyyCustom sdTcyyCustom = this.sdTcyyMapperCustom.selectById(sdZppgdCustom.getYyId());
          // 派工完成
          sdTcyyCustom.setStatus(CodeUtil.THREE);
          this.sdTcyyMapper.updateByPrimaryKey(sdTcyyCustom);
        }
      } else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("998"));
      }
    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  /**
   * 装配派工单修改
   *
   * @param zppgdCustom
   * @return
   */
  @Override
  public BaseResult updateZppgd(SdZppgdCustom zppgdCustom) {
    BaseResult br = new BaseResult();
    try {
      SdZppgdCustom sdZppgd = this.sdZppgdMapperCustom.selectByYyId(zppgdCustom.getYyId());
      if (sdZppgd != null) {
        // 派工修改
        if (sdZppgd.getStatus() == CodeUtil.TWO) {
          zppgdCustom.setId(sdZppgd.getId());
          zppgdCustom.setShLog(null);
          // 派工待审
          zppgdCustom.setStatus(CodeUtil.ONE);
          this.sdZppgdMapper.updateByPrimaryKeySelective(zppgdCustom);
        }
        // 派工变更(状态为审批通过或变更不过时)
        else if (sdZppgd.getStatus() == CodeUtil.THREE || sdZppgd.getStatus() == CodeUtil.FIVE) {

          sdZppgd.setBgTemp(zppgdCustom.getBgTemp().trim());
          sdZppgd.setBgTempJson(DateUtil.formatDateTime(zppgdCustom.getUpdateDate()));
          // 临时版本+1
          sdZppgd.setTempVer(sdZppgd.getVersion() + 1);
          // 变更待审
          sdZppgd.setStatus(CodeUtil.FOUR);
          sdZppgd.setUpdateUser(zppgdCustom.getUpdateUser());
          sdZppgd.setUpdateDate(zppgdCustom.getUpdateDate());
          this.sdZppgdMapper.updateByPrimaryKeySelective(sdZppgd);
          LogUtil.debug("合同变更");
        }
      }
    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }

    return br;
  }

  /**
   * 查询加配工时标准表
   *
   * @param processId
   * @return
   */
  @Override
  public List<SdTaskJpgsCustom> queryTaskJpgs(Integer processId) {
    return this.sdTaskJpgsMapperCustom.selectByProcessId(processId);
  }

  /**
   * 根据条件查询班组工时明细
   *
   * @param taskCustom
   * @return
   */
  @Override
  public Map<String, Object> queryTaskGsDetails(SdTaskCustom taskCustom) {
    Map<String, Object> data = new HashMap<>();
    if ("4".equals(taskCustom.getTitle()) || StringUtils.isEmpty(taskCustom.getTitle())) {
      data.put("taskDetailLggs", this.sdTaskDetailMapperCustom.selectByParams(taskCustom));
    }

    if (!StringUtils.equals("4", taskCustom.getTitle())) {
      data.put("taskDetail", this.sdTaskMapperCustom.selectTaskGsDetails(taskCustom));
    }
    return data;
  }

  /**
   * 查询所有车辆类型
   * @return
   */
  @Override
  public List<SdCarType> getAllCarTypes() {
    return this.sdCarTypeMapperCustom.selectAll();
  }

  /**
   * 根据车型id查询工时费
   * @param tid
   * @return
   */
  public List<SdCarTypeCustom> queryUnitPayByTpyeId(int tid) {
    return this.sdCarTypeMapperCustom.selectTypeMoney(tid);
  }

  /**
   * 新增上装重量
   * @param contractCustom
   * @return
   */
  @Override
  public BaseResult createUpperWeight(SdContractCustom contractCustom) {
    BaseResult br = new BaseResult();

    SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(contractCustom.getId());

    try {
      if (sdContract != null) {
        if (sdContract.getUpperWeight() == null) {

          sdContract.setUpperWeight(contractCustom.getUpperWeight());
          sdContract.setUpperwCuid(contractCustom.getUpperwCuid());
          sdContract.setUpperwDate(new Date());
          this.sdContractMapper.updateByPrimaryKeySelective(sdContract);
        }
        else {
          br.setStatus(false);
          br.setMsg("上装重量已存在！");
        }
      }
      else {
        br.setStatus(false);
        br.setMsg("合同数据丢失！");
      }
    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(e.getMessage());
    }

    return br;
  }

  public static void main(String[] args) {


    /**
     * 线程池
     */
    ThreadPoolExecutor executor = new ThreadPoolExecutor(5, 10, 2, TimeUnit.MINUTES, new LinkedBlockingDeque<>());

    long start = System.currentTimeMillis();
    for (int i = 0; i <= 100; i++) {
      final int j = i;      //关键是这一句代码，将 i 转化为  j，这样j 还是final类型的参与线程，final修饰，也保证了线程安全
      executor.execute(new Runnable() {
        @Override
        public void run() {
          try {
            System.out.println(String.valueOf(j));
          } catch (Exception e) {
            e.printStackTrace();
          }
        }
      });
    }

    executor.shutdown();
    long end = System.currentTimeMillis();
    System.out.println("总时间 = " + (end - start));

//    TaskServiceImpl impl = new TaskServiceImpl();
//
//    System.out.println(JSONObject.toJSONString(impl.getMaxProcess("10,6,4,3,7,8,3,2,1,0")));

/*    String a = "[{\"jg\":\"同意\",\"spyj\":\"撒大声地颠三倒四发顺丰萨法四大法守法\",\"spr\":\"系统管理员\"}]";
    String b = "{\"jg\":\"同意\",\"spyj\":\"时代峰峻酸辣粉倒计时理发\",\"spr\":\"张三\"}";

//    JSONObject obj = JSONObject.parseObject(a);
//    JSONArray objArray = JSONObject.parseArray("");
    JSONArray objArray = new JSONArray();  //(JSONArray) JSONArray.parse(a);
    objArray.add(JSONObject.parse(b));

    System.out.println(JSON.toJSONString(objArray));*/

  /*  BigDecimal b1 = new BigDecimal(10);
    BigDecimal b2 = new BigDecimal(2);
    int b3 = 7;
    b3 =  b3> 0 ? b3 : 1;
    System.out.println(b3);

    BigDecimal bx = b1.divide(new BigDecimal(b3 >0 ?b3:1), BigDecimal.ROUND_HALF_UP); // .setScale(0, BigDecimal.ROUND_HALF_UP)
    System.out.println(bx);
*/
    /*int i = 1;
    for (int j = 0; j < 15; j++) {
      System.out.println(StringUtils.leftPad(j+"", 2, "0"));
    }


    Calendar cc = Calendar.getInstance();
    String x = cc.get(Calendar.YEAR)+"";
    System.out.println(cc.get(Calendar.YEAR));
    System.out.println(
            cc.get(Calendar.YEAR));*/
  }


}
