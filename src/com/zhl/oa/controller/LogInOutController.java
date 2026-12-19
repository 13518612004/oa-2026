package com.zhl.oa.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.Gate;
import com.zhl.oa.model.User;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.LoginService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.ObjectUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import javax.imageio.ImageIO;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.awt.image.RenderedImage;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 系统登录
 * 
 * @author 张龙
 *
 */
@Controller
public class LogInOutController {

	@Autowired
	private LoginService loginService;

	@Autowired
	private HttpSession session;

	@Autowired
	private CommonService commonService;

	/**
	 * 初始化登录页面
	 * 
	 * @return
	 */
	@RequestMapping(value = "/initLogin")
	public String init(Model model) {

//		LogUtil.debug("MemoryData 返回值："+MemoryData.getSessionIDMap().get("data.message"));
//		model.addAttribute("data.message", MemoryData.getSessionIDMap().get("data.message"));
		return "main/login";
	}

	/**
	 * Erp登录
	 * 
	 * @param users
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/erpLogin")
	public ModelAndView erpLogin(HttpServletRequest request, User users, String code) throws Exception {

		Map<String, Object> data = new HashMap<>();
		Object codeObject = request.getSession().getAttribute("code");
		if (code == null || codeObject == null) {
			return new ModelAndView("main/login");
		}

		if ((!(code.toUpperCase()).equals(codeObject.toString()))) {
			data.put("message", "3");// 验证码错误
			return new ModelAndView("main/login", "data", data);
		}

		Gate gate1 = new Gate();
		gate1.setUsername(users.getErpUserName());
		gate1.setPw(users.getErpPassword());

		Gate gate = this.loginService.getGate(gate1);
		if (null == gate.getError()) {

			// 判断账号冻结
			if(gate.getDel() == 2) {
				LogUtil.debug(">>>>>账号被冻结！");
				data.put("message", "4");
				return new ModelAndView("main/login", "data", data);
			}

			data.put("message", "恭喜您，登录成功！");
			// 登录信息
			data.put("loginfo", gate.getLoginfo());
			HttpSession session = request.getSession(true);
			users.setSessionId((String) data.get("sessionId"));
			users.setErpId(gate.getOrd());

			session.setAttribute("user", users);
			session.setAttribute("gate", gate);

			// 权限范围
			session.setAttribute("role", this.loginService.getUserRoles(OaUtil.getUId(session)));
			// 所在部门
			session.setAttribute("dept", this.loginService.queryUsrDept(OaUtil.getUId(session)));

			String sessionId = request.getRequestedSessionId();
			String user = gate.getUsername();

			Map<String, Map<String, String>> sessionIdMap = MemoryData.getSessionIdMap();
			// 存在user信息，将其信息移除
			if (sessionIdMap.containsKey(user) && !StringUtils.equals(sessionId, sessionIdMap.get(user).get("sessionId"))) {
				sessionIdMap.remove(user);
			}

			// 将user信息存入Map
			MemoryData.getSessionIdMap().put(user, this.getUserInfo(gate, sessionId, request));

			// 获取权限
			data.put("socre", gate.getSorce());
			return new ModelAndView("main/home", "data", data);
		}
		else {

			data.put("message", gate.getError());
			return new ModelAndView("main/login", "data", data);
		}
	}

	/**
	 * <pre>
	 * 2019年11月1日 zhangl
	 * 	手机端登录
	 * </pre>
	 * 
	 * @param request
	 * @param gate1
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/m")
	public String mLogin(Model model, HttpServletRequest request, Gate gate1) throws Exception {


//		String UserIP = request.getU.UserHostAddress.ToString();//获取客户端的IP地址
//		Response.Cookies["IP"].Value = UserIP;//将客户端的IP地址保存在Cookies对象中
//		Response.Cookies["IP"].Expires = DateTime.MaxValue;//设计Cookies的失效期
//		Response.Write(request.Cookies["IP"].Value);//从Cookies中读取客户端IP地址值

		LogUtil.debug("访问Ip：" + IpUtil.getIpAddr(request));
		String a = null;
		LogUtil.debug("a hashCode 》》》》" + (ObjectUtils.hashCode(a)));
		LogUtil.debug("Null hashCode 》》》》" + (ObjectUtils.hashCode(gate1)));
		LogUtil.debug("getUsername 》》》》" + (gate1.getUsername()));
		LogUtil.debug("getPw 》》》》" + gate1.getPw());

		// 进入登录页面
		if (gate1.getUsername() == null && gate1.getPw() == null) {
			return "main/m_login";
		}

		Gate gate = this.loginService.getGate(gate1);
		if (null == gate.getError()) {

			// 判断账号冻结
			if(gate.getDel() == 2) {
				// LogUtil.debug(">>>>>账号被冻结！");
				model.addAttribute("message", "3");
				return "main/m_login";
			}

//			data.put("message", "恭喜您，登录成功！");
			model.addAttribute("message", "恭喜您，登录成功！");
			// 登录信息
			model.addAttribute("loginfo", gate.getLoginfo());
			HttpSession session = request.getSession();

			User user = new User();
//			user.setSessionId((String) data.get("sessionId"));
			user.setErpId(gate.getOrd());

			session.setAttribute("user", user);
			session.setAttribute("gate", gate);

			String sessionId = request.getRequestedSessionId();
			String userName = gate.getUsername();

			LogUtil.debug("用户名："+gate.getUsername());
			LogUtil.debug("用户名1："+gate.getName());
			LogUtil.debug("登录信息："+gate.getLoginfo());

			Map<String, Map<String, String>> sessionIDMap = MemoryData.getSessionIdMap();
			// 存在user信息，将其信息移除
			if (sessionIDMap.containsKey(userName)
					&& !StringUtils.equals(sessionId, sessionIDMap.get(userName).get("sessionId"))) {
				sessionIDMap.remove(userName);
			}

			// 将user信息存入Map
			MemoryData.getSessionIdMap().put(userName, this.getUserInfo(gate, sessionId, request));

			LogUtil.debug("姓名"+gate.getName());
			LogUtil.debug("权限"+gate.getSorce2());

			LogUtil.debug("权限"+gate.getOrd());

			// 将登录者是否有审批权限存入session
			session.setAttribute("spRole", this.commonService.hasSpRole(OaUtil.getUId(session)));
			// 判断当前登录人员是否为公告人员
			session.setAttribute("isGG", OaUtil.containsRole("HT.GG.RY", OaUtil.getUId(session)));

			// 权限范围
			session.setAttribute("role", this.loginService.getUserRoles(OaUtil.getUId(session)));
			// 所在部门
			session.setAttribute("dept", this.loginService.queryUsrDept(OaUtil.getUId(session)));
			//LogUtil.debug("我的权限："+OaUtil.getRole(session).toString());
			model.addAttribute("gate", gate);

			return "contract/m_main";
		}
		else {

			model.addAttribute("message", gate.getError());
			return "main/m_login";
		}
	}

	private Map<String, String> getUserInfo(Gate gate, String sessionId, HttpServletRequest request) {

		// SessionIdMap信息
		Map<String, String> userInfo = new HashMap<String, String>();
		userInfo.put("sessionId", sessionId);
		userInfo.put("userName", gate.getUsername());
		userInfo.put("name", gate.getName());
		userInfo.put("lastDateTime", DateUtil.formatDateTime());
		userInfo.put("ip", WebUtil.getClientIpAddress(request));
//		LogUtil.debug("userInfo:" +JSON.toJSONString(userInfo));
//		LogUtil.debug("ip地址："+GeAddr.getInfo(userInfo.get("ip")));

//		gate.setLoginfo(GeAddr.getInfo(userInfo.get("ip")));
//		gate.setLoginfo(GeAddr.getIpInfo(userInfo.get("ip")));
//		// 新增登录信息
//		this.commonService.updateGateLoginfo(gate);
		
		return userInfo;
	}

	/**
	 * 返回首页
	 * 
	 * @return
	 */
	@RequestMapping(value = "backHome", method = RequestMethod.GET)
	public String backHome() {

		return "main/home";
	}

