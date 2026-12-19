package com.zhl.oa.controller;

// ~ Comments
// ==================================================

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.KuCustom;
import com.zhl.oa.model.KuoutCustom;
import com.zhl.oa.model.Kuoutlist2Custom;
import com.zhl.oa.model.ProductCustom;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.DepotService;
import com.zhl.oa.utils.BaseResult;
import com.zhl.oa.utils.DateUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.io.UnsupportedEncodingException;
import java.util.*;

/**
 * 仓储相关.
 *
 * <pre>
 * 历史纪录：
 * 2021年12月16日 张龙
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
@Controller
@RequestMapping("/depot")
public class DepotController {

  @Autowired
  private DepotService depotService;
  @Autowired
  private CommonService commonService;

  /**
   * 初始化出库页面
   * @return
   */
  @RequestMapping(value = "/initkuout", method = RequestMethod.GET)
  public String initkuout(Model model) {

    model.addAttribute("ym", DateUtil.formatShortYearMonth(new Date()));
    model.addAttribute("outTypes", this.depotService.queryOutType());
    return "depot/initkuout";
  }

  /**
   * 根据条件查询物料信息
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryProduct", method = RequestMethod.POST)
  public Map queryProduct(@RequestBody JSONObject jsonObject) {
    ProductCustom productCustom = JSON.parseObject(jsonObject.toJSONString(), ProductCustom.class);
    return this.depotService.queryPtByParams(productCustom);
  }

  /**
   * 查询物料总库存
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryKuSumById", method = RequestMethod.POST)
  public List<ProductCustom> queryKuSumById(@RequestBody JSONObject jsonObject) {
    return this.depotService.queryKuSumById(jsonObject.getInteger("ord"));
  }


  @RequestMapping(value = "/createKuout", method = RequestMethod.POST)
  public String createKuout(Model model, HttpSession session, KuoutCustom kuoutCustom) {

    LogUtil.debug(kuoutCustom.getPids());
    LogUtil.debug(kuoutCustom.getPunits());
    LogUtil.debug(kuoutCustom.getSqcounts());

    for (Object o:kuoutCustom.getPids()
         ) {
      LogUtil.debug("物料Id："+o.toString());
    }

    kuoutCustom.setCateid(OaUtil.getUId(session)); // 申请人
    kuoutCustom.setDate7(new Date()); // 申请日期
    kuoutCustom.setZdy1(OaUtil.getUser(session).getName()); // 领料人
    BaseResult baseResult = this.depotService.createKuout(kuoutCustom);

    return "forward:queryKuoutList";
  }


  /**
   * 查询出库主表
   * @param model
   * @param session
   * @param kuoutCustom
   * @return
   */
  @RequestMapping(value = "/queryKuoutList", method = RequestMethod.POST)
  public String queryKuoutList(Model model, HttpSession session, KuoutCustom kuoutCustom) {
    kuoutCustom.setRoleStr(OaUtil.getRole(session).getCkR());
    List<KuoutCustom> kuoutCustoms = this.depotService.queryKuoutList(kuoutCustom);
    LogUtil.debug("查询待审："+kuoutCustoms.size());
    LogUtil.debug(kuoutCustom.getComplete1());
    LogUtil.debug(kuoutCustom.getStatus());
    model.addAttribute("kuoutList", kuoutCustoms);
    model.addAttribute("kuoutCustom", kuoutCustom);
    return "depot/m_kuoutList";
  }

  /**
   * 查询出库明细
   * @param model
   * @param session
   * @param kuoutCustom
   * @return
   */
  @RequestMapping(value = "/queryKuoutDetail", method = RequestMethod.POST)
  public String queryKuoutDetail(Model model, HttpSession session, KuoutCustom kuoutCustom) {
    kuoutCustom.setRoleStr(OaUtil.getRole(session).getCkR());
    Map<String, Object> map = this.depotService.queryKuoutSqDetail(kuoutCustom);

//    model.addAttribute("hasSpRole", this.hasRole(OaUtil.getRole(session).getCkS(), map.get("kuout")));
    model.addAttribute("hasSpRole", OaUtil.hasRole(OaUtil.getRole(session).getCkS(), ((map.get("kuout") != null) ? ((KuoutCustom)map.get("kuout")).getCateid() : null)));
    model.addAttribute("mapData",  map);

    return "depot/m_kuoutSqList";
  }

  /**
   * 查询出库审批初始数据
   * @param model
   * @param session
   * @param kuoutCustom
   * @return
   */
  @RequestMapping(value = "/querykuoutSpDetail", method = RequestMethod.POST)
  public String querykuoutSpDetail(Model model, HttpSession session, KuoutCustom kuoutCustom) {
    kuoutCustom.setRoleStr(OaUtil.getRole(session).getCkS());
    model.addAttribute("mapData",  this.depotService.queryKuoutForSp(kuoutCustom));
    model.addAttribute("dateSp",  DateUtil.formatDate());

    return "depot/m_kuoutSpDetail";
  }

  /**
   * 根据物料编号查询库存信息
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryKuInfoForSp", method = RequestMethod.POST)
  public String queryKuInfoForSp(@RequestBody JSONObject jsonObject) {
    List<KuCustom> listKu = this.depotService.queryKuInfo(jsonObject.getInteger("ord"));
    return JSON.toJSONString(listKu);
  }

  public static void main(String[] args) {
    String a = "1&2;";
    String[] x = a.split(";");
    System.out.println(x.length);
  }
  /**
   * 审批出库
   * @param model
   * @param session
   * @param kuoutCustom
   * @return
   */
  @RequestMapping(value = "/createSpKuout", method = RequestMethod.POST)
  public String createSpKuout(Model model, HttpSession session, KuoutCustom kuoutCustom) {

    LogUtil.debug(JSON.toJSON(kuoutCustom));
//    String a = "2022-05-06";
    String time = DateUtil.formatTime();
    String datetime = String.format("%s %s", kuoutCustom.getDateSp(), time);
//    System.out.println(datetime);
//    System.out.println(DateUtil.parseDateTime(datetime));

    kuoutCustom.setCateout(OaUtil.getUId(session));
    kuoutCustom.setDate5(DateUtil.parseDateTime(datetime));
    kuoutCustom.setDate7(new Date());
    kuoutCustom.setRoleStr(OaUtil.getRole(session).getCkR());
    LogUtil.debug("审批结果："+kuoutCustom.getComplete1());
    BaseResult br = this.depotService.createSpKuout(kuoutCustom);
    model.addAttribute("message", br.getMsg());

    return "forward:queryKuoutList";
  }

  @RequestMapping(value = "/initQueryKuout")
  public String initQueryKuout(Model model) {
    model.addAttribute("menus", this.commonService.queryMenus());
    return "depot/queryKuout";
  }

  /**
   * 查询出库明细（分页）
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryKuoutInfoDetail", method = RequestMethod.POST)
  public String queryKuoutInfoDetail(@RequestBody JSONObject jsonObject) {
    LogUtil.debug("接收参数："+jsonObject.toJSONString());

    try {
      return Base64.getEncoder().encodeToString(JSON.toJSONString(this.depotService.queryKuoutDetail(this.generateKuoutlist2Custom(jsonObject))).getBytes("UTF-8"));
    } catch (UnsupportedEncodingException e) {
      e.printStackTrace();
    }
    return null;
  }

  /**
   * 生成Kuoutlist2Custom对象
   * @param jsonObject
   * @return
   */
  private Kuoutlist2Custom generateKuoutlist2Custom(JSONObject jsonObject) {
    Kuoutlist2Custom kuoutlist2Custom = JSON.parseObject(jsonObject.toJSONString(), Kuoutlist2Custom.class);
    if (StringUtils.isNotEmpty(kuoutlist2Custom.getSortStr())) {
      kuoutlist2Custom.setSortList(OaUtil.parseStringToList(kuoutlist2Custom.getSortStr()));
    }
    LogUtil.debug("参数："+ kuoutlist2Custom.toString());
    return kuoutlist2Custom;
  }

  /**
   * 导出出库明细
   * @param jsonObject
   * @param token
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/kuoutDownload", method = RequestMethod.POST)
  public Map<String, Object> kuoutDownload(@RequestBody JSONObject jsonObject, @RequestHeader String token) {
//    String queryParams = request.
    LogUtil.debug(token);
    LogUtil.debug(jsonObject);
    Map<String, Object> map = new HashMap<>();
    map.put("dataList", this.depotService.queryKuoutDetailDownload(this.generateKuoutlist2Custom(jsonObject)));
    map.put("fileName", "出库明细("+DateUtil.formatDateUnPattern()+")");
    return map;
  }
}
