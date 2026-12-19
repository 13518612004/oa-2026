/**
 * 
 */
package com.zhl.oa.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.service.ContractService;
import com.zhl.oa.service.LoginService;
import com.zhl.oa.service.TaskService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.*;

/**
 * @author 张龙<br>
 *         2019-02-28
 */
@RequestMapping(value = "/task")
@Controller
public class TaskController {

	@Autowired
	private TaskService taskService;
	
	@Autowired
	private LoginService loginService;
	@Autowired
	private ContractService contractService;

	public ContractService getContractService() {
		return contractService;
	}

	public void setContractService(ContractService contractService) {
		this.contractService = contractService;
	}

	public LoginService getLoginService() {
		return loginService;
	}

	public void setLoginService(LoginService loginService) {
		this.loginService = loginService;
	}

	public TaskService getTaskService() {
		return taskService;
	}

	public void setTaskService(TaskService taskService) {
		this.taskService = taskService;
	}

	/**
	 * 初始化下计划
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/initPlan", method = RequestMethod.GET)
	public String init(Model model, @ModelAttribute("message") String message) throws Exception {

		model.addAttribute("message", message);
		model.addAttribute("shortYear", DateUtil.formatShortYear());
		model.addAttribute("carTypes", this.taskService.getAll());
		model.addAttribute("areas", this.taskService.getSortByGate2(CodeUtil.XSDQ));
		return "task/plan";
	}
	
	/**
	 * <pre>
	 * 2019年10月27日 zhangl
	 * 	新版本初始化下计划
	 * </pre>
	 * 
	 * @param model
	 * @param session
	 * @param message
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/initNewPlan", method = RequestMethod.GET)
	public String initNewPlan(Model model, HttpSession session, @ModelAttribute("message") String message) throws Exception {

		model.addAttribute("message", message);
		model.addAttribute("planDateStr", DateUtil.formatDate());
		model.addAttribute("flag", CodeUtil.ONE); // 标识操作下计划
		model.addAttribute("contractList", this.taskService.getContractsToPlan(OaUtil.getUId(session)));
		
		return "task/toPlan";
	}
 
	/**
	 * <pre>
	 * 2019年10月28日 zhangl
	 * 	新版本提交下计划
	 * </pre>
	 * 
	 * @param attributes
	 * @param session
	 * @param sdContractCustom
	 * @return
	 */
	@RequestMapping(value = "/createNewPlan", method = RequestMethod.POST)
	public String createNewPlan(RedirectAttributes attributes, HttpSession session, SdContractCustom sdContractCustom) {
				
		sdContractCustom.setPlanUid(OaUtil.getUId(session));
		attributes.addFlashAttribute("message", this.taskService.createNewPlan(sdContractCustom));
		return "redirect:initNewPlan";
	}

