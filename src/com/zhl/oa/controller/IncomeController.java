package com.zhl.oa.controller;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.ContractService;
import com.zhl.oa.service.IncomeService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.*;

/**
 * 收入
 *
 * @author zhanglong
 * @date 2020/3/14 11:47
 */
@Controller
@RequestMapping(value = "/income")
public class IncomeController {

  @Autowired
  private ContractService contractService;
  @Autowired
  private IncomeService incomeService;
  @Autowired
  private CommonService commonService;

  // 获取功能编号
  private Integer modelId = PropUtil.getInt("img.model.income");

  /**
   * 预收录入
   *
   * @param model
   * @param session
   * @return
   */
  @RequestMapping(value = "/initYs")
  public String initYsmaintain(Model model, HttpSession session) {

    // 查询所有账号
    model.addAttribute("banks", this.incomeService.getAllBank());
    // 获取当前日期
    model.addAttribute("currentDate", DateUtil.formatDate());
    // 获取模块id
    model.addAttribute("modelId", modelId);

    SdRoles role = OaUtil.getRole(session);
    if (StringUtils.isEmpty(role.getKfxzwk())) {
      // 领用或共享的客户信息
      model.addAttribute("customers", this.contractService.getCustomers(OaUtil.getUId(session)));
      return "income/m_ysmaintain";
    }
    else {
      return "income/m_ysmaintain_kf";
    }
  }

  /**
   * 查询客户信息
   * @param object
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getCompany", method = RequestMethod.POST)
  public List<Tel> queryCompany(@RequestBody JSONObject object) {
    return this.commonService.getCompany(object.getString("company"));
  }

  @RequestMapping(value = "/initYss")
  public String initYsmaintains(Model model, HttpSession session) {

    // 领用或共享的客户信息
//    model.addAttribute("customers", this.contractService.getCustomers(OaUtil.getUId(session)));

    // 查询所有账号
    model.addAttribute("banks", this.incomeService.getAllBank());
    // 获取当前日期
    model.addAttribute("currentDate", DateUtil.formatDate());

    // 获取模块id
    model.addAttribute("modelId", modelId);

    return "income/m_ysmaintain";
  }

  /**
   * 新增预收
   *
   * @param model
   * @param session
   * @return
   */
  @RequestMapping(value = "/createYs", method = RequestMethod.POST)
  public String createYs(Model model, HttpSession session, SdYsCustom ysCustom, RedirectAttributes redirectAttributes) {

    Date currentDate = new Date();
    ysCustom.setCreateDate(currentDate);
    ysCustom.setCreateUid(OaUtil.getUId(session));
    BaseResult br = this.incomeService.createYs(ysCustom);

    if (br.getStatus()) {
      // 关联已上传的图片
      String images = ysCustom.getImages();

      Integer ysId = (Integer) br.getData().get("ysId");
      if (StringUtils.isNotEmpty(images)) {
        this.commonService.updateImages(images, PropUtil.getInt("img.model.income"), ysId, OaUtil.getUId(session)); // String images, Integer funId, Integer uid,
      }

      // switchId不为空，返回手动退定金页面
      if (ysCustom.getSwitchId() != null || br.getData().get("switchId") != null) {
        model.addAttribute("message", br.getMsg());
        return "redirect:/contract/getSwitchForBackDj";
      } else {
        redirectAttributes.addFlashAttribute("ysId", ysId);
        return "redirect:getYsById";
      }
    } else {
      model.addAttribute("msg", br.getMsg());
      return "income/m_ysmaintain";
    }
  }

