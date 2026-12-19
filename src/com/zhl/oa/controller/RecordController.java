package com.zhl.oa.controller;

import com.alibaba.fastjson2.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.ContractService;
import com.zhl.oa.service.RrecordService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * @ProjectName: oa
 * @Package: com.zhl.oa.controller
 * @ClassName: RecordController 返利备案
 * @Author: zhl
 * @Description:
 * @Date: 2021-03-26 17:14
 */
@Controller
@RequestMapping(value = "/rrecord")
public class RecordController extends LogInOutController {

  // 获取功能编号
  private Integer modelId = PropUtil.getInt("img.model.record");

  @Autowired
  private ContractService contractService;
  @Autowired
  private RrecordService rrecordService;
  @Autowired
  private CommonService commonService;

  public RrecordService getRrecordService() {
    return rrecordService;
  }

  public void setRrecordService(RrecordService rrecordService) {
    this.rrecordService = rrecordService;
  }

  public ContractService getContractService() {
    return contractService;
  }

  public void setContractService(ContractService contractService) {
    this.contractService = contractService;
  }

  public CommonService getCommonService() {
    return commonService;
  }

  public void setCommonService(CommonService commonService) {
    this.commonService = commonService;
  }

  /**
   * 初始化返利备案功能菜单
   *
   * @return
   */
  @RequestMapping(value = "/initRecordMain", method = RequestMethod.GET)
  public String initRecordMain() {
    return "rrecord/m_rrecord";
  }