	/**
	 * 新增预生产计划
	 * @param attributes
	 * @param session
	 * @param sdContractCustom
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/createPlan", method = RequestMethod.POST)
	public String createPlan(RedirectAttributes attributes, HttpSession session, SdContractCustom sdContractCustom) throws Exception {

		sdContractCustom.setPlanUid(OaUtil.getUser(session).getOrd());
		
		switch (this.taskService.createPlan(sdContractCustom)) {
		case 1:
			attributes.addFlashAttribute("message", "新增【" + sdContractCustom.getContractNo() + "】生产计划成功！");
			break;
		case 0:
			attributes.addFlashAttribute("message", "新增【" + sdContractCustom.getContractNo() + "】生产计划失败！");
			break;
		case -2:
			attributes.addFlashAttribute("message", "新旧车系数不存在，请联系系统管理员添加！");
			break;
		case -3:
			attributes.addFlashAttribute("message", "销售类型系数不存在，请联系系统管理员添加！");
			break;
		default:
			attributes.addFlashAttribute("message", "合同号【" + sdContractCustom.getContractNo() + "】已存在！");
		}
		return "redirect:initPlan";
	}

	/**
	 * 生产派工初始
	 * 
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/initPush", method = RequestMethod.GET)
	public String initPush(Model model, String flag, @ModelAttribute("message") String message) throws Exception {

		// 用于查询计划标识
		model.addAttribute("flag", flag);
		
		model.addAttribute("message", message);
		model.addAttribute("contracts", this.taskService.getPlanContracts());
		return "task/push";
	}
	
	/**
	 * 下生产派工
	 * @param model
	 * @param contractIds
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value = "createPush", method = RequestMethod.POST)
	public String createPush(Model model, HttpSession session, String[] contractIds, int countContracts, SdContractCustom contractCustom, HttpServletRequest request) throws Exception {

		String message = "";
		
		if (contractIds.length == countContracts) {
						
			Gate gate = (Gate) session.getAttribute("gate");
			
			contractCustom.setPushUid(gate.getOrd());
			contractCustom.setContractIds(contractIds);
			int count = this.taskService.createPush(contractCustom);

			switch (count) {
			case 0:
				message = "数据丢失，请重新提交！";
				break;
				
			case -1:
				message = "部分合同已被删除，剩余部分请重新提交！";
				break;

			default:
				message = "共计【" + count + "】个下派工完成！";
				model.addAttribute("message", message);
				request.setAttribute("message", message);
				request.setAttribute("contractIdsStr", StringUtils.join(contractIds, ","));
				return "forward:pushList";
			}
		}
		else {
			
			message = "数据传输错误请重新提交！";
		}
		
		model.addAttribute("message", message);
		
		
		return "redircet:initPush";
	}

	/**
	 * 派工查看列表初始化
	 * @return
	 */
	@RequestMapping(value = "initPushList", method = RequestMethod.GET)
	public String initPushList(Model model) {

		Calendar c = Calendar.getInstance();
		Date date = new Date(c.getTimeInMillis());
		String contractNo = StringUtils.left(DateUtil.formatDateUnPattern(), 6);
		model.addAttribute("contractNo", contractNo);
		model.addAttribute("kuin", "0");

		return "task/pushList";
	}
	
	/**
	 * 根据条件查询派工明细
	 * @param model
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value = "pushList", method = RequestMethod.POST)
	public String pushList(Model model, SdContractCustom sdContractCustom, HttpServletRequest request) throws Exception {
//		System.out.println("contractIdsStr:"+request.getAttribute("contractIdsStr"));
//		System.out.println("message::"+request.getAttribute("message"));
		
		String contractIdsStr = (String) request.getAttribute("contractIdsStr");
		
		if (null != contractIdsStr) {
			sdContractCustom.setContractIdsStr(contractIdsStr);
		}
    model.addAttribute("contractIdsStr", contractIdsStr);
		model.addAttribute("contracts", this.taskService.getPushContracts(sdContractCustom));
		return "task/pushList";
	}
	
	/**
	 * 初始化生产登记页面
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value = "initTask", method = RequestMethod.GET)
	public String initTask(Model model) {
		model.addAttribute("teams", this.taskService.getAllTeams());
		return "task/task";
	}

  /**
   * 初始化新增零工工时页面
   * @param model
   * @return
   */
	@RequestMapping(value = "/initTaskLggs")
	public String initLgTask(Model model) {
		model.addAttribute("teams", this.taskService.getAllTeams());
		// 当前日期
		model.addAttribute("currentDate", DateUtil.formatDate());
		return "task/taskLggs";
	}