  /**
   * 修改预收
   *
   * @param session
   * @param ysCustom
   * @param images
   * @param redirectAttributes
   * @return
   */
  @RequestMapping(value = "/updateYs")
  public String updateYs(HttpSession session, SdYsCustom ysCustom, String images, RedirectAttributes redirectAttributes) {

    ysCustom.setUpdateUid(OaUtil.getUId(session));
    BaseResult br = this.incomeService.updateYs(ysCustom);
    if (br.getStatus()) {
      if (StringUtils.isNotEmpty(images)) {
        this.commonService.updateImages(images, PropUtil.getInt("img.model.income"), ysCustom.getId(), OaUtil.getUId(session));
      }
    }

    redirectAttributes.addFlashAttribute("msg", br.getMsg());
    ysCustom.setStatus(CodeUtil.THREE); // 用于返回审核不过标识
    redirectAttributes.addFlashAttribute("ysCustom", ysCustom);

    return "redirect:getYsList";
  }

  /**
   * 根据id查询预收明细
   *
   * @param model
   * @param ysId
   * @return
   */
  @RequestMapping(value = "/getYsById")
  public String getYsById(Model model, HttpSession session, @ModelAttribute("ysId") Integer ysId) {
    SdYsCustom ysCustom = this.incomeService.getById(ysId);
    // 审批权限
    model.addAttribute("hasRole", OaUtil.hasRole(OaUtil.getRole(session).getYsS(), ysCustom.getCreateUid()));
    model.addAttribute("ys", ysCustom);
    // 获取模块id
    model.addAttribute("modelId", modelId);
    return "income/m_ysview";
  }

  /**
   * 查询需要修改的预收信息initYs
   *
   * @param model
   * @param id
   * @return
   */
  @RequestMapping(value = "/getYsToUpdate")
  public String getYsToUpdate(Model model, Integer id) {
    model.addAttribute("ys", this.incomeService.getById(id));
    // 获取模块id
    model.addAttribute("modelId", modelId);
    return "forward:initYs";
  }

  /**
   * 查询预收列表
   *
   * @param model
   * @param ysCustom
   * @param session
   * @return
   */
  @RequestMapping(value = "/getYsList")
  public String getYsList(Model model, @ModelAttribute("ysCustom") SdYsCustom ysCustom, HttpSession session, @ModelAttribute("msg") String msg) {

    ysCustom.setRole(OaUtil.getRole(session).getYsR());
    model.addAttribute("ysList", this.incomeService.getYsList(ysCustom));
    model.addAttribute("status", ysCustom.getStatus());
    model.addAttribute("titleQ", ysCustom.getTitleQ());
    model.addAttribute("bankName", ysCustom.getBankName());
    model.addAttribute("zzrQ", ysCustom.getZzrQ());
    model.addAttribute("msg", msg);
    // 获取模块id
    model.addAttribute("modelId", modelId);

    return "income/m_ysList";
  }


  /**
   * 预收审批
   *
   * @param redirectAttributes
   * @param ysCustom
   * @param session
   * @return
   */
  @RequestMapping(value = "/ysSp")
  public String ysSp(RedirectAttributes redirectAttributes, SdYsCustom ysCustom, HttpSession session) {

    LogUtil.debug("审批备注：" + ysCustom.getSpBz());
    ysCustom.setSpUid(OaUtil.getUId(session));
    BaseResult br = this.incomeService.createYsSp(ysCustom);
    if (!br.getStatus()) {
      redirectAttributes.addFlashAttribute("msg", br.getMsg());
    }
    redirectAttributes.addFlashAttribute("ysCustom", ysCustom);

    return "redirect:getYsList";
  }

  /**
   * 获取客户预收
   *
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getCompanyYs", method = RequestMethod.POST)
  public List<SdYsCustom> getCompanyYs(@RequestBody JSONObject jsonObject) {
    LogUtil.debug("jsonObject::" + jsonObject);
    LogUtil.debug("jsonObject::" + jsonObject.get("companyId"));
    LogUtil.debug("jsonObject::" + jsonObject.getInteger("companyId"));
    return this.incomeService.getCompanyYs(jsonObject.getInteger("companyId"));
  }

  /**
   * 查询待审预收
   *
   * @param model
   * @param yssyCustom
   * @return
   */
  @RequestMapping(value = "/getYsForAudit")
  public String getYsForAudit(Model model, SdYssyCustom yssyCustom) {
    model.addAttribute("ysList", this.incomeService.getYsForAudit(yssyCustom));
    return "income/ysAudit";
  }

