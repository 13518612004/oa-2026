
// ~ Package Declaration
// ==================================================

package com.zhl.oa.controller;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.SalesService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;

// ~ Comments
// ==================================================

/**
 * 销售.
 * 
 * <pre>
 * 历史纪录：
 * 2019年5月21日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author
 * 
 *         <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 *         </pre>
 * 
 * @version $Rev$
 *
 *          <p/>
 *          $Id$
 *
 */
@RequestMapping(value = "/sales")
@Controller
public class SalesController {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	@Autowired
	private CommonService commonService;

	@Autowired
	private SalesService salesService;

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

	/**
	 * @return 传回 commonService。
	 */
	public CommonService getCommonService() {

		return commonService;
	}

	/**
	 * @param commonService
	 *          要设定的 commonService。
	 */
	public void setCommonService(CommonService commonService) {

		this.commonService = commonService;
	}

	/**
	 * @return 传回 salesService。
	 */
	public SalesService getSalesService() {

		return salesService;
	}

	/**
	 * @param salesService
	 *          要设定的 salesService。
	 */
	public void setSalesService(SalesService salesService) {

		this.salesService = salesService;
	}

	/**
	 * <pre>
	 * 2019年5月21日 zhangl
	 * 	初始化新增销售任务页面
	 * </pre>
	 * 
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/initSalesTask", method = RequestMethod.GET)
	public String initSalesTask(Model model, SdSales sdSales) {

		model.addAttribute("areas", this.commonService.getSortonehy(CodeUtil.XSDQ));
		SdSalesCustom sdSalesCustom = new SdSalesCustom();

		if (sdSales.getYearMonth() != null) {
			sdSalesCustom.setYearMonth(sdSales.getYearMonth()); // 获取页面出入的年月
			model.addAttribute("yearMonth", sdSales.getYearMonth());
			model.addAttribute("taskTotal", sdSales.getTaskTotal());
			model.addAttribute("area", sdSales.getArea());
		}
		else {
			model.addAttribute("yearMonth", DateUtil.formatYearMonth());
			sdSalesCustom.setYearMonth(DateUtil.formatYearMonth());
		}
		model.addAttribute("salesList", this.getSalesService().getSdSalesCustom(sdSalesCustom));

		return "sales/salesTask";
	}

	/**
	 * <pre>
	 * 2019年5月21日 zhangl
	 * 	新增销售任务
	 * </pre>
	 * 
	 * @param attributes
	 * @param session
   * @param sdSales
	 * @return
	 */
	@RequestMapping(value = "/createSalesTask", method = RequestMethod.POST)
	public String createSalesTask(RedirectAttributes attributes, HttpSession session, SdSales sdSales) {

		sdSales.setCreateUid(CommonController.getGate(session).getOrd());
		sdSales.setCreateDate(new Date());

		attributes.addFlashAttribute("message", this.salesService.createSalesTask(sdSales));
		attributes.addFlashAttribute("sdSales", sdSales);

		return "redirect:initSalesTask";
	}

	/**
	 * <pre>
	 * 2019年5月23日 zhangl
	 * 	根据条件查询销售任务
	 * </pre>
	 * 
	 * @param model
	 * @param sdSalesCustom
	 * @return
	 */
	@RequestMapping(value = "/querySalesTask", method = RequestMethod.POST)
	public String querySalesTask(Model model, SdSalesCustom sdSalesCustom) {

		model.addAttribute("yearMonth", sdSalesCustom.getYearMonth());
		model.addAttribute("area", sdSalesCustom.getArea());
		model.addAttribute("areas", this.commonService.getSortonehy(CodeUtil.XSDQ));
		model.addAttribute("salesList", this.getSalesService().getSdSalesCustom(sdSalesCustom));
		return "sales/salesTask";
	}

	/**
	 * 查询区域销售数据明细
   * 2021-07-22 add
	 * @param jsonObject
	 * @return Map
	 */
	@ResponseBody
	@RequestMapping(value = "/querySalesDetail", method = RequestMethod.POST)
	public Map<String, Object> querySalesDetail(@RequestBody JSONObject jsonObject) {
    SdContractCustom sdContractCustom = new SdContractCustom();
    sdContractCustom.setYearMonth(jsonObject.getString("yearMonth"));
    sdContractCustom.setArea(jsonObject.getInteger("area"));
//    this.getSalesService().querySalesDetail(sdContractCustom);
		return this.getSalesService().querySalesDetail(sdContractCustom); // TODO:.....
	}