	/**
	 * 根据班组查询对应的派工合同
	 * @param model
	 * @param sdTaskCustom
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value = "getPushContract")
	public String getPushContract(Model model, SdTaskCustom sdTaskCustom) throws Exception {
		model.addAttribute("teams", this.taskService.getAllTeams());
		model.addAttribute("recordDate", DateUtil.formatDate());
		model.addAttribute("contracts", this.taskService.getPushContractByTeam(sdTaskCustom));
		return "task/task";
	}

	@RequestMapping(value = "getPushContractGet")
	public String getPushContract(Model model, Integer teamId, String paramTeamName) throws Exception {
		model.addAttribute("teams", this.taskService.getAllTeams());
		model.addAttribute("recordDate", DateUtil.formatDate());
		SdTaskCustom sdTaskCustom = new SdTaskCustom();
		sdTaskCustom.setTeamId(teamId);
		model.addAttribute("contracts", this.taskService.getPushContractByTeam(sdTaskCustom));
		return "task/task";
	}

	/*@RequestMapping(value = "createTask", method = RequestMethod.POST)
	public String createTask(Model model, HttpSession session,SdTaskCustom sdTaskCustom) throws Exception {
		
		for (String str : sdTaskCustom.getDataList()) {
			LogUtil.debug("str:"+str);
		}
		
		Gate gate = (Gate) session.getAttribute("gate");
		if (gate != null) {			
			sdTaskCustom.setCreateUid(gate.getOrd());
			sdTaskCustom.setRecordUid(gate.getOrd());
		}
		String[] list = sdTaskCustom.getZhouDetails();
		LogUtil.debug("长度>>>>"+list.length);
		for (String a : list) {
			LogUtil.debug("装轴明细>>>"+a);
		}
		LogUtil.debug("待登记id》》》》"+StringUtils.join(sdTaskCustom.getDataList(), ','));
		
		int count = this.taskService.createTask(sdTaskCustom);
		model.addAttribute("message", "登记完成【"+count+"】台车！");
		model.addAttribute("teams", this.taskService.getAllTeams());
		return "forward:getPushContract";
	}*/

	@ResponseBody
	@RequestMapping(value = "createTaskNew", method = RequestMethod.POST)
	public BaseResult createTask(HttpSession session, @RequestBody JSONObject taskInfoObject) {
		SdTaskCustom sdTaskCustom = JSONObject.parseObject(taskInfoObject.toString(), SdTaskCustom.class);
		sdTaskCustom.setCreateUid(OaUtil.getUId(session));
		sdTaskCustom.setRecordUid(sdTaskCustom.getCreateUid());
		sdTaskCustom.setCreateDate(new Date());
		JSONArray details = taskInfoObject.getJSONArray("detail");
		return this.taskService.createTask(sdTaskCustom, details);
	}

  /**
   * 新增零工工时
   * @param session
   * @param taskDetails
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "createTaskLggs", method = RequestMethod.POST)
  public BaseResult createTaskLggs(HttpSession session, @RequestBody JSONArray taskDetails) {
    return this.taskService.createTaskLggs(OaUtil.getUId(session), taskDetails);
  }

	/**
	 * @return
	 */
	@RequestMapping(value = "initTeamMoney", method = RequestMethod.GET)
	public String initTeamMoney() {
		
		return "task/taskMoney";
	}
	
	/**
	 * 查询各班组工时费汇总
	 * @param model
	 * @param recordMonth
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping (value = "getTeamMoney", method = RequestMethod.POST)
	public String getTeamMoney(Model model, String recordMonth) throws Exception {
		
		model.addAttribute("taskMoney", this.taskService.selectSumMoney(recordMonth));
		
		return "task/taskMoney";
	}
	
	/**
	 * 查询当前班组工时费明细
	 * @param model
	 * @param taskCustom
	 * @return
	 * @throws Exception
	 */
	@RequestMapping (value = "getTeamMoneyDetail", method = RequestMethod.POST)
	public String getTeamMoneyDetail(Model model, SdTaskCustom taskCustom) throws Exception {
		LogUtil.debug("taskCustom.teamid>>"+taskCustom.getTeamId());
		model.addAttribute("moneyDetails", this.taskService.selectTaskDetails(taskCustom));
		return "task/taskMoneyDetails";
	}
	