	/**
	 * 注销
	 * 
	 * @return
	 */
	@RequestMapping(value = "/logout")
	@ResponseBody
	public void logout() {

		LogUtil.debug("我退出了。。。。logout...");
		if (session != null) {
			session.removeAttribute("gate");
			session.removeAttribute("user");
			session.invalidate();
			LogUtil.debug("logout...........");

			Gate gate = (Gate) session.getAttribute("gate");
			LogUtil.debug("登录账号" + gate);
			if (gate != null) {

				LogUtil.debug("未注销的账号" + gate.getName());
			}
		}
	}

	/**
	 * <pre>
	 * 2019年4月19日 zhangl
	 * 	获取验证码
	 * </pre>
	 * 
	 * @param request
	 * @param response
	 */
	@RequestMapping(value = "/getCode", method = RequestMethod.GET)
	@ResponseBody
	public void getCode(HttpServletRequest request, HttpServletResponse response) {

		// 调用工具类生成的验证码和验证码图片
		Map<String, Object> codeMap = CodeUtil.generateCodeAndPic();

		// 将四位数字的验证码保存到Session中
		HttpSession session = request.getSession();
		session.setAttribute("code", codeMap.get("code").toString());

		// 禁止图片缓存
		response.setHeader("Pragma", "no-cache");
		response.setHeader("Cache-Control", "no-cache");
		response.setDateHeader("Expires", -1);
		response.setContentType("image/jpeg");

		// 将图片输出到Servlet输出流中
		ServletOutputStream outputStream;

		try {
			outputStream = response.getOutputStream();
			ImageIO.write((RenderedImage) codeMap.get("codePic"), "jpeg", outputStream);
			outputStream.close();
		}
		catch (IOException e) {
			e.printStackTrace();
		}
	}

	/**
	 * <pre>
	 * 2019年7月24日 zhangl
	 * 	查询登录用户
	 * </pre>
	 * 
	 * @return
	 */
	@RequestMapping(value = "/getUsers", method = RequestMethod.GET)
	public String getLoginUsers(Model model) {

		Map<String, Map<String, String>> sessionIDMap = MemoryData.getSessionIdMap();
		List<Map<String, String>> users = new ArrayList<Map<String, String>>();
		for (Map.Entry<String, Map<String, String>> entry : sessionIDMap.entrySet()) {
			LogUtil.debug("key = " + entry.getKey() + ", value = " + entry.getValue());
			users.add(entry.getValue());
		}

		model.addAttribute("users", users);
		return "main/users";
	}

	/**
	 * 更新登录信息
	 * @param jsonObject
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/updateLogInfo", method = RequestMethod.POST)
	public String updateLogInfo(HttpServletRequest request, @RequestBody JSONObject jsonObject) {
		try {
			String ipAddress = WebUtil.getClientIpAddress(request);
			Gate gate = new Gate();
			String bs = OaBs.bzDecode(jsonObject.getString("bs"));
			bs = bs.substring(4);
			gate.setOrd(Integer.valueOf(bs));
//			gate.setLoginfo(GeAddr.getIpInfo(ipAddress));
			LogUtil.debug("我的："+ JSON.toJSONString(gate));
			// 新增登录信息
//			this.commonService.updateGateLoginfo(gate);
			return "200";
		}
		catch (Exception e) {
			e.printStackTrace();
			LogUtil.debug("连接异常！");
			return "500";
		}
	}
}