	/**
	 * <pre>
	 * 2019年5月27日 zhangl
	 * 	初始化调车页面
	 * </pre>
	 * 
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/initTiaoche")
	public String initTiaoche(Model model, String contractNo) {

		if (StringUtils.isNotEmpty(contractNo)) {
			Map<String, Object> map = this.getSalesService().getContractTC(contractNo);
			LogUtil.debug("map.get(\"message\") is >>" + map.get("message"));
			if (null == map.get("message")) {
				// 车辆信息
				model.addAttribute("contract", map.get("contractCustom"));
				// 所有销售大区
				model.addAttribute("areas", this.commonService.getSortonehy(CodeUtil.XSDQ));
			}
			else {
				// 【{0}】车辆已经出库，无法调车！
				model.addAttribute("message", map.get("message"));
			}
		}
		return "sales/tiaoChe";
	}

	/**
	 * <pre>
	 * 2019年5月28日 zhangl
	 * 	调车操作
	 * </pre>
	 * 
	 * @param model
	 * @param contractCustom
	 * @return
	 */
	@RequestMapping(value = "/createTiaoche", method = RequestMethod.POST)
	public String createTiaoche(Model model, HttpSession session, SdContractCustom contractCustom) {

		contractCustom.setUpdateUid(OaUtil.getUId(session));
		model.addAttribute("message", this.getSalesService().createTiaoche(contractCustom));

		return "sales/tiaoChe";
	}

	/**
	 * <pre>
	 * 2019年6月16日 zhangl
	 * 	初始化和查询
	 * </pre>
	 * 
	 * @param model
	 * @param yearMonth
	 * @return
	 */
	@RequestMapping(value = "/initCalc")
	public String initCalc(Model model, String yearMonth) {

		// 获取系统日期年月
//		if (StringUtils.isEmpty(yearMonth)) {
//		}

		model.addAttribute("yearMonth", DateUtil.formatYearMonth());
		model.addAttribute("isShow",  this.showJsButton());
		/*List<SdSalesSalaryCustom> salesSalaries = this.salesService.getSalesSalaries(yearMonth);

		if (salesSalaries.size() > 0) {
			model.addAttribute("salesSalaries", salesSalaries);
		}*/

		// 获取系统年月
		model.addAttribute("sysYearMonth", DateUtil.formatYearMonth());
		return "sales/salary";
	}

	/**
	 * 根据日期判断是否显示结算按钮的条件
	 * @return
	 */
	private boolean showJsButton () {
		Calendar c = Calendar.getInstance();
		return c.get(Calendar.DAY_OF_MONTH) > 8 && this.salesService.isNoSalesOpLog(DateUtil.formatYearMonth());
	}


	public static void main(String[] args) {
		Calendar c = Calendar.getInstance();
		boolean isShow = c.get(Calendar.DAY_OF_MONTH) > 8;
		System.out.println(isShow);
		System.out.println(c.get(Calendar.DAY_OF_MONTH));
	}

	/**
	 * <pre>
	 * 2019年6月16日 zhangl
	 * 	核算销售提成功能
	 * </pre>
	 * 
	 * @param model
	 * @param yearMonth
	 * @param session
	 * @return
	 */
	/*@RequestMapping(value = "/calcSalary", method = RequestMethod.POST)
	public String calcSalary(Model model, String yearMonth, HttpSession session) {

		String message = this.salesService.createCalcSalesSalary(yearMonth, OaUtil.getUId(session));
		LogUtil.debug("操作完成提示信息：" + message);
		model.addAttribute("message", message);
		return "forward:initCalc";
	}*/

	/**
	 * 核算销售提成
	 * 20230411
	 * @param model
	 * @param session
	 * @param salesCustom
	 * @return
	 */
	@RequestMapping(value = "/calcSalary", method = RequestMethod.POST)
	public String calcSalary(Model model, HttpSession session, SdSalesCustom salesCustom) {

		salesCustom.setJsUid(OaUtil.getUId(session));
//		String message = this.salesService.createCalcSalesSalary(yearMonth, OaUtil.getUId(session));
//		LogUtil.debug("操作完成提示信息：" + message);
//		model.addAttribute("message", message);
    BaseResult br = this.salesService.createCalcSalesSalary(salesCustom);
		SdSalesJsdetailCustom salesJsdetailCustom  = new SdSalesJsdetailCustom();
		salesJsdetailCustom.setYearMonth(br.getData().get("yearMonth").toString());
    model.addAttribute("salesJsdetailCustom", salesJsdetailCustom);
    return "forward:queryJsDetail";
	}