	/**
	 * 初始化登记明细页面
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping (value = "initTaskDetail", method = RequestMethod.GET)
	public String initTaskDetail(Model model) throws Exception {
		model.addAttribute("teams", this.taskService.getAllTeams());
		return "task/taskDetails";
	}

	@RequestMapping (value = "initTaskGsDetail", method = RequestMethod.GET)
	public String initTaskGsDetail(Model model) throws Exception {
		model.addAttribute("teams", this.taskService.getAllTeams());
		return "task/taskGsDetails";
	}
	
	/**
	 * 查询登记明细列表
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping (value = "getTaskDetail", method = RequestMethod.POST)
	public String getTaskDetail(Model model, SdTaskCustom taskCustom) throws Exception {
		model.addAttribute("teams", this.taskService.getAllTeams());
		model.addAttribute("taskDetails", this.taskService.selectTaskDetails(taskCustom));
		return "task/taskDetails";
	}

	@RequestMapping (value = "getTaskGsDetail", method = RequestMethod.POST)
	public String getTaskGsDetail(Model model, SdTaskCustom taskCustom) throws Exception {
		model.addAttribute("teams", this.taskService.getAllTeams());
		model.addAttribute("taskDetails", this.taskService.queryTaskGsDetails(taskCustom));
		return "task/taskGsDetails";
	}
	
	/**
	 * 查询单个合同号生产进度（弹窗）
	 * @return
	 */
	@RequestMapping(value = "getProgress")
	public String getProgress(Model model, Integer contractId) {
		
		model.addAttribute("dataModel", this.taskService.getProgress(contractId));
		
		return "task/progress";
	}
	
	/**
	 * 初始化手机查询进度页面
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value = "mobileSearch")
	public String moblieSearch(Model model, HttpServletRequest request, String userName, String password, String contractNo) throws Exception {
		LogUtil.debug("request.getLocalPort()>>>>"+request.getLocalPort());
		LogUtil.debug("request.getLocalPort()>>>>"+request.getLocalAddr());
		LogUtil.debug("ip地址：：："+ WebUtil.getClientIpAddress(request));
				
		// 页面初始化
		if (userName == null && password == null) {
			return "task/mobileSearch";
		}
		
		// 验证登录信息
		Gate gate1 = new Gate();
		gate1.setUsername(userName);
		gate1.setPw(password);

		Gate gate = this.getLoginService().getGate(gate1);
		if (null == gate.getError()) {

			int sorce = gate.getSorce();
			int sorce2 = gate.getSorce2();
			
			String ids = PropUtil.getString("queryUserId");//StringUtils.contains(ids,"105");
			// 高管和销售可以查看,自定人查看
			if ((sorce == 1 && sorce2 == 9) || (sorce == 0 && sorce2 == 0) || StringUtils.contains(ids, gate.getOrd()+"")) {
				
				Map<String, Object> map = this.taskService.getProgress(contractNo);
				if (map.get("message") == null) {
					model.addAttribute("dataModel", this.taskService.getProgress(contractNo));
				}
				else {
					model.addAttribute("message", map.get("message"));
				}
			}
			else {
				model.addAttribute("message", "对不起，没有查看权限！");
			}			
			return "task/mobileSearch";
		} else {
			String message = "";
			if ("1".equals(gate.getError())) {
				message = "账号不存在！";
			}
			else if ("2".equals(gate.getError())) {
				message = "密码输入错误！";
			}
			model.addAttribute("message", message);
			return "task/mobileSearch";
		}
	}
	
	/**
	 * <pre>
	 * 2019年4月24日 zhangl
	 * 	获取装轴选项（弹窗）
	 * </pre>
	 * 
	 * @param model
	 * @param trans
	 * @return
	 */
	@RequestMapping(value = "getZhou")
	public String getZhou(Model model, int trans) {
		model.addAttribute("listZhou", this.getTaskService().getZhou(trans));
		return "task/zhou";
	}

