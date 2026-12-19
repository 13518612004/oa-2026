package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.mapper.SdContractMapper;
import com.zhl.oa.mapper.SdQualityDetailMapper;
import com.zhl.oa.mapper.SdQualityKhmxMapper;
import com.zhl.oa.mapper.SdQualityModelMapper;
import com.zhl.oa.mapper.custom.SdQualityDetailMapperCustom;
import com.zhl.oa.mapper.custom.SdQualityModelMapperCustom;
import com.zhl.oa.mapper.custom.SdTeamMapperCustom;
import com.zhl.oa.model.*;
import com.zhl.oa.service.QualityService;
import com.zhl.oa.utils.BaseResult;
import com.zhl.oa.utils.CodeUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * 质检模块
 * 2024-07-02
 * zhl
 */
public class QualityServiceImpl implements QualityService {

  private SdQualityModelMapper sdQualityModelMapper;
  private SdQualityModelMapperCustom sdQualityModelMapperCustom;
  private SdQualityDetailMapper sdQualityDetailMapper;
  private SdQualityDetailMapperCustom sdQualityDetailMapperCustom;
  private SdContractMapper sdContractMapper;
  private SdTeamMapperCustom sdTeamMapperCustom;
  private SdQualityKhmxMapper sdQualityKhmxMapper;

  public SdQualityKhmxMapper getSdQualityKhmxMapper() {
    return sdQualityKhmxMapper;
  }

  public void setSdQualityKhmxMapper(SdQualityKhmxMapper sdQualityKhmxMapper) {
    this.sdQualityKhmxMapper = sdQualityKhmxMapper;
  }

  public SdTeamMapperCustom getSdTeamMapperCustom() {
    return sdTeamMapperCustom;
  }

  public void setSdTeamMapperCustom(SdTeamMapperCustom sdTeamMapperCustom) {
    this.sdTeamMapperCustom = sdTeamMapperCustom;
  }

  public SdContractMapper getSdContractMapper() {
    return sdContractMapper;
  }

  public void setSdContractMapper(SdContractMapper sdContractMapper) {
    this.sdContractMapper = sdContractMapper;
  }

  public SdQualityDetailMapperCustom getSdQualityDetailMapperCustom() {
    return sdQualityDetailMapperCustom;
  }

  public void setSdQualityDetailMapperCustom(SdQualityDetailMapperCustom sdQualityDetailMapperCustom) {
    this.sdQualityDetailMapperCustom = sdQualityDetailMapperCustom;
  }

  public SdQualityDetailMapper getSdQualityDetailMapper() {
    return sdQualityDetailMapper;
  }

  public void setSdQualityDetailMapper(SdQualityDetailMapper sdQualityDetailMapper) {
    this.sdQualityDetailMapper = sdQualityDetailMapper;
  }

  public SdQualityModelMapper getSdQualityModelMapper() {
    return sdQualityModelMapper;
  }

  public void setSdQualityModelMapper(SdQualityModelMapper sdQualityModelMapper) {
    this.sdQualityModelMapper = sdQualityModelMapper;
  }

  public SdQualityModelMapperCustom getSdQualityModelMapperCustom() {
    return sdQualityModelMapperCustom;
  }

  public void setSdQualityModelMapperCustom(SdQualityModelMapperCustom sdQualityModelMapperCustom) {
    this.sdQualityModelMapperCustom = sdQualityModelMapperCustom;
  }

  /**
   * 根据工序id查询质检项目
   * @param qualityModelCustom
   * @return
   */
  @Override
  public String queryQalityModel(SdQualityModelCustom qualityModelCustom) {

    // 过程检验通过的查询
    if (qualityModelCustom.getQualityJd() == 100) {
      return this.queryComplete(qualityModelCustom.getContractId());
    }

    List<SdQualityModelCustom> qualityModelList = this.sdQualityModelMapperCustom.selectQualityModelByProcessIds(qualityModelCustom);
    LogUtil.debug("数据："+ JSONObject.toJSONString(qualityModelList));

    // 根据合同id和质检人员查询暂存的质检项目
    List<SdQualityDetail> sdQualityDetails = this.sdQualityDetailMapperCustom.selectZcQuality(qualityModelCustom);

    // 质检保存状态 0：无 1：暂存 2：完成
    int code = 0;

    // 使用Map来分组
    Map<String, JSONArray> groupedData = new LinkedHashMap<>();
    for (SdQualityModelCustom qualityMode : qualityModelList) {
      String process = qualityMode.getProcessName();
      String num = qualityMode.getNum();
      String title = qualityMode.getTitle();
      Integer qid = qualityMode.getId();

      if (!groupedData.containsKey(process)) {
        groupedData.put(process, new JSONArray());
      }

      JSONObject obj = new JSONObject();
      obj.put("num", num);
      obj.put("qid", qid);
      obj.put("title", title);

      // 若暂存数据存在，则回传质检数据
      for (SdQualityDetail detail : sdQualityDetails
        ) {
        // 1：暂存 2：完成
        code = (detail.getStatus() == 1) ? 2 : 1;
        if (detail.getQualityId().equals(qid)) {
          obj.put("result", detail.getResult());
          obj.put("remark", detail.getRemark());
          obj.put("khMoney", (detail.getKhMoney() == null ? new BigDecimal(0) :detail.getKhMoney().setScale(2, BigDecimal.ROUND_HALF_UP)));
          break;
        }
      }
      groupedData.get(process).add(obj);
    }

    JSONObject json = new JSONObject();
    json.put("code", code);
    json.put("data", groupedData);

    LogUtil.debug("质检项目："+JSONObject.toJSONString(json));

    return JSONObject.toJSONString(json);
  }

