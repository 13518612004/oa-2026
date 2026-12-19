
// ~ Package Declaration
// ==================================================

package com.zhl.oa.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.ContractService;
import com.zhl.oa.service.TaskService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.imageio.ImageIO;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.util.*;

// ~ Comments
// ==================================================

/**
 * 合同类.
 *
 * <pre>
 * 历史纪录：
 * 2019年7月14日 张龙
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
 *         </pre>
 * @version $Rev$
 * <p>
 * <p/>
 * $Id$
 */
@Controller
@RequestMapping(value = "/contract")
public class ContractController extends LogInOutController {

  // ~ Static Fields
  // ==================================================

  // ~ Fields
  // ==================================================

  @Autowired
  private ContractService contractService;
  @Autowired
  private CommonService commonService;
  @Autowired
  private TaskService taskService;

  // 获取功能编号
  private Integer modelId = PropUtil.getInt("img.model.contract");
  private Integer invoiceModelId = PropUtil.getInt("img.model.invoiceApply");

  // ~ Constructors
  // ==================================================

  // ~ Methods
  // ==================================================

  /**
   * @return 传回 taskService。
   */
  public TaskService getTaskService() {

    return taskService;
  }

  /**
   * @param taskService 要设定的 taskService。
   */
  public void setTaskService(TaskService taskService) {

    this.taskService = taskService;
  }

  /**
   * @return 传回 commonService。
   */
  public CommonService getCommonService() {

    return commonService;
  }

  /**
   * @param commonService 要设定的 commonService。
   */
  public void setCommonService(CommonService commonService) {

    this.commonService = commonService;
  }

  /**
   * @return 传回 contractService。
   */
  public ContractService getContractService() {

    return contractService;
  }

  /**
   * @param contractService 要设定的 contractService。
   */
  public void setContractService(ContractService contractService) {

    this.contractService = contractService;
  }

  /**
   * 初始化订单系统主页
   *
   * @return
   */
  @RequestMapping(value = "/init")
  public String initContratct(Model model) {
    model.addAttribute("flag", "1");
    return "contract/m_main";
  }