	/**
	 * 查询加配工时标准表
	 * @param model
	 * @param processId
	 * @param money 标准工时
	 * @param contract 合同号
	 * @return
	 */
	@RequestMapping(value = "qeryTaskJpgs")
	public String qeryTaskJpgs(Model model, Integer processId, double money, String contract) {
		model.addAttribute("taskJpgs", this.taskService.queryTaskJpgs(processId));
		return "task/taskJpgs";
	}
	
	/**
	 * 入库页面初始
	 * @return
	 */
	@RequestMapping(value = "initKuin")
	public String initKuin(Model model) {
		model.addAttribute("kuinDateStr", DateUtil.formatDate());
		model.addAttribute("contracts", this.taskService.getUnKuinCont());
		return "task/kuin";
	}
	
	/**
	 * <pre>
	 * 2019年4月11日 zhangl
	 * 	成品车入库
	 * </pre>
	 * 
	 * @param model
	 * @param session
	 * @param countContracts
	 * @param contractCustom
	 * @param attributes
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "createKuin", method = RequestMethod.POST)
	public String createKuin(Model model, HttpSession session, int countContracts, 
	                         SdContractCustom contractCustom, RedirectAttributes attributes) throws Exception {
		// 获取勾选合同id
		String[] contractIds = contractCustom.getContractIds();
		
		if (contractIds != null) {
			
			for (String string : contractIds) {
				LogUtil.debug("选中的合同号"+string);
			}
		}
		
		String message = "";
		
		LogUtil.debug("countContracts val >>>" +countContracts);
		LogUtil.debug("contractIds.length >>>" +contractIds.length);
		
		if ((contractIds != null) && (contractIds.length == countContracts)) {
						
			Gate gate = (Gate) session.getAttribute("gate");
			
			contractCustom.setKuinUid(gate.getOrd());
			// 新增入库
			message = this.taskService.createKuin(contractCustom);
		}
		
		attributes.addFlashAttribute("message", message);
		
		return "redirect:initKuin";
	}

  /**
   * 修改终检贴打印次数
   * @param jsonObject
   * @return
   */
	@ResponseBody
	@RequestMapping(value = "/updateZjtPrintCount", method = RequestMethod.POST)
	public BaseResult updateZjtPrintCount(@RequestBody JSONObject jsonObject) {
		SdContractCustom sdContractCustom = new SdContractCustom();
		sdContractCustom.setId(jsonObject.getInteger("contractId"));
		BaseResult br = new BaseResult();
		br.setStatus(this.taskService.updateZjtPrintCount(sdContractCustom));
		return br;
	}

	@ResponseBody
	@RequestMapping(value = "/createXxt", method = RequestMethod.POST)
	public BaseResult createXxt(HttpSession session, @RequestBody JSONObject jsonObject) {
	  SdContractCustom sdContractCustom = new SdContractCustom();
    sdContractCustom.setCreateUid(OaUtil.getUId(session));
    sdContractCustom.setList(Arrays.asList(StringUtils.split(jsonObject.getString("contractIds"), ",")));
		return this.taskService.createXxt(sdContractCustom);
	}