  /**
   * 查询预收使用明细
   *
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getYssyList", method = RequestMethod.POST)
  public List<SdYssyCustom> getYssyList(@RequestBody JSONObject json) {
    return this.incomeService.getYssyList(json.getInteger("id"));
  }

  /**
   * 预收使用确认
   *
   * @param model
   * @param yssyCustom
   * @param session
   * @return
   */
  @RequestMapping(value = "ysUseConfirm", method = RequestMethod.POST)
  public String ysUseConfirm(Model model, SdYssyCustom yssyCustom, HttpSession session) {
    yssyCustom.setUpdateUid(OaUtil.getUId(session)); // 审批人标识，不做为变更人用
    LogUtil.debug("审批人：" + yssyCustom.getUpdateUid());
    BaseResult br = this.incomeService.updateYsUseConfirm(yssyCustom);

    model.addAttribute("message", br.getMsg());

    // 财务待审
    if (yssyCustom.getStatus().equals(CodeUtil.ONE)) {
      return "forward:getYsForAudit?status=1&stop=1&isuse=1";
    }
    // 财务记账
    else {
      return "forward:getYsForAudit?status=2&stop=1&isuse=1";
    }
  }

  /**
   * <pre>
   * description: 根据条件查询合同预收信息导出到excel
   * author: zhanglong
   * date: 2020/5/27 17:41
   * </pre>
   *
   * @param
   * @return java.util.List<com.zhl.oa.model.SdYssyCustom>
   **/
  @ResponseBody
  @RequestMapping(value = "/getYsForAuditDownload", method = RequestMethod.POST)
  public String getYsForAuditDownload(@RequestBody JSONObject jsonObject, @RequestHeader String token) {

    LogUtil.debug("头：" + token);
    SdYssyCustom yssyCustom = new SdYssyCustom();
    yssyCustom.setStatus(jsonObject.getInteger("status"));
    yssyCustom.setStop(jsonObject.getInteger("stop"));
    yssyCustom.setIsuse(jsonObject.getInteger("isuse"));

    Map<String, String> ysModel = new HashMap<>();
    ysModel.put("yssyData", this.incomeService.getYsForAuditDownload(yssyCustom));
    ysModel.put("fileName", "预收记账明细表-" + DateUtil.formatDateUnPattern());

    return this.incomeService.getYsForAuditDownload(yssyCustom);
  }

  /**
   * 初始化预收列表页面
   *
   * @return
   */
  @RequestMapping(value = "/initYsList", method = RequestMethod.GET)
  public String initYsList(Model model) {

    // 获取所有银行列表
    model.addAttribute("banks", this.incomeService.getAllBank());
    // 开始日期默认为当月1号
    Calendar calendar = Calendar.getInstance();
    calendar.set(Calendar.DAY_OF_MONTH, 1);
    DateUtil.formatDate(calendar.getTime());
    model.addAttribute("indateBegin", DateUtil.formatDate(calendar.getTime()));
    return "income/ysList";
  }

  @ResponseBody
  @RequestMapping(value = "/getListByParams", method = RequestMethod.POST)
  public List<SdYsCustom> getListByParams(@RequestBody SdYsCustom sdYsCustom) {
    LogUtil.debug("到账日期：" + sdYsCustom.getIndateBegin());
    return this.incomeService.getListByParams(sdYsCustom);
  }

  /**
   * 初始化预收检索页面
   *
   * @return
   */
  @RequestMapping(value = "/initYsDetail", method = RequestMethod.GET)
  public String initYsDetail(Model model) {
    // 获取所有银行列表
    model.addAttribute("banks", this.incomeService.getAllBank());
    // 开始日期默认为当月1号
    Calendar calendar = Calendar.getInstance();
    calendar.set(Calendar.DAY_OF_MONTH, 1);
    DateUtil.formatDate(calendar.getTime());
    model.addAttribute("indateBegin", DateUtil.formatDate(calendar.getTime()));
    return "income/ysDetail";
  }

