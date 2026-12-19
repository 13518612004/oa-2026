package com.zhl.oa.controller;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.SdContractModel;
import com.zhl.oa.model.SdQualityDetailCustom;
import com.zhl.oa.model.SdQualityModelCustom;
import com.zhl.oa.model.SdRoles;
import com.zhl.oa.service.QualityService;
import com.zhl.oa.utils.BaseResult;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.Arrays;
import java.util.Date;

/**
 * 质检模块
 */
@RequestMapping("/quality")
@Controller
public class QualityCheckController {

  @Autowired
  private QualityService qualityService;

  /**
   * 初始化质检
   * @return
   */
  @RequestMapping(value = "/init", method = RequestMethod.POST)
//  public String initCreateQuality(Model model, int contractId, int conListId, int type, int status, int cstatus, SdContractModel contractModel) {
  public String initCreateQuality(Model model, SdContractModel contractModel) {
    /*LogUtil.debug("合同id："+contractId);
    model.addAttribute("contractId", contractId);
    model.addAttribute("conListId", conListId);
    model.addAttribute("type", type);
    model.addAttribute("status", status);
    model.addAttribute("cstatus", cstatus);*/
    LogUtil.debug("合同编号："+contractModel.getContractNo());
    LogUtil.debug("质检id："+contractModel.getQualityJd());
    LogUtil.debug("质检id："+contractModel.getFinalQuality());
    model.addAttribute("contract", contractModel);
    return "quality/m_create";
  }

  /**
   * 根据权限查询质检人员需要检验的项目
   * @param session
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryForCreateQuality", method = RequestMethod.POST, produces = "text/json;charset=UTF-8")
  public String queryForCreateQuality(HttpSession session, @RequestBody JSONObject jsonObject) {
    LogUtil.debug("jsonObject："+ JSONObject.toJSONString(jsonObject));
    SdRoles role = OaUtil.getRole(session);
    if (StringUtils.isEmpty(role.getQualityR())) {
      return "{\"code\":-1}";
    }
    else {
      SdQualityModelCustom qualityModelCustom = new SdQualityModelCustom();
      if (role.getQualityC() != null) {
        qualityModelCustom.setProcessIds(Arrays.asList(role.getQualityC().split(",")));
      }
      qualityModelCustom.setContractId(jsonObject.getInteger("contractId"));
      qualityModelCustom.setQualityJd(jsonObject.getInteger("qualityJd"));
      qualityModelCustom.setFinalQuality(jsonObject.getInteger("finalQuality"));
      qualityModelCustom.setCreateUid(role.getUid());
      LogUtil.debug("质量工序权限：" + role.getQualityC());
      return this.qualityService.queryQalityModel(qualityModelCustom);
    }
  }

  /**
   * 新增过程检验
   * @param session
   * @param qualityData
   * @return
   */
  @RequestMapping(value = "/createQuality", method = RequestMethod.POST)
  public String createQuality(HttpSession session, String qualityData) {
    SdQualityDetailCustom qualityDetailCustom = new SdQualityDetailCustom();
    qualityDetailCustom.setQualityData(qualityData);
    qualityDetailCustom.setCreateUid(OaUtil.getUId(session));
    qualityDetailCustom.setCreateDate(new Date());
    BaseResult s = this.qualityService.createQuality(qualityDetailCustom);
    LogUtil.debug("接收数据为："+qualityData);
    return "forward:init";
  }

  /**
   * 初始化终检
   * @param model
   * @param contractModel
   * @return
   */
  @RequestMapping(value = "/initFinal", method = RequestMethod.POST)
  public String initCreateFinal(Model model, SdContractModel contractModel) {
    LogUtil.debug("合同编号："+contractModel.getContractNo());
    LogUtil.debug("质检id："+contractModel.getQualityJd());
    LogUtil.debug("质检id："+contractModel.getFinalQuality());
    model.addAttribute("contract", contractModel);
    return "quality/m_final";
  }

  /**
   * 查询终检所需的项目
   * @param session
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryForCreateFinal", method = RequestMethod.POST, produces = "text/json;charset=UTF-8")
  public String queryForCreateFinal(HttpSession session, @RequestBody JSONObject jsonObject) {
    SdQualityModelCustom qualityModelCustom = JSONObject.parseObject(JSONObject.toJSONString(jsonObject), SdQualityModelCustom.class);
    return this.qualityService.queryQualityModelForFinal(qualityModelCustom);
  }

  /**
   * 新增终检内容
   * @param session
   * @param qualityData
   * @return
   */
  @RequestMapping(value = "/createFinalQuality", method = RequestMethod.POST)
  public String createFinalQuality(HttpSession session, String qualityData) {
    SdQualityDetailCustom qualityDetailCustom = new SdQualityDetailCustom();
    qualityDetailCustom.setQualityData(qualityData);
    qualityDetailCustom.setCreateUid(OaUtil.getUId(session));
    qualityDetailCustom.setCreateDate(new Date());
    BaseResult s = this.qualityService.createFinalQuality(qualityDetailCustom);
    LogUtil.debug("接收数据为："+qualityData);
    return "forward:initFinal";
  }
}