	@ResponseBody
	@RequestMapping(value = "/downloadXxt", method = RequestMethod.POST)
	public ResponseEntity<byte[]> downloadXxt(HttpSession session, SdContractCustom sdContractCustom) { // ,  JSONObject jsonObject

	  if (StringUtils.isNotEmpty(sdContractCustom.getContractIdsStr())) {

      String fileName = "emsclxxt.txt";
      HttpHeaders headers = new HttpHeaders(); // http头信息
      sdContractCustom.setCreateUid(OaUtil.getUId(session));
  //		sdContractCustom.setList(OaUtil.parseStoL(jsonObject.getString("contractIds")));
      LogUtil.debug(">>>>>>>"+sdContractCustom.getContractIdsStr());

//      String downloadFileName = new String(fileName.getBytes(StandardCharsets.UTF_8), StandardCharsets.ISO_8859_1); // 设置编码
      String downloadFileName = new String(fileName.getBytes(Charset.forName("GBK")), StandardCharsets.ISO_8859_1); // 设置编码
      headers.setContentDispositionFormData("attachment", downloadFileName);
      // MediaType:互联网媒介类型 contentType：具体请求中的媒体类型信息
      headers.setContentType(MediaType.APPLICATION_OCTET_STREAM);
      return new ResponseEntity<>(this.taskService.queryXxtToBytes(sdContractCustom), headers, HttpStatus.CREATED);
    }
    return null;
	}

  /**
   * 初始化工序月报页面，并查询已录入的当年数据
   * @param model
   * @return
   */
	@RequestMapping(value = "/initMcost", method = RequestMethod.GET)
	public String initMcost(Model model) {
    Calendar c = Calendar.getInstance();
    c.set(Calendar.MONTH, c.get(Calendar.MONTH)-1);
    model.addAttribute("yearMonth", DateUtil.formatYearMonth(c.getTime()));
	  model.addAttribute("process", OaBs.encode(this.taskService.queryForMcost()));
		return "task/processMonthly";
	}

  /**
   * 查询年度工序上报台数
   * @param jsonObject
   * @return
   */
	@RequestMapping(value = "/queryProcessNum", method = RequestMethod.POST)
	@ResponseBody
	public String queryProcessNum(@RequestBody JSONObject jsonObject) {
	  LogUtil.debug("参数："+jsonObject.toJSONString());
	  String year  = jsonObject.getString("yearMonth").split("-")[0];
	  return OaBs.encode(this.taskService.queryProcessNum(year));
  }

  /**
   * 新增工序月报
   * @param session
   * @param jsonObject
   * @return jsonStr
   */
  @ResponseBody
	@RequestMapping(value = "/createMcost", method = RequestMethod.POST)
	public String createMcost(HttpSession session, @RequestBody JSONObject jsonObject) {
    SdMcostCustom mcostCustom = JSONObject.parseObject(jsonObject.toJSONString(), SdMcostCustom.class);
    mcostCustom.setCreateDate(new Date());
    mcostCustom.setCreateUid(OaUtil.getUId(session));
	  return this.taskService.createMcost(mcostCustom);
  }

  /**
   * 生成工序单台成本
   * @param session
   * @param mcostCustom
   * @return
   */
  @RequestMapping(value = "/updateMcost", method = RequestMethod.POST)
  public String updateMcost(HttpSession session, SdMcostCustom mcostCustom) {
    mcostCustom.setUpdateUid(OaUtil.getUId(session));
    mcostCustom.setUpdateDate(new Date());
  	this.taskService.updateMcost(mcostCustom);
    return "forward:initQueryMcost";
	}

  /**
   * 初始化单台成本BI页面
   * @return
   */
	@RequestMapping(value = "/initQueryMcost")
	public String initQueryMcost() {return "task/mcostOne";}

  /**
   * 查询单台成本BI
   * @param jsonObject
   * @return
   */
	@ResponseBody
	@RequestMapping(value = "/queryMcost", method = RequestMethod.POST)
	public String queryMcost(@RequestBody JSONObject jsonObject) {
    SdMcostCustom mcostCustom = new SdMcostCustom();
    mcostCustom.setYear(jsonObject.getString("year"));
    return this.taskService.queryMcost(mcostCustom);
  }

	@ResponseBody
  @RequestMapping(value = "/createMCost2", method = RequestMethod.GET)
  public String createMCost(String xlh) {
		this.taskService.createRkMCost(xlh);
		return null;
	}