  /**
   * <pre>
   * 2019年7月22日 zhangl
   * 	标准车型页面初始化
   * </pre>
   *
   * @return
   */
  @RequestMapping(value = "/initBzxc")
  public String initBzxc(Model model, HttpSession session) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 选项明细
//    model.addAttribute("options", this.getContractService().getModelOptions(0));
    model.addAttribute("options", this.getContractService().getModelOptions(PropUtil.getInt("contract.model.bz")));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));

    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));

    // 获取模块id
    model.addAttribute("modelId", modelId);

    model.addAttribute("currentDate", DateUtil.formatDate());

    return "contract/m_bzcx";
  }

  /**
   * <pre>
   * 2019年8月7日 zhangl
   * 	获取客户联系人
   * </pre>
   *
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getPerson", method = RequestMethod.POST)
  public List<PersonCustom> getPerson(@RequestBody JSONObject json) {

    LogUtil.debug("===========================>" + json.getString("customerId"));
    return this.getContractService().getPersons(Integer.valueOf(json.getString("customerId")));
  }

  /**
   * <pre>
   * 2019年8月7日 zhangl
   * 	新增标准合同
   * </pre>
   *
   * @param model
   * @param session
   * @param contractListCustom
   * @param htrqStr            合同日期
   * @param ccrqStr            出车日期
   * @param images             上传图片ids
   * @return
   */
  @RequestMapping(value = "/createNewStand", method = RequestMethod.POST)
  public String createNewStand(Model model,
                               HttpSession session,
                               SdContractListCustom contractListCustom,
                               RedirectAttributes attributes,
                               String htrqStr,
                               String ccrqStr,
                               String images) {

    Date currentDate = new Date();
    // 销售人员
    contractListCustom.setCreateUid(OaUtil.getUId(session));
    // 创建日期
    contractListCustom.setCreateDate(currentDate);
    // 合同签订日期
    contractListCustom.setHtrq(this.parseDate(htrqStr));
    // 出车日期
    contractListCustom.setCcrq(this.parseDate(ccrqStr));

    Map<String, String> map = this.contractService.createContract(contractListCustom);
    model.addAttribute("data", map);
    session.setAttribute("conListId", map.get("conListId"));
    attributes.addFlashAttribute("conListId", map.get("conListId"));

    // 关联已上传的图片
    if (StringUtils.isNotEmpty(images)) {
      this.commonService.updateImages(images, PropUtil.getInt("img.model.contract"), Integer.valueOf(map.get("contractId")), OaUtil.getUId(session));
    }

    return "redirect:getContractDetail";
  }

  /**
   * <pre>
   * 2019年8月8日 zhangl
   * 	日期字符转日期
   * </pre>
   *
   * @param dateStr 日期字符串yyyy-MM-dd
   * @return
   */
  private Date parseDate(String dateStr) {

    return StringUtils.isNotEmpty(dateStr) ? DateUtil.parseDate(dateStr) : null;
  }

  /**
   * <pre>
   * 2019年8月10日 zhangl
   * 	查询合同明细
   * </pre>
   *
   * @param model
   * @param session
   * @param attributes
   * @param conListId  合同id
   * @return
   * @throws Exception
   */
  @RequestMapping(value = "/getContractDetail")
  public String getContractDetail(Model model, HttpSession session, RedirectAttributes attributes, Integer conListId) throws Exception {

    if (conListId == null) {
      // session.getAttribute("conListId")
      Object conListIdObj = session.getAttribute("conListId");
      if (null != conListIdObj) {
        LogUtil.debug("合同明细id："+conListIdObj);
        conListId = Integer.valueOf(conListIdObj.toString());
      } else {
        conListId = 0;
      }
    }

    SdContractListCustom contractDetail = this.getContractService().getContractDetail(conListId);

    // 移除session中的conListId（减少缓存）
    session.removeAttribute("conListId");

    if (null != contractDetail) {

      int uid = OaUtil.getUId(session);

      LogUtil.debug("contractDetail >>" + contractDetail);
      LogUtil.debug("contractDetail.getStatus() >>" + contractDetail.getStatus());
      LogUtil.debug("uid >>" + uid);
      LogUtil.debug("contractDetail.getSpUid() >>" + contractDetail.getSpUid());

      // 判断是否为审批人
      if (contractDetail.getStatus() == 0
              && (OaUtil.contains(PropUtil.getString(CodeUtil.PROP_ROLE, "HT.NQ.SP"), uid + "")
              || (contractDetail.getSpUid() != null && contractDetail.getSpUid() == uid))) {
        // 是否审批人标识
        model.addAttribute("isSPR", true);

        LogUtil.debug("新旧："+contractDetail.getTrans());

        // 获取下级审批人列表
        model.addAttribute("spUsers", this.getContractService().getSpUsers(contractDetail));

        // 如果审批人为内勤，并且合同尚未生效时，带出车辆类型来
        if (contractDetail.getVersion() == 0 && contractDetail.getSpLid() == 1) {
          model.addAttribute("carTypes", this.getTaskService().getAll());
        }

        // sp_ord
        // 若为公告审批，则显示公告信息
        Integer spOrd = contractDetail.getSpOrd();
        if (spOrd != null && spOrd == PropUtil.getInteger(CodeUtil.PROP_ROLE, "HT.SP.GG")) {
          // 公告审批标识
          model.addAttribute("isGGSP", true);
        }
      }

      // 合同生效后，查询公告信息`
      if (contractDetail.getVersion() >= 1) {
        model.addAttribute("ggxx", this.getContractService().getGgxx(contractDetail.getId()));
      }

      // 获取审批信息
      model.addAttribute("spDetails", this.getCommonService().getSpDetails(contractDetail.getId()));

      // 获取变更项
      model
              .addAttribute("conBg",
                      this
                              .getContractService()
                              .getConBg(contractDetail.getVersion(), contractDetail.getStatus(), contractDetail.getId(), uid, 1));
    }

    model.addAttribute("contract", contractDetail);
    // 获取合同定金
    model.addAttribute("djList", this.getContractService().getHtDj(contractDetail.getContractId()));

    // 判断登录人员是否有权限查看价格和客户信息
    model.addAttribute("hasRole", OaUtil.containsRole("HT.XSJG", OaUtil.getUId(session)));
    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));

    // 获取模块id
    model.addAttribute("modelId", modelId);
    // 获取批量单对应的合同号
    model.addAttribute("batchList", this.contractService.getBatchContract(contractDetail.getContractId()));

    return "contract/m_bzxcck";
  }

  /**
   * <pre>
   * 2019年8月12日 zhangl
   * 	合同列表
   * </pre>
   *
   * @param model
   * @param session
   * @param status -1:审批不通过 0：待审批 1：审批通过
   * @param cstatus 合同主表状态
   * @param type 1:待我审批 2：权限查看
   * @param version 合同版本
   * @return
   */
  @RequestMapping(value = "/getHtList")
  public String getHtList(Model model, @ModelAttribute("status") Integer status, @ModelAttribute("cstatus") Integer cstatus, @ModelAttribute("type") Integer type, @ModelAttribute("version") Integer version, HttpSession session, SdContractListCustom contractListCustom) {
    //public String getHtList(Model model, HttpSession session, @ModelAttribute("contractListCustom") SdContractListCustom contractListCustom) {

    LogUtil.debug("type::" + type);
    LogUtil.debug("status::" + status);
    LogUtil.debug("cstatus::" + cstatus);
//		LogUtil.debug("attributes.getFlashAttributes().get(\"status\")::" + attributes.getFlashAttributes().get("status"));
// TODO: cstatus

    Gate user = OaUtil.getUser(session);
    // 查看合同变更的标识
    if (version == 1 && contractListCustom.getBgrqBegin() == null) {
      String firstDayOfMonth = OaUtil.getFirstDayOfMonth();
      // 20240506 add 当前日期所在月的第一天
      model.addAttribute("firstDayOfMonth", firstDayOfMonth);
      contractListCustom.setBgrqBegin(firstDayOfMonth);
    }
    model.addAttribute("htList", this.getContractService().getHtList(user, status, type, cstatus, version, contractListCustom));
    model.addAttribute("hasRole", OaUtil.containsRole("HT.XSJG", OaUtil.getUId(session)));
// return "contract/m_htList?type="+type+"&status="+status+"&cstatus="+cstatus;
    return "contract/m_htList";
  }

  /**
   * 2019年8月17日 zhangl
   * 初始化修改或变更页面
   *
   * @param model
   * @param session
   * @param conListId
   * @param flag      标识：1查询；2修改
   * @param typeId 车型标识id
   * @return
   */
  @RequestMapping(value = "/initUpdateBzxc")
  public String initUpdateBzxc(Model model, HttpSession session, Integer conListId, Integer flag, String typeId) {

    SdContractListCustom conListCustom = this.getContractService().getContractDetail(conListId);

    // 选项明细
    model.addAttribute("options", this.getContractService().getModelOptions((conListCustom.getTrans() == 1) ? CodeUtil.THREE : this.getConractModel(typeId)));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));
    // 获取变更项
    model.addAttribute("conBg", this.getContractService().getConBg(conListCustom.getVersion(), conListCustom.getStatus(), conListCustom.getId(), OaUtil.getUId(session), flag));
    // 合同明细
    model.addAttribute("detail", conListCustom);
    // 出车日期 231014 add
    model.addAttribute("ccrq", DateUtil.formatDate(conListCustom.getCcrq()));
    LogUtil.debug("新旧车："+conListCustom.getTrans());
    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));
    // 获取模块id
    model.addAttribute("modelId", this.modelId);
    // 操作类型：1变更 2修改
    model.addAttribute("flag", flag);
    return "contract/" + this.checkType(typeId, conListCustom.getTrans());

    /*
    // TODO:
    if (conListCustom.getVersion() == 0 && conListCustom.getStatus() == -1 && flag == 2) {

      // 选项明细
      model.addAttribute("options", this.getContractService().getModelOptions((conListCustom.getTrans() == 1) ? CodeUtil.THREE : this.getConractModel(typeId)));
      // 用户信息
      model.addAttribute("user", OaUtil.getUser(session));
      // 获取变更项
      model.addAttribute("conBg", this.getContractService().getConBg(conListCustom.getVersion(), conListCustom.getStatus(), conListCustom.getId(), OaUtil.getUId(session), flag));
      // 合同明细
      model.addAttribute("detail", conListCustom);
      LogUtil.debug("新旧车："+conListCustom.getTrans());
      // 判断登录人员是否有权限查看优惠价
      model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));
      // 获取模块id
      model.addAttribute("modelId", this.modelId);
      return "contract/" + this.checkType(typeId, conListCustom.getTrans());
    }
    else {
      Map<String, Object> conBg = this.getContractService().getConBg(conListCustom.getVersion(), conListCustom.getStatus(), conListCustom.getId(), OaUtil.getUId(session), flag);
      // 获取变更项
      model.addAttribute("conBg", conBg);
      // 合同明细
      model.addAttribute("contract", conListCustom);
      // 标识 2：修改
      model.addAttribute("flag", flag);
      // 判断登录人员是否有权限查看优惠价
      model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));
      // 获取模块id
      model.addAttribute("modelId", modelId);
      return "contract/m_htbg";
    }*/
  }

  /**
   * 根据车型编号返回车型标志。单车:m_dcMaintain , 骨架：m_gjMaintain
   * @param typeId
   * @param trans
   * @return
   */
  private String checkType(String typeId, Integer trans) {

    String type = "m_htxg";

    // 旧车
    if (trans ==  1) {
      type = "m_wxMaintain";
    }
    // 新车
    else {
      // 单车
      if (OaUtil.contains(PropUtil.getString("contract.type.dc"), typeId)) {
        type = "m_dcMaintain";
      }
      // 骨架
      else if (OaUtil.contains(PropUtil.getString("contract.type.gj"), typeId)) {
        type = "m_gjMaintain";
      }
      // 侧翻
      else if (OaUtil.contains(PropUtil.getString("contract.type.cf"), typeId)) {
        type = "m_cfMaintain";
      }
      // 低平板
      else if (OaUtil.contains(PropUtil.getString("contract.type.dpb"), typeId)) {
        type = "m_dpbMaintain";
      }
    }

    return type;
  }

  /**
   * 根据车型id，获取对应的modelId
   * @param typeId
   * @return
   */
  private Integer getConractModel(String typeId) {
    int modelId = 0;
    /**
     * 判断是否为单车
     */
    if (OaUtil.contains(PropUtil.getString("contract.type.dc"), typeId)) {
      modelId = PropUtil.getInt("contract.model.dc");
    }
    /**
     * 判断是否骨架车
     */
    else if (OaUtil.contains(PropUtil.getString("contract.type.gj"), typeId)) {
      modelId = PropUtil.getInt("contract.model.gj");
    }
    /**
     * 判断是否侧翻车
     */
    else if (OaUtil.contains(PropUtil.getString("contract.type.cf"), typeId)) {
      modelId = PropUtil.getInt("contract.model.cf");
    }
    /**
     * 判断是低平板
     */
    else if (OaUtil.contains(PropUtil.getString("contract.type.dpb"), typeId)) {
      modelId = PropUtil.getInt("contract.model.dpb");
    }
    else {
      modelId = PropUtil.getInt("contract.model.bz");
    }
    return modelId;
  }

  /**
   * <pre>
   * 2019年8月19日 zhangl
   * 	修改或变更合同
   * </pre>
   *
   * @param model
   * @param session
   * @param contractList
   * @param images
   * @param funId        合同id
   * @return
   */
  @RequestMapping(value = "/updateHt", method = RequestMethod.POST)
  public String updateHt(Model model, HttpSession session, SdContractListCustom contractList, String images, Integer funId) {

    LogUtil.debug("价格列表2：" + contractList.getCpriceList());
    LogUtil.debug("备注列表：" + contractList.getBzList());

    Gate user = OaUtil.getUser(session);
    contractList.setUpdateUid(user.getOrd());
    contractList.setCreateUser(user.getName());
    int code = this.getContractService().updateContractList(contractList);

    if (code <= 0) {
      model.addAttribute("message", PropUtil.getMsg("M011"));
    } else {
      session.setAttribute("conListId", code);
    }

    // TODO 显示funId
    LogUtil.debug("修改或变更合同的funId：" + funId);
    // 关联已上传的图片
    if (StringUtils.isNotEmpty(images)) {
      this.commonService.updateImages(images, PropUtil.getInt("img.model.contract"), funId, OaUtil.getUId(session));
    }

    return "forward:getContractDetail";
  }

  /**
   * <pre>
   * 2019年9月21日 zhangl
   * 	提交合同审批
   * </pre>
   *
   * @param session
   * @param spDetailCustom 审批详情
   * @param ggxxCustom     公告信息
   * @return
   */
  @RequestMapping(value = "/htsp", method = RequestMethod.POST)
  public String htsp(HttpSession session, RedirectAttributes attributes, SdContractListCustom contractListCustom, SdSpDetailCustom spDetailCustom, SdGgxxCustom ggxxCustom) {

    spDetailCustom.setSpUser(OaUtil.getUser(session).getName());
    spDetailCustom.setDate(new Date());
    LogUtil.debug(spDetailCustom.getListId());
    LogUtil.debug(spDetailCustom.getName());
    LogUtil.debug(spDetailCustom.getOrd());
    LogUtil.debug(spDetailCustom.getRemark());
    LogUtil.debug(spDetailCustom.getSpjg());
    // 修改人
    ggxxCustom.setUpdateUid(OaUtil.getUId(session));
    BaseResult baseResult = this.getContractService().createHtSp(spDetailCustom, ggxxCustom);

    attributes.addFlashAttribute("message", StringUtils.isNotEmpty(baseResult.getMsg()) ? baseResult.getMsg() : null);

    // type=1&status=0

    LogUtil.debug("type》》" + contractListCustom.getType());
    LogUtil.debug("status》》" + contractListCustom.getStatus());
    LogUtil.debug("cstatus》》" + contractListCustom.getCstatus());
    LogUtil.debug("Version》》" + contractListCustom.getVersion());

    attributes.addFlashAttribute("type", contractListCustom.getType());
    attributes.addFlashAttribute("status", contractListCustom.getStatus());
    attributes.addFlashAttribute("cstatus", contractListCustom.getCstatus());
    attributes.addFlashAttribute("version", contractListCustom.getVersion());

    attributes.addFlashAttribute("contractListCustom", contractListCustom);
    return "redirect:getHtList";
  }

  /**
   * <pre>
   * 2019年11月6日 zhangl
   * 	定车合同模板
   * </pre>
   *
   * @param model
   * @param session
   * @param conListId
   * @return
   * @throws Exception
   */
  @RequestMapping(value = "/htModel", method = RequestMethod.GET)
  public String htModel(Model model, HttpSession session, Integer conListId) throws Exception {

    if (conListId == null) {
      // session.getAttribute("conListId")
      Object conListIdObj = session.getAttribute("conListId");
      if (null != conListIdObj) {
        conListId = Integer.valueOf(conListIdObj.toString());
      } else {
        conListId = 0;
      }
    }

    LogUtil.debug("我的新ID :" + session.getAttribute("conListId"));

    SdContractListCustom contractDetail = this.getContractService().getContractDetail(conListId);

    // 移除session中的conListId（减少缓存）
    session.removeAttribute("conListId");

    if (null != contractDetail) {

      int uid = OaUtil.getUId(session);

      LogUtil.debug("contractDetail >>" + contractDetail);
      LogUtil.debug("contractDetail.getStatus() >>" + contractDetail.getStatus());
      LogUtil.debug("uid >>" + uid);
      LogUtil.debug("contractDetail.getSpUid() >>" + contractDetail.getSpUid());

      // 判断是否为审批人
      if (contractDetail.getStatus() == 0
              && (OaUtil.contains(PropUtil.getString(CodeUtil.PROP_ROLE, "HT.NQ.SP"), uid + "")
              || (contractDetail.getSpUid() != null && contractDetail.getSpUid() == uid))) {
        // 是否审批人标识
        model.addAttribute("isSPR", true);
        // 获取下级审批人列表
        model.addAttribute("spUsers", this.getContractService().getSpUsers(contractDetail));

        // 如果审批人为内勤，并且合同尚未生效时，带出车辆类型来
        if (contractDetail.getVersion() == 0 && contractDetail.getSpLid() == 1) {
          model.addAttribute("carTypes", this.getTaskService().getAll());
        }

        // sp_ord
        // 若为公告审批，则显示公告信息
        Integer spOrd = contractDetail.getSpOrd();
        if (spOrd == PropUtil.getInteger(CodeUtil.PROP_ROLE, "HT.SP.GG")) {
          // 公告审批标识
          model.addAttribute("isGGSP", true);
        }
      }

      // 合同生效后，查询公告信息
      if (contractDetail.getVersion() >= 1) {
        model.addAttribute("ggxx", this.getContractService().getGgxx(contractDetail.getId()));
      }

      // 获取审批信息
      model.addAttribute("spDetails", this.getCommonService().getSpDetails(contractDetail.getId()));

      // 获取变更项
      model
              .addAttribute("conBg",
                      this
                              .getContractService()
                              .getConBg(contractDetail.getVersion(), contractDetail.getStatus(), contractDetail.getId(), uid, 1));
    }

    model.addAttribute("contract", contractDetail);

    // 获取合同定金
    model.addAttribute("djList", this.getContractService().getHtDj(contractDetail.getContractId()));

    // 判断登录人员是否有权限查看价格和客户信息
    model.addAttribute("hasRole", OaUtil.containsRole("HT.XSJG", OaUtil.getUId(session)));
    // 当前系统日期
    model.addAttribute("currentDate", new Date());

    // 获取模块id
    model.addAttribute("modelId", modelId);
    return "contract/htmodel";
  }

  /**
   * <pre>
   * 2019年12月6日 zhangl
   * 	手机端查看库存
   * </pre>
   *
   * @param model
   * @param session
   * @param contractCustom
   * @return
   * @throws Exception
   */
  @RequestMapping(value = "/getKucun")
  public String getKucun(Model model, HttpSession session, SdContractCustom contractCustom) {

    contractCustom.setCreateUid(OaUtil.getUId(session));
    model.addAttribute("kucunList", this.getContractService().getKucun(contractCustom));
    model.addAttribute("curDate", DateUtil.formatDate());
    return "contract/m_kucun";
  }

  /**
   * 查看共享库存（手机）
   *
   * @param model
   * @param session
   * @param contractCustom
   * @return
   */
  @RequestMapping(value = "/getGxkc")
  public String getGxkc(Model model, HttpSession session, SdContractCustom contractCustom) {

    LogUtil.debug("查看共享库存。。。。。。。。。。。。。。");
    model.addAttribute("gxkcList", this.getContractService().getGxkc(contractCustom));
    return "contract/m_gxkc";
  }

  /**
   * 查询所有的销售区域
   *
   * @return
   */
  @RequestMapping(value = "/getAreas", method = RequestMethod.POST)
  @ResponseBody
  public List<Sortonehy> getAreas() {

    Sortonehy sortonehy = new Sortonehy();
    sortonehy.setGate2(CodeUtil.XSDQ);
    return this.getCommonService().getSortonehy(sortonehy);
  }

  /**
   * 初始化配置信息
   *
   * @param model
   * @param session
   * @return
   */
  @RequestMapping(value = "/initPzxx", method = RequestMethod.GET)
  public String initPzxx(Model model, HttpSession session) {

    model.addAttribute("fields", this.getContractService().getFieldsBySort());
    return "contract/pzxx";
  }

  /**
   * 查看合同配置信息
   *
   * @param model
   * @param contractCustom
   * @return
   */
  @RequestMapping(value = "/getPzxx", method = RequestMethod.POST)
  public String getPzxx(Model model, SdContractCustom contractCustom) {
    model.addAttribute("fields", this.getContractService().getFieldsBySort());
    model.addAttribute("contracts", this.getContractService().getPzxx(contractCustom));
    return "contract/pzxx";
  }

  /**
   * 提车申请初始化
   *
   * @return
   */
  @RequestMapping(value = "/initApply", method = RequestMethod.GET)
  public String initApply() {

    return "contract/m_tcsq";
  }

  /**
   * 根据合同号查询需要提车的信息
   *
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getForTiche", method = RequestMethod.POST)
  public List<Map<String, Object>> getForTiche(@RequestBody JSONObject json) {
    return this.getContractService().getForTiche(json.get("contractNo").toString());
  }

  /**
   * 新增提车计划
   *
   * @param model
   * @param planTicheCustom
   * @return
   */
  @RequestMapping(value = "/createPlanTiche", method = RequestMethod.POST)
  public String creatPlanTiche(Model model, HttpSession session, SdPlanTicheCustom planTicheCustom) {

    planTicheCustom.setCreateUid(OaUtil.getUId(session));
    String msg = this.getContractService().creatPlanTiche(planTicheCustom);

    if (msg != null) {

      SdPlanTicheCustom planTiche = new SdPlanTicheCustom();
      planTiche.setId(Integer.valueOf(msg));
      model.addAttribute("ticheList", this.getContractService().getTicheList(planTiche));
    } else {
      model.addAttribute("message", PropUtil.getMsg("999"));
    }

    return "contract/m_tcsqList";
  }

  /**
   * 初始化提车申请列表
   *
   * @return
   */
  @RequestMapping(value = "/initTicheList")
  public String initTicheList() {
    return "contract/m_tcsqList";
  }

  /**
   * @param model
   * @param planTicheCustom
   * @return
   */
  @RequestMapping(value = "/getTicheList")
  public String getTicheList(Model model, SdPlanTicheCustom planTicheCustom) {

    model.addAttribute("ticheList", this.getContractService().getTicheList(planTicheCustom));
    return "contract/m_tcsqList";
  }

  /**
   * 查询提车申请明细
   *
   * @param model
   * @param ticheId
   * @return
   */
  @RequestMapping(value = "/getTicheDetail", method = RequestMethod.POST)
  public String getTicheDetail(Model model, Integer ticheId) {

    model.addAttribute("tiche", this.getContractService().getTicheById(ticheId));
    return "contract/m_tcsqDetail";
  }

  /**
   * 变更公告信息
   *
   * @param session
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/updateGgxx", method = RequestMethod.POST)
  public BaseResult updateGgxx(HttpSession session, @RequestBody JSONObject jsonObject) {

    LogUtil.debug("jsonObject>>>" + jsonObject.toString());

    SdGgxx sdGgxx = JSONObject.parseObject(String.valueOf(jsonObject), SdGgxx.class); //(SdGgxx) jsonObject;

    sdGgxx.setUpdateUid(OaUtil.getUId(session));
    sdGgxx.setUpdateDate(new Date());

    LogUtil.debug("公告型号：" + sdGgxx.getGgxh());

    return this.getContractService().updateGgxx(sdGgxx);
  }

  /**
   * 新增装配下计划
   *
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/createZpplan", method = RequestMethod.POST)
  public BaseResult createZpplan(HttpSession session, @RequestBody JSONObject jsonObject) {

    SdContract contract = new SdContract();
    contract.setId(jsonObject.getInteger("id"));
    contract.setZpplanUid(OaUtil.getUId(session));
    return this.getContractService().createZpplan(contract);
  }

  /**
   * <pre>
   * description: 初始化调车申请页面
   * author: zhanglong
   * date: 2020/4/16 11:54
   * </pre>
   *
   * @param model
   * @return java.lang.String
   **/
  @RequestMapping(value = "/initSqSwitch")
  public String initTcSq(Model model, HttpSession session) {
    Integer uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    return "contract/m_tcsq";
  }

  /**
   * <pre>
   * description: 根据合同号查询调车信息
   * author: zhanglong
   * date: 2020/4/16 14:06
   * </pre>
   *
   * @param jsonObject
   * @return com.zhl.oa.model.SdContractListCustom
   **/
  @ResponseBody
  @RequestMapping(value = "/getContForTc", method = RequestMethod.POST)
  public SdContractListCustom getContForTc(@RequestBody JSONObject jsonObject) {
    return this.contractService.getContForTc((String) jsonObject.get("contractNo"));
  }


  /**
   * <pre>
   * description: 新增申请调车
   * author: zhanglong
   * date: 2020/4/22 16:31
   * </pre>
   *
   * @param model
   * @param switchCustom
   * @return java.lang.String
   **/
  @RequestMapping(value = "/createSqSwitch", method = RequestMethod.POST)
  public String createSqSwitch(Model model, HttpSession session, SdSwitchCustom switchCustom) {

    switchCustom.setCreateUid(OaUtil.getUId(session));
    BaseResult baseResult = this.contractService.createSwitch(switchCustom);
    if (baseResult.getStatus()) {
      model.addAttribute("message", "新增申请调车成功！");
      model.addAttribute("status", CodeUtil.ONE); // 待审
      return "forward:getSwitchList?status=1";
    } else {
      model.addAttribute("message", baseResult.getMsg());
      return "forward:initSqSwitch";
    }
  }

  @RequestMapping(value = "/getSwitchList")
  public String getSwitchList(Model model, HttpSession session, Integer status, SdSwitchCustom sdSwitchCustom) {
//    SdSwitchCustom sdSwitchCustom = new SdSwitchCustom();
    sdSwitchCustom.setStatus(status);
    SdRoles roles = OaUtil.getRole(session);
    sdSwitchCustom.setRoles(OaUtil.parseStringToList(roles.getTcR()));
    LogUtil.debug("权限：" + sdSwitchCustom.getRoles());
    model.addAttribute("switchList", this.getContractService().getSwitchList(sdSwitchCustom));
    model.addAttribute("bSpdate", this.getBSpdate());

    return "contract/m_switchList";
  }

  /**
   * 获取默认起始审批通过查询日期
   *
   * @return
   */
  private String getBSpdate() {
    Calendar dateTime = Calendar.getInstance();
    int month = dateTime.get(Calendar.MONTH);
    month -= PropUtil.getInt("tctg.last.month");
    dateTime.set(Calendar.MONTH, month);
    dateTime.set(Calendar.DAY_OF_MONTH, 1);

    return DateUtil.formatDate(dateTime.getTime());
  }

  /**
   * <pre>
   * description: 查询调车明细（并判断是否有审批权限）
   * author: zhanglong
   * date: 2020/4/26 11:52
   * </pre>
   *
   * @param model
   * @param session
   * @param switchId
   * @return java.lang.String
   **/
  @RequestMapping(value = "/getSwitchDetail", method = RequestMethod.POST)
  public String getSwitchDetail(Model model, HttpSession session, Integer switchId) {

    SdSwitchCustom switchDetail = this.getContractService().getSwitchDetail(switchId);
    // 判断是否有调车审批权限
    SdRoles roles = OaUtil.getRole(session);
    LogUtil.debug("roles:》》》" + roles);
    LogUtil.debug("roles:getTcS》》》" + roles.getTcS());
    LogUtil.debug("roles:switchDetail.getCreateUid()》》》" + switchDetail.getCreateUid());

    model.addAttribute("tcRole", OaUtil.hasRole(OaUtil.getRole(session).getTcS(), switchDetail.getCreateUid()));
    model.addAttribute("switchDetail", switchDetail);

    return "contract/m_switchDetail";
  }

  /**
   * <pre>
   * description: 提交审批调车
   * author: zhanglong
   * date: 2020/4/28 17:23
   * </pre>
   *
   * @param model
   * @param session
   * @param switchCustom
   * @return java.lang.String
   **/
  @RequestMapping(value = "updateSpSwitch", method = RequestMethod.POST)
  public String updateSpSwitch(Model model, HttpSession session, SdSwitchCustom switchCustom) {

    switchCustom.setSpUid(OaUtil.getUId(session));
    BaseResult baseResult = this.getContractService().updateSpSwitch(switchCustom);
    model.addAttribute("message", baseResult.getMsg());

    if (baseResult.getStatus()) {
      model.addAttribute("stataus", CodeUtil.ONE); // 待审
      return "forward:getSwitchList";
    } else {
      model.addAttribute("switchId", switchCustom.getId()); // 返回审核页面
      return "forward:getSwitchDetail?switchId=" + switchCustom.getId();
    }
  }

  /**
   * <pre>
   * description: 查询待手动退定金的变更
   * author: zhanglong
   * date: 2020/5/12 11:23
   * </pre>
   *
   * @param model
   * @return java.lang.String
   **/
  @RequestMapping(value = "/getSwitchForBackDj")
  public String getSwitchForBackDj(Model model) {
    SdSwitchCustom switchCustom = new SdSwitchCustom();
    switchCustom.setVersion(CodeUtil.THREE); // 手动退回
    switchCustom.setStatus(CodeUtil.TWO); // 审核通过

    // 查询所有账号
    model.addAttribute("banks", this.getContractService().getAllBank());
    // 待手动退定金列表
    model.addAttribute("switchList", this.getContractService().getSwitchByParams(switchCustom));

    return "income/createYs";
  }

  /**
   * <pre>
   * description: 查询调车记录
   * author: zhanglong
   * date: 2020/5/25 9:32
   * </pre>
   *
   * @param jsonObject
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  @ResponseBody
  @RequestMapping(value = "/getSwitchLog", method = RequestMethod.POST)
  public List<SdSwitchCustom> getSwitchLog(@RequestBody JSONObject jsonObject) {
    Object obj = jsonObject.get("contractId");
    Integer contractId = (obj != null) ? Integer.valueOf((String) obj) : 0;
    return this.getContractService().getSwitchLog(contractId);
  }

  /**
   * @Description 根据合同号查询数据生成派工单
   * @Param contractNo
   * @Return
   * @Date 2020-11-29 14:59
   * @Author
   */
  @RequestMapping(value = "/getDispatch", method = RequestMethod.GET)
  public String getDispatch(Model model, Integer conListId, Integer status, Integer cId) {

    String location = "dispatch";
    switch (status) {
      case 0:
        // status为0时的派工制单，查询合同的默认值
        model.addAttribute("dispatchData", this.contractService.getDispatch(conListId));
        break; // 必须break，否则会穿透到下一个case
      case 1:
        // status为1时派工待审，只需要查询派工单中的内容
        /*SdContractDispatchCustom sdContractDispatchCustom = this.contractService.queryDispatchDetails(cId);
        model.addAttribute("dispatch", sdContractDispatchCustom);
        model.addAttribute("spList", this.contractService.getDispatchSpList(sdContractDispatchCustom.getId()));
        location = "dispatchShow";*/


        // status为1时 派工暂存
        SdContractDispatchCustom sdContractDispatchCustom = this.contractService.queryDispatchDetails(cId);
        model.addAttribute("dispatchData", sdContractDispatchCustom);
        location = "dispatchUpdate";
        break;
      case 2:
        // status为2时派工审批不过，需要查询派工内容
        SdContractDispatchCustom sdContractDispatchCustom2 = this.contractService.queryDispatchDetails(cId);
        model.addAttribute("dispatchData", sdContractDispatchCustom2);
//        model.addAttribute("spList", this.contractService.getDispatchSpList(sdContractDispatchCustom2.getId()));
        location = "dispatchUpdate";
        break;
    }

    return "task/" + location;
  }

  /**
   * 创建派工单
   * @param model
   * @param contractDispatch
   * @return
   */
  @RequestMapping(value = "/createDispatch", method = RequestMethod.POST)
  public String createDispatch(Model model, HttpSession session, SdContractDispatchCustom contractDispatch) {
    contractDispatch.setZdDate(new Date());
    contractDispatch.setZdr(OaUtil.getUId(session));
    BaseResult br = this.contractService.createDispatch(contractDispatch);

    return this.dispatchLocation(model, br);
  }

  /**
   * 修改派工单
   * @param session
   * @param session
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/updateDispatch", method = RequestMethod.POST)
  public BaseResult updateDispatch(HttpSession session, @RequestBody JSONObject jsonObject) {

    SdContractDispatchCustom contractDispatch = jsonObject.toJavaObject(SdContractDispatchCustom.class);
    contractDispatch.setZdDate(new Date());
    contractDispatch.setZdr(OaUtil.getUId(session));
    BaseResult br = this.contractService.updateDispatch(contractDispatch);
//    return JSONObject.toJSONString(br);
    return this.contractService.updateDispatch(contractDispatch);
  }

  /**
   * 新增审批
   * @param session
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/createDispatchSp", method = RequestMethod.POST)
  public BaseResult createDispatchSp(HttpSession session, @RequestBody JSONObject jsonObject) {

    SdContractDispatch sdContractDispatch = jsonObject.toJavaObject(SdContractDispatch.class);
    sdContractDispatch.setFhDate(new Date());
    sdContractDispatch.setFhr(OaUtil.getUId(session));
    return this.contractService.createDispatchSp(sdContractDispatch);
  }


  /**
   * 派工跳转公共方法
   * @param model
   * @param br
   * @return
   */
  private String dispatchLocation(Model model, BaseResult br) {
    if (br.getStatus()) {
      model.addAttribute("dispatch", this.contractService.queryDispatchDetails(br.getPid()));
      return  "task/dispatchShow";
    }
    else {
      model.addAttribute("msg", br.getMsg());
      return "task/dispatch";
    }
  }

  /**
   * @Author ZhangLong
   * @Description 查询派工明细（派工完成的，如果为批量单则根据批量单号查询）
   * @Date 2024/4/9 15:49
   * @Param [model, contractId]
   * @return java.lang.String
   **/
  @RequestMapping(value = "/queryDispatchDetails")
  public String queryDispatchDetails(Model model, Integer contractId) {
    SdContractDispatchCustom sdContractDispatchCustom = this.contractService.queryDispatchDetails(contractId);

    model.addAttribute("dispatch", sdContractDispatchCustom);
    model.addAttribute("spList", this.contractService.getDispatchSpList(sdContractDispatchCustom.getId()));
    // 若为批量单，查询所有合同号
    if (sdContractDispatchCustom.getBatchCount() > 1) {
//      this.contractService.queryContractNoByBatchId(sdContractDispatchCustom.getBatchCount());
      model.addAttribute("contractNos", StringUtils.join(this.contractService.queryContractNoByBatchId(sdContractDispatchCustom.getBatchId()), "/"));
    }
    return "task/dispatchShow";
  }
  //TODO:DDDD

  /**
   * 统计提车信息
   *
   * @return
   */
  @RequestMapping(value = "/ticheInfo", method = RequestMethod.GET)
  public String getTiCheInfo() {
    this.contractService.getTiCheInfo(null);
    return "";
  }

  /**
   * 初始化单车页面
   *
   * @return
   */
  @RequestMapping(value = "/initDcMaintain", method = RequestMethod.GET)
  public String initDcMaintain(Model model, HttpSession session) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 选项明细
    model.addAttribute("options", this.getContractService().getModelOptions(PropUtil.getInt("contract.model.dc")));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));

    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));

    // 获取模块id
    model.addAttribute("modelId", modelId);

    model.addAttribute("currentDate", DateUtil.formatDate());

    return "contract/m_dcMaintain";
  }

  /**
   *
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getZhuangpei", method = RequestMethod.POST)
  public List<SdTask> getZhuangpei(@RequestBody JSONObject jsonObject) {
    JSONArray array =  jsonObject.getJSONArray("contIds");
    List list = array;
    LogUtil.debug("contIds>>>"+jsonObject.getString("contIds"));

    SdTaskCustom sdTaskCustom = new SdTaskCustom();
    sdTaskCustom.setContractIds(jsonObject.getJSONArray("contIds"));
    return this.getContractService().getZhuangpei(sdTaskCustom);
  }

  /**
   * 查询公告待审
   * @param model
   * @param sdGgxxCustom
   * @return
   */
  @RequestMapping(value = "/queryGGSpList")
  public String queryGGSpList(Model model, SdGgxxCustom sdGgxxCustom, HttpServletRequest request) {
    LogUtil.debug("审核状态："+sdGgxxCustom.getStatus());

    if (request.getAttribute("status") != null) {
      sdGgxxCustom.setStatus((Integer) request.getAttribute("status"));
    }

    model.addAttribute("spList", this.getContractService().queryGGSpList(sdGgxxCustom));
    model.addAttribute("message", request.getAttribute("message"));

    return "contract/ggsp";
  }

  /**
   * 查询公告待审数量
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryGGSpListJson")
  public int queryGGSpListJson() {
    SdGgxxCustom sdGgxxCustom = new SdGgxxCustom();
    sdGgxxCustom.setStatus(CodeUtil.ZERO);

    return this.getContractService().queryGGSpList(sdGgxxCustom).size();
  }

  /**
   * 查询公告审核记录明细
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryGGSpDetail", method = RequestMethod.POST)
  public List<SdGgxxCustom> queryGGSpDetail(@RequestBody JSONObject json) {
    return this.getContractService().queryGGSpDetail(JSONObject.parseObject(String.valueOf(json), SdGgxxCustom.class));
  }

  /**
   * 公告审批
   * @param session
   * @param sdGgxxCustom
   * @return
   */
  @RequestMapping(value = "updateGGSp", method = RequestMethod.POST)
  public ModelAndView updateGGSp(HttpSession session, SdGgxxCustom sdGgxxCustom) {
    sdGgxxCustom.setSpUid(OaUtil.getUId(session));
    sdGgxxCustom.setSpDate(new Date());
    BaseResult baseResult = this.getContractService().updateGGSp(sdGgxxCustom);

    ModelAndView modelAndView = new ModelAndView("forward:queryGGSpList");
    sdGgxxCustom.setStatus(CodeUtil.ZERO);
    modelAndView.addObject("status", CodeUtil.ZERO);
    modelAndView.addObject("message", baseResult.getMsg());
    return modelAndView;
  }

  /**
   * 初始化骨架车页面
   *
   * @return
   */
  @RequestMapping(value = "/initGjMaintain", method = RequestMethod.GET)
  public String initGjMaintain(Model model, HttpSession session) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 选项明细
    model.addAttribute("options", this.getContractService().getModelOptions(PropUtil.getInt("contract.model.gj")));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));

    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));

    // 获取模块id
    model.addAttribute("modelId", modelId);

    model.addAttribute("currentDate", DateUtil.formatDate());

    return "contract/m_gjMaintain";
  }

  /**
   * 初始化侧翻车页面
   *
   * @return
   */
  @RequestMapping(value = "/initCfMaintain", method = RequestMethod.GET)
  public String initCfMaintain(Model model, HttpSession session) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 选项明细
    model.addAttribute("options", this.getContractService().getModelOptions(PropUtil.getInt("contract.model.cf")));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));

    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));

    // 获取模块id
    model.addAttribute("modelId", modelId);

    model.addAttribute("currentDate", DateUtil.formatDate());

    return "contract/m_cfMaintain";
  }

  /**
   * 初始化低平板车页面
   *
   * @return
   */
  @RequestMapping(value = "/initDpbMaintain", method = RequestMethod.GET)
  public String initDpbMaintain(Model model, HttpSession session) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 选项明细
    model.addAttribute("options", this.getContractService().getModelOptions(PropUtil.getInt("contract.model.dpb")));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));

    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));

    // 获取模块id
    model.addAttribute("modelId", modelId);

    model.addAttribute("currentDate", DateUtil.formatDate());

    return "contract/m_dpbMaintain";
  }

  /**
   * 合同审批通过且未下派工前，车间合同审批退回
   * @param session
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/cjhtBack", method = RequestMethod.POST)
  public BaseResult cjhtBack(HttpSession session, @RequestBody JSONObject jsonObject) {
    SdSpDetailCustom spDetailCustom = new SdSpDetailCustom();
    spDetailCustom.setRemark(jsonObject.getString("remark"));
    spDetailCustom.setOrd(jsonObject.getInteger("ord"));
    spDetailCustom.setSpUser(OaUtil.getUser(session).getName());
    spDetailCustom.setName(PropUtil.getString("cj.ht.back.name"));
    spDetailCustom.setListId(PropUtil.getInt("cj.ht.back.ord"));
    spDetailCustom.setDate(new Date());

    return this.getContractService().updateCjhtBack(spDetailCustom);
  }

  /**
   * 初始化维修（以旧换新）页面
   *
   * @param pack 套餐类型
   * @return
   */
  @RequestMapping(value = "/initWxMaintain", method = RequestMethod.GET)
  public String initWxMaintain(Model model, HttpSession session, Integer pack) {

    int uid = OaUtil.getUId(session);

    // 领用的客户信息
    model.addAttribute("customers", this.getContractService().getCustomers(uid));
    // 选项明细
    model.addAttribute("options", this.getContractService().getModelOptions(PropUtil.getInt("contract.model.wx")));
    // 业务员所在区域
    model.addAttribute("ywqy", this.getContractService().getYwqy(uid));
    // 用户信息
    model.addAttribute("user", OaUtil.getUser(session));

    // 判断登录人员是否有权限查看优惠价
    model.addAttribute("hasYhjRole", OaUtil.containsRole("HT.YHJG", OaUtil.getUId(session)));

    // 获取模块id
    model.addAttribute("modelId", modelId);

    model.addAttribute("currentDate", DateUtil.formatDate());

    /*if (pack != null) {
      model.addAttribute("stModel", this.contractService.queryStModel(pack));
    }*/

    return "contract/m_wxMaintain";
  }

  @ResponseBody
  @RequestMapping(value = "/queryStModel", method = RequestMethod.POST)
  public List<SdStModelCustom> queryStModel(@RequestBody JSONObject object) {
    int pid = (object.getString("pid") == null) ? 0 : object.getInteger("pid");
//    String aa = JSON.toJSONString(this.contractService.queryStModel(pid));
//    System.out.println("转化后："+aa);
    return this.contractService.queryStModel(pid);
  }

  @RequestMapping(value = "/initCmz", method = RequestMethod.GET, produces = {"text/html;charset=utf-8"})
  public String initCmz() {
    return "contract/create_cmz";
  }

  /**
   * 查询已结算完成的合同用于开出门证
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryForCMZ", method = RequestMethod.POST)
  public String queryForCMZ() {
    return this.contractService.queryForCMZ();
  }


  /**
   * 新增出门证
   * @param session
   * @param jsonObject
   */
  @ResponseBody
  @RequestMapping(value = "/createPass", method = RequestMethod.POST)
  public String createPass(HttpSession session, @RequestBody JSONObject jsonObject) {
    SdPass sdPass = JSONObject.toJavaObject(jsonObject, SdPass.class);
    sdPass.setCreateUser(OaUtil.getUname(session));
    sdPass.setDept(OaUtil.getDeptName(session));
    sdPass.setCreateDate(new Date());
    String rs = contractService.createQueryPass(sdPass);
    return rs;
  }

  /**
   * 修改客服出门证
   * @param session
   * @param jsonObject
   * @return
   */
  @RequestMapping(value = "/updatePass", method = RequestMethod.POST)
  @ResponseBody
  public String updatePass(HttpSession session, @RequestBody JSONObject jsonObject) {
    SdPass sdPass = JSONObject.toJavaObject(jsonObject, SdPass.class);
    sdPass.setCreateUser(OaUtil.getUname(session));
    sdPass.setDept(OaUtil.getDeptName(session));
    return contractService.updatePass(sdPass);
  }

  /**
   * 修改
   * @param session
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/updateJsStatus", method = RequestMethod.POST)
  public String updateJsStatus(HttpSession session, @RequestBody JSONObject jsonObject) {
    SdContract sdContract = new SdContract();

    sdContract.setSysbz(OaUtil.getUname(session));
    sdContract.setId(jsonObject.getInteger("con"));
    return this.contractService.updateJsStatus(sdContract);
  }

  /**
   * 根据合同号查询是否还有库存
   * @param jsonObject 合同号
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/selectForShowUpdate", method = RequestMethod.POST)
  public String selectForShowUpdate(@RequestBody JSONObject jsonObject) {
    return this.contractService.selectForShowUpdate(jsonObject.getString("contNos"));
  }

  /**
   * 初始化销售日战报
   * @return
   */
  @RequestMapping(value = "/initContDays", method = RequestMethod.GET)
  public String initContDays() {
    return "contract/m_contdays";
  }

  /**
   * <pre>
   * 2019年4月19日 zhangl
   * 	查询日报表
   * </pre>
   *
   * @param request
   * @param response
   */
  @RequestMapping(value = "/queryContDays", method = RequestMethod.GET)
  @ResponseBody
  public void queryContDays(HttpSession session, HttpServletRequest request, HttpServletResponse response) {

    SdRoles role = OaUtil.getRole(session);

    Map<String, Object> data = new HashMap<>();
    if (null != role.getXsrb()) {
      data = this.contractService.queryContDays(DateUtil.formatDateUnPattern());
    }
    BufferedImage bufferedImage = GenerateDynamicHealthImage.generateImage(data);


    // 调用工具类生成的验证码和验证码图片
//    Map<String, Object> codeMap = CodeUtil.generateCodeAndPic();

    // 将四位数字的验证码保存到Session中
//    HttpSession session = request.getSession();
//    session.setAttribute("code", codeMap.get("code").toString());

    // 禁止图片缓存
    response.setHeader("Pragma", "no-cache");
    response.setHeader("Cache-Control", "no-cache");
    response.setDateHeader("Expires", -1);
    response.setContentType("image/jpeg");

    // 将图片输出到Servlet输出流中
    ServletOutputStream outputStream;

    try {
      outputStream = response.getOutputStream();
//      ImageIO.write((RenderedImage) codeMap.get("codePic"), "png", outputStream);
      ImageIO.write(bufferedImage, "bmp", outputStream);
      outputStream.close();
    }
    catch (IOException e) {
      e.printStackTrace();
    }
  }

  /**
   * 初始化投降页面
   * @param model
   * @param session
   * @param ser 合同明细id编码
   * @return
   */
  @RequestMapping(value = "/initSurrender", method = RequestMethod.POST)
  public String initSurrender(Model model, HttpSession session, String ser, String kl, String images) {
    LogUtil.debug("合同明细id："+ser);
    SdContractListCustom contractDetail = this.getContractService().getContractDetail(Integer.valueOf(OaBs.bsSaltDecode(ser)));
    // 查询个人订单
    if (null != contractDetail && contractDetail.getSalesUid() == OaUtil.getUId(session)) {
      contractDetail.setKl(OaUtil.replaceBlank(OaBs.bsSaltDecode(kl)));
      model.addAttribute("contract", contractDetail);

      // 查询审批流程
      model.addAttribute("spList", this.commonService.querySpList(PropUtil.getInt("img.model.surrender")));
    }




    System.out.println("数据："+ JSON.toJSONString(contractDetail));
    return "contract/m_surrender";
  }

  /**
   * 新增合同投降
   * @param model
   * @param session
   * @param surrenderCustom
   * @param appProcessCustom
   * @return
   */
  @RequestMapping(value = "/createSurrender", method = RequestMethod.POST)
  public String createSurrender(Model model, HttpSession session, SdSurrenderCustom surrenderCustom, SdAppProcessCustom appProcessCustom) {

    LogUtil.debug("投降："+JSON.toJSONString(surrenderCustom));
    LogUtil.debug("审批："+JSON.toJSONString(appProcessCustom));

    surrenderCustom.setProposerDate(new Date());
    surrenderCustom.setProposer(OaUtil.getUId(session));
    BaseResult br = this.contractService.createSurrender(surrenderCustom, appProcessCustom);
    if (br.getStatus()) {

      Map<String, Object> map = br.getData();
      SdSurrenderCustom surrender = (SdSurrenderCustom) map.get("surrenderCustom");
      // 关联已上传的图片
      if (StringUtils.isNotEmpty(surrenderCustom.getImages())) {
        this.commonService.updateImages(surrenderCustom.getImages(), surrender.getModel(), surrender.getId(), OaUtil.getUId(session));
      }
    }
    else {
      System.out.println("提示信息j:"+br.getMsg());
    }
//    this.commonService.querySpList(PropUtil.getInt("img.model.surrender"))

    model.addAttribute("conListId", surrenderCustom.getConListId());
    model.addAttribute("createFlag", "tx");


    return "forward:querySurrenderList/querySurrenderDetail";
  }

  /**
   *
   * @param model
   * @param session
   * @param status 投降状态 0：审批中 1：已通过 2：不通过
   * @return
   */
  @RequestMapping (value = "/querySurrenderList/{status}", method = RequestMethod.GET)
  public String querySurrenderList(Model model, HttpSession session, @PathVariable int status) {

    SdContractCustom contractCustom = new SdContractCustom();
    // 投降状态
    contractCustom.setStatus(status);
    // 当前人员权限
    contractCustom.setRoles(OaUtil.getRole(session));
    // 当前登录者
    contractCustom.setCreateUid(OaUtil.getUId(session));

    model.addAttribute("kucunList", this.contractService.querySurrenderList(contractCustom));
    return "contract/m_surrlist";
  }

  @RequestMapping (value = "/querySurrenderList/querySurrenderDetail", method = RequestMethod.POST)
  public String querySurrenderDetail(Model model, HttpSession session, int conListId) {

    LogUtil.debug("合同明细id:"+conListId);

    String modelId = PropUtil.getString("img.model.surrender");
    SdContractListCustom contract = this.getContractService().getContractSurrenderById(conListId, OaUtil.getUId(session));
    model.addAttribute("contract", contract);
    model.addAttribute("modelId", modelId);
    SdAppProcessCustom appProcessCustom = new SdAppProcessCustom();
    appProcessCustom.setSpId(Integer.valueOf(modelId));
    appProcessCustom.setFunId(contract.getSid());
    // 审批流程记录表
    model.addAttribute("appProList", this.commonService.queryAppProcessList(appProcessCustom));

    return "contract/m_surrdetail";
  }

  /**
   * 投降流程审批
   * @param model
   * @param session
   * @param appProcessCustom
   * @return
   */
  @RequestMapping(value = "/querySurrenderList/createSurrenderSp", method = RequestMethod.POST)
  public String createSurrenderSp(Model model, HttpSession session, SdAppProcessCustom appProcessCustom) {

    appProcessCustom.setSpUid(OaUtil.getUId(session));
    appProcessCustom.setSpDate(new Date());
    BaseResult br = this.contractService.createSurrenderSp(appProcessCustom);
    model.addAttribute("message", br.getMsg());

    return "redirect:/contract/querySurrenderList/0";
  }

  /**
   * 复制合同功能
   * @param model
   * @param session
   * @param contractListCustom
   * @param attributes
   * @return
   */
  @RequestMapping(value = "/createCopyHt", method = RequestMethod.POST)
  public String createCopyHt(Model model,
                               HttpSession session,
                               SdContractListCustom contractListCustom,
                               RedirectAttributes attributes) {

    LogUtil.debug("合同Id："+JSON.toJSONString(contractListCustom));
    contractListCustom.setCreateDate(new Date());
    contractListCustom.setCreateUid(OaUtil.getUId(session));
    BaseResult copyResult = this.contractService.createCopyHt(contractListCustom);
    Map<String, Object> map = copyResult.getData();
    model.addAttribute("data", map);
    session.setAttribute("conListId", map.get("conListId"));
    attributes.addFlashAttribute("conListId", map.get("conListId"));
    return "redirect:getContractDetail";
  }

  /**
   * 创建提车预约
   * @param session
   * @param tcyyCustom
   * @return
   */
  @RequestMapping(value = "/createTcyy", method = RequestMethod.POST)
  public String createTcyy(HttpSession session, SdTcyyCustom tcyyCustom) {
    LogUtil.debug("预约C："+JSON.toJSONString(tcyyCustom));
    tcyyCustom.setCreateDate(new Date());
    tcyyCustom.setCreateUid(OaUtil.getUId(session));
    BaseResult br = this.contractService.createTcyy(tcyyCustom);
    return "redirect:getKucun";
  }

  /**
   * 初始化查看合同配置
   * @return
   */
  @RequestMapping(value = "/initQueryCon", method = RequestMethod.GET)
  public String initQueryCon() {
    return  "contract/contractShow";
  }

  /**
   * 根据合同备注信息查询合同列表
   * @param contractListCustom
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryContract", method = RequestMethod.POST)
  public List<Map<String, Object>> queryContract(@RequestBody SdContractListCustom contractListCustom) {
    return this.contractService.getContractByParams(contractListCustom);
  }

  /**
   * 查询
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getTcyyPlan", method = RequestMethod.POST)
  public List<String> getTcyyPlan() {
    return this.contractService.getTcyyPlan();
  }

  /**
   * 新增外贸车架号
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/createWmVin", method = RequestMethod.POST)
  public BaseResult createWmVin(HttpSession session, @RequestBody SdGgxxCustom ggxxCustom) {
    ggxxCustom.setCreateUid(OaUtil.getUId(session));
    ggxxCustom.setCreateDate(new Date());
    ggxxCustom.setVersion(CodeUtil.ONE);
    ggxxCustom.setStatus(CodeUtil.ONE);
    return this.contractService.createWmVin(ggxxCustom);
  }

  /**
   * 临时应用
   */
  @RequestMapping(value = "/queryBg")
  public void queryBg() {
    this.contractService.CalcSpTime();
  }

  /**
   * 查询出车日期
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/deliveryDate")
  public List<SdContractListCustom> calcDeliveryDate() {
//    return this.contractService.calcDeliveryDate();
    return this.contractService.calcDeliveryDates();
  }

  /**
   * 初始化开票申请页面
   * @param model
   * @param session
   * @param conLid
   * @return
   */
  @RequestMapping(value = "/initInvoice", method = RequestMethod.POST)
  public String queryForInvoice(Model model, HttpSession session, int conLid) {
    SdRoles role = OaUtil.getRole(session);
    if (role.getYsC() == null) {
      model.addAttribute("msg", "权限不足");
    }
    else {
      model.addAttribute("modelId", invoiceModelId);
      model.addAttribute("invoice", this.contractService.queryForInvoice(conLid));
    }

    return "contract/m_invoiceMaintain";
  }

  /**
   * 新增开票申请
   * @param model
   * @param session
   * @param invoiceApply
   * @return
   */
  @RequestMapping(value = "/createInvoice", method = RequestMethod.POST)
  public String createInvoice(Model model, HttpSession session, InvoiceApplyCustom invoiceApply, String images) {

    invoiceApply.setCreateUid(OaUtil.getUId(session));
    BaseResult br = this.contractService.createInvoiceApply(invoiceApply);

    // 关联已上传的图片
    if (StringUtils.isNotEmpty(images)) {
      this.commonService.updateImages(images, invoiceModelId, br.getPid(), OaUtil.getUId(session));
    }

    // 存储id
    session.setAttribute("invoiceId", br.getPid());

    return "redirect:queryInvoice";
  }

  @RequestMapping(value = "/queryInvoice")
  public String queryInvoice(Model model, HttpSession session, Integer invId) {

    Object invoiceId = session.getAttribute("invoiceId");

    if (invoiceId != null) {
      invId = Integer.valueOf(invoiceId.toString());
    }
    Map<String, Object> stringObjectMap = this.contractService.queryInvoice(invId);
    LogUtil.debug("dataModel:"+JSONObject.toJSONString(stringObjectMap));
    model.addAttribute("dataModel", stringObjectMap);
    session.removeAttribute("invoiceId");
    model.addAttribute("modelId", invoiceModelId);
    return "contract/m_invoiceShow";
  }

  /**
   * 查询开票申请列表
   * @param model
   * @param session
   * @param status
   * @return
   */
  @RequestMapping(value = "/queryInvoiceList/{status}")
  public String queryInvoiceList(Model model, HttpSession session, @PathVariable int status) {
    String roles = OaUtil.getRole(session).getInvoiceR();
    if (StringUtils.isEmpty(roles)) {
      model.addAttribute("msg", "暂无查看权限！");
    }
    else {
      InvoiceApplyCustom invoiceApply = new InvoiceApplyCustom();
      invoiceApply.setStatus(status);
      invoiceApply.setRoles(roles);
      model.addAttribute("invoiceList", this.contractService.queryInvoiceList(invoiceApply));
      model.addAttribute("status", status);
    }
    return "contract/m_invoiceList";
  }

  /**
   * 新增审批
   * @param model
   * @param session
   * @param invoiceApplySpCustom
   * @return
   */
  @RequestMapping(value = "/invoiceCheck", method = RequestMethod.POST)
  public String createInvoiceCheck(Model model, HttpSession session, InvoiceApplySpCustom invoiceApplySpCustom) throws Exception {

    SdRoles role = OaUtil.getRole(session);
    if (StringUtils.isEmpty(role.getInvoiceS())) {
      model.addAttribute("msg", "Not authorized！");
    }
    else {

      invoiceApplySpCustom.setCheckUid(OaUtil.getUId(session));
      this.contractService.createInvoiceCheck(invoiceApplySpCustom);
    }
    return "redirect:queryInvoiceList/0";
  }

  /**
   * 初始化开票申请修改页面
   * @param model
   * @param session
   * @param invoiceApply
   * @return
   */
  @RequestMapping(value = "/queryForChange", method = RequestMethod.POST)
  public String queryForChange(Model model, HttpSession session, InvoiceApplyCustom invoiceApply) {
    invoiceApply.setCreateUid(OaUtil.getUId(session));
    model.addAttribute("invoice", this.contractService.queryForChange(invoiceApply));
    model.addAttribute("modelId", invoiceModelId);
    return "contract/m_invoiceMaintain";
  }

  /**
   * 变更开票申请
   * @param session
   * @param invoiceApply
   * @param images
   * @return
   */
  @RequestMapping(value = "/updateInvoice", method = RequestMethod.POST)
  public String updateInvoice(HttpSession session, InvoiceApplyCustom invoiceApply, String images) {

    invoiceApply.setUpdateUid(OaUtil.getUId(session));
    BaseResult br = null;
    try {
      br = this.contractService.updateInvoiceApply(invoiceApply);
    } catch (Exception e) {
      e.printStackTrace();
    }

    // 关联已上传的图片
    if (StringUtils.isNotEmpty(images)) {
      this.commonService.updateImages(images, invoiceModelId, br.getPid(), OaUtil.getUId(session));
    }
    // 存储id
    session.setAttribute("invoiceId", br.getPid());
    return "redirect:queryInvoice";
  }

  /**
   * 查询开票待审数量
   * @param session
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryInvoiceSpCount", method = RequestMethod.POST)
  public int queryInvoiceSpCount(HttpSession session) {
    return this.contractService.queryInvoiceDsCount(OaUtil.getUId(session)+"");
  }

  /**
   * 作废开票信息
   * @param session
   * @param jsonObject
   * @return
   */
  @RequestMapping(value = "/kpzf", method = RequestMethod.POST)
  @ResponseBody
  public BaseResult updateInvoiceZf(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject jsonObject) {

    BaseResult br = new BaseResult();
    if (OaUtil.hasRole(OaUtil.getRole(session).getInvoiceZf())) {
      InvoiceApplyCustom invoiceApply = com.alibaba.fastjson2.JSONObject.parseObject(jsonObject.toJSONString(), InvoiceApplyCustom.class);
      invoiceApply.setZfDate(new Date());
      invoiceApply.setZfUid(OaUtil.getUId(session));
      br = this.contractService.updateInvoiceZf(invoiceApply);
    }
    else {
      br.setMsg("权限不足!",false);
    }
    return br;
  }
}