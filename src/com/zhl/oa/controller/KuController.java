package com.zhl.oa.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.KuCustom;
import com.zhl.oa.model.SdRoles;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.KuService;
import com.zhl.oa.utils.CodeUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping(value = "/ku")
public class KuController {

  @Autowired
  private KuService kuService;
  @Autowired
  private CommonService commonService;

  /**
   * 初始化呆滞库存页面
   *
   * @return
   */
  @RequestMapping(value = "/initDullKu", method = RequestMethod.GET)
  public String initDullKu(Model model, HttpSession session) {
    SdRoles role = OaUtil.getRole(session);
    LogUtil.debug("权限啊:" + JSON.toJSONString(OaUtil.getRole(session)));
    model.addAttribute("menus", this.commonService.queryMenus());
    model.addAttribute("dzwlcb", role.getDzwlcb());
    if (role.getDzwlkl() == null) {
      return "abc";
    }
    return "ku/dullKuList";
  }

  /**
   * 查询呆滞物料
   *
   * @return
   */
  @RequestMapping(value = "/queryDullKu", method = RequestMethod.POST)
  @ResponseBody
  public String queryDullKu(HttpSession session, @RequestBody JSONObject jsonObject) {
    LogUtil.debug("传入参数：" + jsonObject.toJSONString());
    KuCustom ku = JSON.parseObject(jsonObject.toJSONString(), KuCustom.class);
    if (!jsonObject.getString("sortStr").equals("")) {
      ku.setListParam(OaUtil.parseStringToList(jsonObject.getString("sortStr")));
    }
    LogUtil.debug("Kucustom："+JSON.toJSONString(ku));
    return kuService.queryDullKu(ku);
  }

  /**
   * 初始化库存成本
   * @param session
   * @return
   */
  @RequestMapping(value = "/initKuCost", method = RequestMethod.GET)
  public String initKuCost(HttpSession session) {
    LogUtil.debug(OaUtil.getUser(session).getSorce().equals(0) || OaUtil.getRole(session).getKccb().equals(CodeUtil.ONE+""));
    LogUtil.debug("sorce:"+OaUtil.getUser(session).getSorce().equals(0) );
    LogUtil.debug("role:"+OaUtil.getRole(session).getKccb().equals(CodeUtil.ONE+""));
    LogUtil.debug("role 明细:"+ JSON.toJSONString(OaUtil.getRole(session)));
    return (OaUtil.getUser(session).getSorce().equals(0) || OaUtil.getRole(session).getKccb().equals(CodeUtil.ONE+"")) ? "ku/kuCost" : "";
  }

  /**
   * 查询库存成本
   * @param session
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryKuCost", method = RequestMethod.POST)
  public String queryKuCost(HttpSession session) {
    return (OaUtil.getUser(session).getSorce().equals(0) || OaUtil.getRole(session).getKccb().equals(CodeUtil.ONE+"")) ? this.kuService.queryKuCb() : "无权限";
  }
}