	@RequestMapping(value = "/initTcyy", method = RequestMethod.GET)
	public String initTcyy(Model model, SdTcyyCustom tcyyCustom) {
//		model.addAttribute("tcyyList", this.taskService.queryTcyy(tcyyCustom));
		return "task/tcyyList";
	}

	/**
	 * @Description 根据合同号查询数据生成装配派工单
	 * @Param contractNo
	 * @Return
	 * @Date 2023-12-04
	 * @Author
	 */
	@RequestMapping(value = "/getDispatchZhp", method = RequestMethod.GET)
	public String getDispatchZhp(Model model, Integer conListId, Integer yyId) {
		model.addAttribute("dispatchData", this.taskService.getDispatch(conListId));
		model.addAttribute("currentDate", DateUtil.formatDate());
		model.addAttribute("yyId", yyId);
		return "task/dispatchZhp";
	}

	/**
	 * 提车预约列表
	 * @param model
	 * @param tcyyCustom
	 * @return
	 */
	@RequestMapping(value = "/queryTcyy", method = RequestMethod.POST)
	public String queryTcyy(Model model, SdTcyyCustom tcyyCustom) {
		model.addAttribute("tcyyList", this.taskService.queryTcyy(tcyyCustom));
		return "task/tcyyList";
	}

	/**
	 * 新增装配派工单
	 * @param session
	 * @param json
	 * @return
	 */
	@RequestMapping(value = "/createZppgd", method = RequestMethod.POST)
	@ResponseBody
	public BaseResult createZppgd(HttpSession session, @RequestBody JSONObject json) {
		SdZppgd zppgd = JSON.parseObject(String.valueOf(json), SdZppgd.class);
		zppgd.setCreateUid(OaUtil.getUId(session));
		zppgd.setCreateDate(new Date());

		LogUtil.debug("派工单信息："+ JSON.toJSONString(zppgd));
		BaseResult br = this.taskService.createZppgd(zppgd);
		return br;
	}

	/**
	 * 查询装配派工明细
	 * @param model
	 * @param session
	 * @param yyId
	 * @return
	 */
	@RequestMapping(value = "/queryZppgdForSU", method = RequestMethod.GET)
	public String queryZppgdForSU(Model model, HttpSession session, int yyId) {
		SdZppgdCustom sdZppgdCustom = this.taskService.queryZppgdForSU(yyId);
		model.addAttribute("zppgd", sdZppgdCustom);
		if (StringUtils.isNotEmpty(sdZppgdCustom.getShLog())) {
			model.addAttribute("shLog", JSONArray.parse(sdZppgdCustom.getShLog()));
		}
		return "task/dispatchZhpSU";
	}

	/**
	 * 派工审核
	 * @param session
	 * @param json
	 * @return
	 */
	@RequestMapping(value = "/zppgdSH", method = RequestMethod.POST)
	@ResponseBody
	public BaseResult zppgdSH(HttpSession session, @RequestBody JSONObject json) {
		SdZppgdCustom zppgdCustom = JSONObject.parseObject(json.toJSONString(), SdZppgdCustom.class);
		LogUtil.debug(JSON.toJSONString(zppgdCustom));
		zppgdCustom.setShDate(new Date());
		zppgdCustom.setShUser(OaUtil.getUser(session).getName());
		return this.taskService.updateZppgdSH(zppgdCustom);
	}

	/**
	 * 派工单修改或变更提交
	 * @param model
	 * @param session
	 * @return
	 */
	@RequestMapping(value = "/updateZppgd", method = RequestMethod.POST)
	@ResponseBody
	public BaseResult updateZppgd(Model model, HttpSession session, @RequestBody JSONObject json) {
		SdZppgdCustom sdZppgdCustom = JSONObject.parseObject(String.valueOf(json), SdZppgdCustom.class);
		sdZppgdCustom.setUpdateDate(new Date());
		sdZppgdCustom.setUpdateUser(OaUtil.getUname(session));
		return this.taskService.updateZppgd(sdZppgdCustom);
	}