  /**
   * 初始化新增备案页面
   *
   * @return
   */
  @RequestMapping(value = "/initMaintain", method = RequestMethod.GET)
  public String initMaintain(Model model, HttpSession session) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));
    // 获取模块id
    model.addAttribute("modelId", modelId);

    return "rrecord/m_maintain";
  }

  /**
   * 新增返利备案
   *
   * @param model
   * @param session
   * @param sdRrecordCustom
   * @param images
   * @return
   */
  @RequestMapping(value = "/createRecord", method = RequestMethod.POST)
  public String createRecord(Model model, HttpSession session, SdRrecordCustom sdRrecordCustom, String images) {

    sdRrecordCustom.setCreateDate(new Date());
    sdRrecordCustom.setCreateUid(OaUtil.getUId(session));

    BaseResult baseResult = this.rrecordService.createRrecord(sdRrecordCustom);
    if (baseResult.getStatus()) {
      Integer recordId = (Integer) baseResult.getData().get("recordId");
      if (baseResult.getStatus()) {
        if (StringUtils.isNotEmpty(images)) {
          this.commonService.updateImages(images, PropUtil.getInt("img.model.record"), recordId, OaUtil.getUId(session));
        }
      }
    }

    LogUtil.debug("备案新增结果："+baseResult.getMsg());
    model.addAttribute("msg", baseResult.getMsg());
    model.addAttribute("role", session.getAttribute("role"));

    return "forward:queryList?state=0&spr=0";
  }

  /**
   * 20210428
   * 修改返利备案
   * @param model
   * @param session
   * @param sdRrecordCustom
   * @param images
   * @return
   */
  @RequestMapping(value = "/updateRecord", method = RequestMethod.POST)
  public String updateRecord(Model model, HttpSession session, SdRrecordCustom sdRrecordCustom, String images) {

    sdRrecordCustom.setUpdateDate(new Date());
    sdRrecordCustom.setUpdateUid(OaUtil.getUId(session));
    BaseResult baseResult = this.rrecordService.updateRrecord(sdRrecordCustom);

    // 修改图片信息
    if (baseResult.getStatus() && StringUtils.isNotEmpty(images)) {
    Integer recordId = (Integer) baseResult.getData().get("recordId");
      this.commonService.updateImages(images, PropUtil.getInt("img.model.record"), recordId, OaUtil.getUId(session));
    }

    LogUtil.debug(baseResult.getMsg());
    model.addAttribute("msg", baseResult.getMsg());
    model.addAttribute("role", session.getAttribute("role"));

    return "forward:queryList?state=0&spr=0";
  }

  /**
   * 查询备案列表
   * @param model
   * @param session
   * @param rrecordCustom
   * @return
   */
  @RequestMapping(value = "/queryList")
  public String queryList(Model model, HttpSession session, SdRrecordCustom rrecordCustom) {

    LogUtil.debug("状态："+rrecordCustom.getState());
    LogUtil.debug("流程"+rrecordCustom.getSpr());

    rrecordCustom.setId(null);

    rrecordCustom.setLoginUid(OaUtil.getUId(session));
    LogUtil.debug("查询待我审核标识："+rrecordCustom.getSpr());
    LogUtil.debug("rrecordCustom.getSpr： "+rrecordCustom.getSpr());
    rrecordCustom.setDel(CodeUtil.ONE);
    rrecordCustom.setSdRoles((SdRoles) session.getAttribute("role"));
    List<SdRrecordCustom> rrecordList = this.rrecordService.getRrecordByParam(rrecordCustom);

    model.addAttribute("rrecordList", rrecordList);
    // 显示初始审批人
    model.addAttribute("cssprBA", PropUtil.getString("BA.CSSPR"));

    return "rrecord/m_rrecordList";
  }

  /**
   * 查询备案列表
   * @param session
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryAuditCount", method = RequestMethod.POST)
  public Integer queryAuditCount(HttpSession session, @RequestBody JSONObject json) {

    LogUtil.debug("查询待我审核标识state："+json.getInteger("state"));
    LogUtil.debug("查询待我审核标识Spr： "+json.getInteger("spr"));

    SdRrecordCustom rrecordCustom = new SdRrecordCustom();
    rrecordCustom.setLoginUid(OaUtil.getUId(session));

    rrecordCustom.setState(json.getInteger("state"));
    rrecordCustom.setSpr(json.getInteger("spr"));
    rrecordCustom.setDel(CodeUtil.ONE);
    rrecordCustom.setSdRoles((SdRoles) session.getAttribute("role"));
    List<SdRrecordCustom> rrecordList = this.rrecordService.getRrecordByParam(rrecordCustom);

    return rrecordList.size();
  }

  /**
   * 查询返利备案明细
   * @param model
   * @param rrecordCustom
   * @return
   */
  @RequestMapping(value = "queryRrecordDetail", method = RequestMethod.POST)
  public String queryRrecordDetail(Model model, SdRrecordCustom rrecordCustom) {

    SdRrecordCustom rrecordDetail = this.getRrecordService().queryBADetail(rrecordCustom);
    model.addAttribute("rrecordDetail" ,rrecordDetail);
    model.addAttribute("spLogList" ,this.rrecordService.getSpLogByFunId(rrecordDetail.getId()));

    model.addAttribute("modelId", this.modelId);
    return "rrecord/m_view";
  }

  /**
   * 查询返利备案明细
   * @param model
   * @param session
   * @param rrecordCustom
   * @return
   */
  @RequestMapping(value = "queryRrecordForUpdate", method = RequestMethod.POST)
  public String queryRrecordForUpdate(Model model, HttpSession session, SdRrecordCustom rrecordCustom) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));

    SdRrecordCustom rrecordDetail = this.getRrecordService().queryBADetail(rrecordCustom);
    model.addAttribute("rrecordDetail" ,rrecordDetail);
    model.addAttribute("spLogList" ,this.rrecordService.getSpLogByFunId(rrecordDetail.getId()));

    model.addAttribute("modelId", this.modelId);
    return "rrecord/m_maintain";
  }

  /**
   * 20210423
   * 跟当前审批信息查询下级审批人
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryCurrentAudits", method = RequestMethod.POST)
  public SdSpListCustom queryCurrentAudits(@RequestBody JSONObject json) {
    LogUtil.debug("===========================>" + json.getString("currentAudit"));
//    return this.getContractService().getPersons(Integer.valueOf(json.getString("customerId")));
    SdSpListCustom sdSpListCustom = new SdSpListCustom();
    sdSpListCustom.setSpId(modelId);
    sdSpListCustom.setRoles(json.getString("currentAudit"));

    return this.getRrecordService().getCurrentAudits(sdSpListCustom);
  }

  /**
   *20210427
   * 备案审批
   * @param model
   * @param rrecordCustom
   * @param spLogCustom
   * @param sdSpList 审批流程表
   * @return
   */
  @RequestMapping(value = "/baSp", method = RequestMethod.POST)
  public String baSp(Model model, HttpSession session, SdRrecordCustom rrecordCustom, SdSpLogCustom spLogCustom, SdSpList sdSpList) {

    spLogCustom.setSpDate(new Date());
    spLogCustom.setSpId(this.modelId);
    spLogCustom.setSpUser(OaUtil.getUser(session).getName());
    BaseResult baseResult = this.getRrecordService().createBaSP(rrecordCustom, spLogCustom, sdSpList);
    LogUtil.debug("备案审批："+baseResult.getStatus());

    LogUtil.debug("我的state:"+rrecordCustom.getState());
    LogUtil.debug("我的spr:"+rrecordCustom.getSpr());
    rrecordCustom.setId(null);
    return "forward:queryList"; //?state="+rrecordCustom.getState()+"&spr="+rrecordCustom.getSpr();
  }

  /**
   * 20210530
   * 根据所选经销商和联系人、返利类型查询返利情况
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getBAMoney", method = RequestMethod.POST)
  public Map<String, Integer> getBAMoney(@RequestBody com.alibaba.fastjson.JSONObject json) {
    return this.getRrecordService().getBAMoney(json);
  }
}