  /**
   * 根据合同号查询其对应的预收
   *
   * @param sdYsCustom
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryYsDetail", method = RequestMethod.POST)
  public Map<String, Object> queryYsDetail(SdYsCustom sdYsCustom) {
    LogUtil.debug(sdYsCustom.toString());
    Map dataMap = new HashMap();
    dataMap.put("ysList", this.incomeService.queryYsDetail(sdYsCustom));
    dataMap.put("contractNo", sdYsCustom.getContractNo());
    return dataMap;
  }

  /**
   * 根据合同号查询其待结算明细
   *
   * @param sdContractListCustom
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryJsDetail", method = RequestMethod.POST)
  public SdContractListCustom queryJsDetail(SdContractListCustom sdContractListCustom) {
    return this.contractService.queryJsDetail(sdContractListCustom);
  }

  /**
   * 结算
   *
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/createJs", method = RequestMethod.POST)
  public BaseResult createJs(HttpSession session, SdJsdetailCustom sdJsdetailCustom) {

    sdJsdetailCustom.setJsUid(OaUtil.getUId(session));
    sdJsdetailCustom.setJsDate(new Date());
    SdContractListCustom sdContractListCustom = new SdContractListCustom();
    sdContractListCustom.setContractNo(sdJsdetailCustom.getContractNo());
    sdJsdetailCustom.setContractList(this.contractService.queryJsDetail(sdContractListCustom));

    return this.incomeService.createJs(sdJsdetailCustom);
  }

  /**
   * 查询已结算的明细
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/querySdJsDetail", method = RequestMethod.POST)
  public String querySdJsDetail(@RequestBody JSONObject jsonObject) {
    return this.incomeService.querySdJsdetail(jsonObject.getInteger("cid"));
  }

  /**
   * 查询待记账
   *
   * @return
   */
  @RequestMapping(value = "/queryForJz")
  public String queryForJz(Model model) {
    model.addAttribute("ysList", this.incomeService.queryForJz());
    return "income/ysCharge";
  }

  /**
   * 预收记账
   * @param model
   * @param session
   * @param jzCheck
   * @return
   */
  @RequestMapping(value = "/ysJz", method = RequestMethod.POST)
  public String ysJz(Model model, HttpSession session, String[] jzCheck) {
    LogUtil.debug("记账id：" + StringUtils.join(jzCheck, ","));
    SdYsCustom sdYsCustom = new SdYsCustom();
    sdYsCustom.setJzIds(jzCheck);
    sdYsCustom.setJzUid(OaUtil.getUId(session));
    BaseResult baseResult = this.incomeService.updateJz(sdYsCustom);
    model.addAttribute("message", baseResult.getMsg());
    return "forward:queryForJz";
  }

  /**
   * 根据定金查询合同的定金使用明细
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryHtDjDetail", method = RequestMethod.POST)
  public JSONArray queryHtDjDetail(@RequestBody JSONObject jsonObject) {
    return this.incomeService.queryHtDjDetail(jsonObject.getInteger("id"));
  }

//  queryJsDetail
//  public static void main(String[] args) {
//    SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
//    String firstday, lastday;
//    // 获取前月的第一天
//    Calendar cale = Calendar.getInstance();
//    cale.add(Calendar.MONTH, 0);
//    cale.set(Calendar.DAY_OF_MONTH, 1);
//    firstday = format.format(cale.getTime());
//    LogUtil.debug(firstday);
//  }

  @RequestMapping(value = "/initJsKp")
  public String initJsKp(Model model, HttpSession session, SdContractCustom contractCustom) {
//    model.addAttribute("contList", this.incomeService.queryContractJsKp(contractCustom));

    model.addAttribute("year", StringUtils.left(DateUtil.formatYearMonth(), 4));
    return "income/yskpList";
  }

  @RequestMapping(value = "/contJsKp")
  public String queryContractJsKp(Model model, HttpSession session, SdContractCustom contractCustom) {
    model.addAttribute("contList", this.incomeService.queryContractJsKp(contractCustom));
    model.addAttribute("year", StringUtils.left(DateUtil.formatYearMonth(), 4));
    return "income/yskpList";
  }

  /**
   * 查询合同待结算明细和可用金额
   * @param model
   * @param session
   * @param contractListCustom
   * @return
   */
  @RequestMapping(value = "/queryForJs")
  public String queryForJs(Model model, HttpSession session, SdContractListCustom contractListCustom) throws Exception {
//    SdContractListCustom contractListCustom = new SdContractListCustom();
//    contractListCustom.setContractNo(contractCustom.getContractNo());
    model.addAttribute("jsInfo", this.contractService.queryJsDetail(contractListCustom));
    model.addAttribute("kyList", this.incomeService.queryKyMoneyByContNo(contractListCustom.getContractNo()));
    return "income/jsDetail";
  }