  /**
   * 获取合同质检完成内容
   * @param contractId
   * @return
   */
  private String queryComplete(int contractId) {
    List<SdQualityDetailCustom> sdQualityDetailCustoms = this.sdQualityDetailMapperCustom.selectComplete(contractId);
    Map<String, JSONArray> groupedData = new LinkedHashMap<>();
    for (SdQualityDetailCustom detailCustom : sdQualityDetailCustoms
      ) {
      String process = detailCustom.getProcessName();

      if (!groupedData.containsKey(process)) {
        groupedData.put(process, new JSONArray());
      }

      JSONObject obj = new JSONObject();
      obj.put("title", detailCustom.getTitle());
      obj.put("result", detailCustom.getResult());
      obj.put("remark", detailCustom.getRemark());
      obj.put("khMoney", (detailCustom.getKhMoney() == null ? new BigDecimal(0) : detailCustom.getKhMoney().setScale(2, BigDecimal.ROUND_HALF_UP)));
      groupedData.get(process).add(obj);
    }

    JSONObject json = new JSONObject();
    // code：2 质检完成
    json.put("code", CodeUtil.TWO);
    json.put("data", groupedData);
    LogUtil.debug("完成质检："+JSONObject.toJSONString(json));
    return JSONObject.toJSONString(json);
  }