	/**
	 * E签宝
	 * @param session
	 * @param json
	 * @return
	 */
	@RequestMapping(value = "/eSign", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, String> eSign(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject json) {
		SdContractListCustom contractDetail = this.getContractService().getContractDetail(json.getInteger("conListId"));
		// 签署类型 0个人 1:公司
		contractDetail.setSignType(json.getInteger("signType"));
		Map<String, Object> conBg = this.getContractService().getConBg(contractDetail.getVersion(), contractDetail.getStatus(), contractDetail.getId(), OaUtil.getUId(session), 1);
		System.out.println("预备开始。。。。");

		JSONObject message = new JSONObject();
		try {
			contractDetail.setCreateUid(OaUtil.getUId(session));
			message = this.getContractService().createHtGlobalSign(contractDetail, conBg);
			LogUtil.debug("终于完成！！！");
		} catch (Exception e) {
			message.put("code", 1);
			message.put("data", "操作异常："+e.getMessage());
		}
		Map<String, String> msg = new HashMap<>();
		msg.put("code", message.getString("code"));
		msg.put("data", message.getString("data"));
		return msg;
	}

	public static void main(String[] args) throws UnsupportedEncodingException {
		String originalString ="待转码字符串";
/*// 将String对象转换为字节数组
		byte[] bytes = originalString.getBytes();
// 使用UTF-8编码将字节数组转换为字节序列
		String encodedString = new String(bytes,"UTF-8”);
// 将字节序列转换为UTF-8编码的String对象
		String utf8String = new String(encodedstring.getBytes("UTF-8")，"UTF-8");
		System.out.println("UTF-8编码后的字符串:"+ utf8String);*/

		byte[] bytes = originalString.getBytes();
		String s = new String(bytes, "UTF-8");
		System.out.println(s);
		String s1 = new String(s.getBytes("UTF-8"), "UTF-8");
		System.out.println(s1);
	}


  /**
   * 初始化所有车型页面
   * @param model
   * @return
   */
  @RequestMapping (value = "initCarTypes", method = RequestMethod.GET)
  public String initCarTypes(Model model) throws Exception {
    model.addAttribute("carTypes", this.taskService.getAllCarTypes());
    return "task/carTypeList";
  }

  /**
   * 查询车型对应工时
   * @param model
   * @param carType
   * @return
   */
  @RequestMapping (value = "queryUnitPayByTypeId", method = RequestMethod.POST)
  public String queryUnitPayByTypeId(Model model, Integer carType) {
    model.addAttribute("carTypes", this.taskService.getAllCarTypes());
    model.addAttribute("unitPayList", this.taskService.queryUnitPayByTpyeId(carType));
    return "task/carTypeList";
  }

  /**
   * 跳过签署
   * @param session
   * @param json
   * @return
   */
  @RequestMapping(value = "jumpESign", method = RequestMethod.POST)
	@ResponseBody
  public BaseResult jumpESign(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject json) {
		SdContractListCustom sdContractListCustom = new SdContractListCustom();
		sdContractListCustom.setId(json.getInteger("conListId"));
		sdContractListCustom.setUpdateUid(OaUtil.getUId(session));
    sdContractListCustom.setUpdateUser(OaUtil.getUname(session));
//    BaseResult baseResult = this.contractService.jumpESign(sdContractListCustom);
    return this.contractService.jumpESign(sdContractListCustom);
	}

	/**
	 *
	 * @param session
	 * @param json
	 * @return
	 */
	@RequestMapping(value = "createUpperWeight", method = RequestMethod.POST)
	@ResponseBody
	public BaseResult createUpperWeight(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject json) {
		SdContractCustom contractCustom = json.toJavaObject(SdContractCustom.class);
		contractCustom.setUpperwCuid(OaUtil.getUId(session));
   return this.taskService.createUpperWeight(contractCustom);
	}
}