	/**
	 * 查询提成结算明细
	 * 20230411
	 * @return
	 */
	@RequestMapping(value = "/queryJsDetail", method = RequestMethod.POST)
	public String queryJsDetail(Model model, HttpSession session, SdSalesJsdetailCustom salesJsdetailCustom) {

		model.addAttribute("jsData", this.salesService.querySalesJsDetails(salesJsdetailCustom));
		// 获取系统年月
		model.addAttribute("sysYearMonth", DateUtil.formatYearMonth());
		// 月度标识
		model.addAttribute("flag", "M");

		return "sales/salary";
	}

	/**
	 * 查询季度、半年度、年度结算数据
	 * @param model
	 * @param session
	 * @param salesJsdetailCustom
	 * @return
	 */
	@RequestMapping(value = "/queryJsQ", method = RequestMethod.POST)
	public String queryJsQ(Model model, HttpSession session, SdSalesJsdetailCustom salesJsdetailCustom) {
		model.addAttribute("jsQData", this.salesService.querySalesJsQ(salesJsdetailCustom));
		// 获取系统年月
		model.addAttribute("sysYearMonth", DateUtil.formatYearMonth());
		// 季度标识
		model.addAttribute("flag", "Q");

		return "sales/salary";
	}

	/**
	 * <pre>
	 * 2019年6月23日 zhangl
	 * 	查看提成计算详情
	 * </pre>
	 * 
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/salaryDetail", produces = "text/html;charset=utf-8", method = RequestMethod.GET)
	public String getSalaryDetail(Model model, SdSalesCustom salesCustom) {

		model.addAttribute("model", this.salesService.getSalesDetail(salesCustom));
		return "sales/salaryDetail";
	}

	@ResponseBody
  @RequestMapping(value = "/queryJsQDetail", method = RequestMethod.POST)
  public List<SdSalesJsdetailCustom> queryJsQDetail(@RequestBody JSONObject jsonObject) {
	  LogUtil.debug("传来的参数："+jsonObject.toJSONString());
	  SdSalesJsdetailCustom jsdetailCustom = JSONObject.parseObject(jsonObject.toJSONString(), SdSalesJsdetailCustom.class);
	  return this.salesService.queryJsQDetail(jsdetailCustom);
  }

	/**
	 * <pre>
	 * 2019年6月30日 zhangl
	 * 	查询区域库存
	 * </pre>
	 * 
	 * @param model
	 * @param contractCustom
	 * @return
	 */
	@RequestMapping(value = "/getAreaStock")
	public String getAreaStock(Model model, SdContractCustom contractCustom) {

		model.addAttribute("currentDate", DateUtil.formatDate());
		model.addAttribute("model", this.getSalesService().getStocks(contractCustom));
		return "sales/areaStock";
	}

	/**
	 * <pre>
	 * 2019年11月29日 zhangl
	 * 	查询区域库存明细
	 * </pre>
	 *
	 * @param contractCustom
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/getAreaKc", method = RequestMethod.POST)
	public List<SdContractCustom> getAreaKc(@RequestBody SdContractCustom contractCustom) {

//		model.addAttribute("kclist", this.getTaskService().getAreaKc(contractCustom));
		
		LogUtil.debug(">>>>>getArea:" + contractCustom.getArea());
		LogUtil.debug(">>>>>getSalesStatus:" + contractCustom.getSalesStatus());
		LogUtil.debug(">>>>>getKlBegin:" + contractCustom.getKlBegin());
		LogUtil.debug(">>>>>getKlEnd:" + contractCustom.getKlEnd());

		return this.getSalesService().getAreaKc(contractCustom);
	}

	/**
	 * <pre>
	 * description: 初始化查询库存车
	 * author: zhanglong
	 * date: 2020/7/23 15:37
	 * </pre>
	 *
	 * @param
	 * @return java.lang.String
	 **/
	@RequestMapping(value = "/initQueryStock")
	public String initQueryStock() {
		return "sales/queryStock";
	}

	/**
	 * <pre>
	 * description: 根据条件查询库存
	 * author: zhanglong
	 * date: 2020/7/24 14:16
	 * </pre>
	 *
	 * @param  stockParams 查询条件
	 * @return java.util.List<com.zhl.oa.model.StockParams>
	 **/
	@ResponseBody
	@RequestMapping(value = "/queryStock", method = RequestMethod.POST)
	public List<StockParams> queryStock(@RequestBody StockParams stockParams) {
    LogUtil.debug("规格："+stockParams.getGg());
		return  this.salesService.getStockByParams(stockParams);
	}

	/**
	 * 初始化库存统计
	 * @return
	 */
	@RequestMapping(value = "/allStock", method = RequestMethod.GET)
	public String showKucun() {
		return "sales/allStock";
	}

	/**
	 *
	 * @param session
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/queryAllKucun", method = RequestMethod.POST)
	public String queryAllKucun(HttpSession session) {
		return this.salesService.queryAllStock(null);
	}
}