  /**
   * 查询结算明细
   * @param model
   * @param session
   * @param contractNo
   * @return
   */
  @RequestMapping(value = "/queryJsDetials", method = RequestMethod.GET)
  public String queryJsDetials(Model model, HttpSession session, String contractNo) {

    Map<String, Object> data = this.incomeService.queryJsDetials(contractNo);
    model.addAttribute("model", data);
    int wj = Integer.valueOf(data.get("wj").toString());
    // 未完结状态下查询可用金额
    if (wj == 0) {
      model.addAttribute("kyList", this.incomeService.queryKyMoneyByContNo(contractNo));
    }
    return "income/jsDetailShow";
  }

  /**
   * 已结算金额退回或退款
   * @param session
   * @param syObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/createJsBack", method = RequestMethod.POST)
  public BaseResult createJsBack(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject syObject) {

    SdYssyListCustom yssyListCustom = com.alibaba.fastjson2.JSONObject.parseObject(syObject.toJSONString(), SdYssyListCustom.class);
    yssyListCustom.setUpdateDate(new Date());
    yssyListCustom.setUpdateUid(OaUtil.getUId(session));
    return this.incomeService.createJsBack(yssyListCustom);
//    model.addAttribute("model", this.incomeService.queryJsDetials(contractNo));
//    model.addAttribute("kyList", this.incomeService.queryKyMoneyByContNo(contractNo));
//    return "income/jsDetailShow";
  }

  /**
   * 追加结算金额
   * @param session
   * @param syObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/createJsAdd", method = RequestMethod.POST)
  public BaseResult createJsAdd(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject syObject) {

    syObject.put("uid", OaUtil.getUId(session));
    return this.incomeService.createJsAdd(syObject);
  }

  /**
   * 修改结算备注和垫付人
   * @param session
   * @param syObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/updateJs", method = RequestMethod.POST)
  public BaseResult updateJs(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject syObject) {

    syObject.put("uid", OaUtil.getUId(session));
    return this.incomeService.updateJs(syObject);
  }

  /**
   * 强制结算完结
   * @param session
   * @param syObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/updateJsWj", method = RequestMethod.POST)
  public BaseResult updateJsWj(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject syObject) {

    BaseResult br = new BaseResult();
    // 判断权限
    if (OaUtil.hasRole(OaUtil.getRole(session).getJsqzwj())) {
      syObject.put("uid", OaUtil.getUId(session));
      return this.incomeService.createJsQzWj(syObject);
    }
    else {
      return br.returnMsg(br, "无强制完结权限！");
    }
  }

  @ResponseBody
  @RequestMapping(value = "/createYsTk", method = RequestMethod.POST)
  public BaseResult createYsTk(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject syObject) {

    BaseResult br = new BaseResult();
    // 判断权限
    if (OaUtil.hasRole(OaUtil.getRole(session).getYsTk())) {
      syObject.put("uid", OaUtil.getUId(session));
      return this.incomeService.createYsTk(syObject);
    }
    else {
      return br.returnMsg(br, "无退款权限！");
    }
  }
}
