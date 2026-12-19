package com.zhl.oa.controller;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.Kuoutlist2Custom;
import com.zhl.oa.model.SdContractCustom;
import com.zhl.oa.service.SalesBiService;
import com.zhl.oa.utils.DateUtil;
import com.zhl.oa.utils.LogUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

/**
 * 销售BI.
 *
 * <pre>
 * 历史纪录：
 * 2022年10月15日 张龙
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
@RequestMapping(value = "/salesBi")
@Controller
public class SalesBiController {
  @Autowired
  private SalesBiService salesBiService;

  /**
   * 初始化销售看板
   * @param model
   * @return
   */
  @RequestMapping(value = "/monthly", method = {RequestMethod.GET})
  public String geMonthly(Model model) {

    model.addAttribute("yearMonth", DateUtil.formatYearMonth());
    model.addAttribute("yearMonthV", DateUtil.formatYearMonth());
    return "bi/monthly";
  }

  /**
   * 查询销售看板数据
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryMonthly", method = RequestMethod.POST)
  public String queryMonthly(@RequestBody JSONObject jsonObject) {
    LogUtil.debug("查询年月："+ jsonObject.getString("yearMonth"));
    SdContractCustom contractCustom = new SdContractCustom();
    contractCustom.setYearMonth(jsonObject.getString("yearMonth"));
    return this.salesBiService.queryMonthly(contractCustom);
  }

  /**
   * 初始化提车数据看板
   * @date 24-11-28
   * @param model
   * @return
   */
  @RequestMapping(value = "/tcMonthly", method = {RequestMethod.GET})
  public String geTcMonthly(Model model) {
    model.addAttribute("yearMonth", DateUtil.formatDateZ());
    model.addAttribute("yearMonthV", DateUtil.formatDate());
    return "bi/tcMonthly";
  }

  /**
   * 查询提车看板数据
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryTcMonthly", method = RequestMethod.POST)
  public String queryTcMonthly(@RequestBody JSONObject jsonObject) {
    LogUtil.debug("查询年月："+ jsonObject.getString("yearMonth"));
    Kuoutlist2Custom kuoutlist2Custom = new Kuoutlist2Custom();
    kuoutlist2Custom.setYearMonth(jsonObject.getString("yearMonth"));
    return this.salesBiService.queryTcMonthly(kuoutlist2Custom);
  }

  /**
   * 初始化质检数据看板
   * @date 24-11-28
   * @param model
   * @return
   */
  @RequestMapping(value = "/zjMonthly", method = {RequestMethod.GET})
  public String geZjMonthly(Model model) {
    model.addAttribute("yearMonth", DateUtil.formatDateZ());
    model.addAttribute("yearMonthV", DateUtil.formatDate());
    return "bi/zjMonthly";
  }

  /**
   * 查询质检看板数据
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryZjMonthly", method = RequestMethod.POST)
  public String queryZjMonthly(@RequestBody JSONObject jsonObject) {
    LogUtil.debug("查询年月："+ jsonObject.getString("yearMonth"));
    Kuoutlist2Custom kuoutlist2Custom = new Kuoutlist2Custom();
    kuoutlist2Custom.setYearMonth(jsonObject.getString("yearMonth"));
    return this.salesBiService.queryZjMonthly(kuoutlist2Custom);
  }
}