  /**
   * 新增质检明细
   * @param qualityDetailCustom
   * @return
   */
  @Override
  public BaseResult createQuality(SdQualityDetailCustom qualityDetailCustom) {
    BaseResult br = new BaseResult();

    JSONObject qualityData = JSONObject.parseObject(qualityDetailCustom.getQualityData());
    Integer contractId = qualityData.getInteger("contractId");
    JSONArray dataList = qualityData.getJSONArray("data");

    // 提交状态为暂存
    int qstatus = 2;

    try {
      for (int i = 0; i < dataList.size(); i++) {
        SdQualityDetail sdQualityDetail = JSONObject.parseObject(dataList.getJSONObject(i).toString(), SdQualityDetail.class);
        qstatus = sdQualityDetail.getStatus();

        // 1、查询该条质检项目是否等级过
        sdQualityDetail.setContractId(contractId);
        sdQualityDetail.setCreateUid(qualityDetailCustom.getCreateUid());
        SdQualityDetail qualityDetailOld = this.sdQualityDetailMapperCustom.selectByContractAndQuality(sdQualityDetail);
        // 2、若不为空，则调整为删除状态
        if (null != qualityDetailOld) {
          qualityDetailOld.setDel(CodeUtil.TWO);
          qualityDetailOld.setUpdateUid(qualityDetailCustom.getCreateUid());
          qualityDetailOld.setUpdateDate(qualityDetailCustom.getCreateDate());
          this.sdQualityDetailMapper.updateByPrimaryKey(qualityDetailOld);
        }

        // 3、新增质检数据
        sdQualityDetail.setContractId(contractId);
        sdQualityDetail.setDel(CodeUtil.ONE);
        sdQualityDetail.setCreateUid(qualityDetailCustom.getCreateUid());
        sdQualityDetail.setCreateDate(qualityDetailCustom.getCreateDate());
        this.sdQualityDetailMapper.insert(sdQualityDetail);
      }

      // 更新质检进度
      if (qstatus == 1) {
        SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(contractId);
        // 查询质检进度
        int jd = this.sdQualityDetailMapperCustom.selectQualityJd(contractId);
        sdContract.setQualityJd(jd);
        this.sdContractMapper.updateByPrimaryKey(sdContract);
      }
    }
    catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  /**
   * 查询终检待检项目
   * @param qualityModelCustom
   * @return
   */
  @Override
  public String queryQualityModelForFinal(SdQualityModelCustom qualityModelCustom) {
    JSONObject jsonObject2 = new JSONObject();
    String split = "~";
    SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(qualityModelCustom.getContractId());
    if (sdContract != null && null != sdContract.getFinalQuality() && sdContract.getFinalQuality().equals(CodeUtil.ONE)) {
      List<SdQualityDetailCustom> qualityDetailList = this.sdQualityDetailMapperCustom.selectFinalQuality(sdContract.getId());

      if (qualityDetailList.size() > 0) {

        for (SdQualityDetailCustom qualityDetail : qualityDetailList
        ) {
          // 若有考核，添加考核项目
          if (null != qualityDetail.getKhMoney() && qualityDetail.getKhMoney().compareTo(new BigDecimal("0")) == 1) {
            qualityDetail.setData(this.sdQualityDetailMapperCustom.selectFinalKhMoney(qualityDetail.getId()));
          }

          // 若有填写项目则填充之
          if (qualityDetail.getTitle().contains(split)) {
            LogUtil.debug("主题："+qualityDetail.getTitle()+'>' + qualityDetail.getRemark());
            String[] titleArray = StringUtils.split(qualityDetail.getTitle(), split);
            String[] remarkArray = StringUtils.split(qualityDetail.getRemark(), split);
            qualityDetail.setRemark(remarkArray[0]);
            String newTitle = "";
            for (int i = 0; i < titleArray.length; i++) {
              newTitle += titleArray[i] + remarkArray[i+1];
            }
            qualityDetail.setTitle(newTitle);
          }

          /*if (title.equals(qualityDetail.getTitle())) {
          }
          else {
            Map<String, Object> hashMap = new HashMap<>();
            hashMap.put("team", qualityDetail.getTeamName());
            hashMap.put("money", qualityDetail.getTeamMoney());
            List<Map<String, Object>> data = qualityDetail.getData();
            data.add(hashMap);
            qualityDetail.setData(data);
          }*/
        }

        jsonObject2.put("code", sdContract.getFinalQuality());
        jsonObject2.put("data", qualityDetailList);
      }


    }
    else {
      List<SdTeam> sdTeams = this.sdTeamMapperCustom.selectTeams();
      List<SdQualityModelCustom> modelList = this.sdQualityModelMapperCustom.selectFinal();
      JSONObject jsonObject = new JSONObject();
      jsonObject.put("teams", sdTeams);
      jsonObject.put("modelList", modelList);

      jsonObject2.put("code", qualityModelCustom.getFinalQuality());
      jsonObject2.put("data", jsonObject);
    }
    LogUtil.debug("终检标志数据："+JSONObject.toJSONString(jsonObject2));

    return JSONObject.toJSONString(jsonObject2);
  }

  /**
   * 新增终检质检明细
   * @param qualityDetailCustom
   * @return
   */
  @Override
  public BaseResult createFinalQuality(SdQualityDetailCustom qualityDetailCustom) {

    BaseResult br = new BaseResult();

    JSONObject qualityData = JSONObject.parseObject(qualityDetailCustom.getQualityData());
    Integer contractId = qualityData.getInteger("contractId");
    JSONArray dataList = qualityData.getJSONArray("data");
//
//    // 提交状态为暂存
//    int qstatus = 1;

    try {
      for (int i = 0; i < dataList.size(); i++) {
        SdQualityDetail sdQualityDetail = JSONObject.parseObject(dataList.getJSONObject(i).toString(), SdQualityDetail.class);
//        qstatus = sdQualityDetail.getStatus();

        // 1、查询该条质检项目是否等级过
        sdQualityDetail.setContractId(contractId);
        sdQualityDetail.setCreateUid(qualityDetailCustom.getCreateUid());
        SdQualityDetail qualityDetailOld = this.sdQualityDetailMapperCustom.selectByContractAndQuality(sdQualityDetail);

        // 2、新增质检数据
        sdQualityDetail.setContractId(contractId);
        sdQualityDetail.setDel(CodeUtil.ONE);
        sdQualityDetail.setCreateUid(qualityDetailCustom.getCreateUid());
        sdQualityDetail.setCreateDate(qualityDetailCustom.getCreateDate());
        this.sdQualityDetailMapper.insert(sdQualityDetail);

        // 3、新增班组考核明细表
        JSONArray khmxList = dataList.getJSONObject(i).getJSONArray("khmx");
        if (null != khmxList) {
          for (Object obj: khmxList
               ) {
            SdQualityKhmx sdQualityKhmx = JSONObject.parseObject(obj.toString(), SdQualityKhmx.class);
            sdQualityKhmx.setQdId(sdQualityDetail.getId());
            sdQualityKhmx.setDel(CodeUtil.ONE);
            sdQualityKhmx.setCreateUid(sdQualityDetail.getCreateUid());
            sdQualityKhmx.setCreateDate(sdQualityDetail.getCreateDate());
            this.sdQualityKhmxMapper.insert(sdQualityKhmx);
          }
        }
        LogUtil.debug("考核明细："+khmxList);
      }
//
//      // 4、更新质检进度
//      if (qstatus == 1) {
        SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(contractId);
        // 终检进度 1: 通过 2：不过
        sdContract.setFinalQuality(CodeUtil.ONE);
        this.sdContractMapper.updateByPrimaryKey(sdContract);
//      }
    }
    catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  public static void main(String[] args) {
    System.out.println(26*100/26);
  }
}
