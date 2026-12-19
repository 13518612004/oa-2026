package com.zhl.interceptor;

import com.zhl.oa.model.Gate;
import com.zhl.oa.utils.DateUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.MemoryData;
import org.apache.commons.lang3.StringUtils;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.PrintWriter;
import java.util.Map;

/**
 * 登录拦截器
 *
 * @author Administrator
 */
public class SecurityInterceptor implements HandlerInterceptor {

	private static final String LOGIN_URL = "/oa/index.jsp";
	private static final String M_LOGIN_URL = "/oa/m";
	
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object object) throws Exception {
		
		LogUtil.debug(">>>>>>>>>>>>>> SecurityInterceptor");
		LogUtil.debug("验证是否登录");
		String url = request.getRequestURI();
		LogUtil.debug("登录地址："+url);

		HttpSession session = request.getSession(true);
		
		Object obj = session.getAttribute("gate");		
		if (null == obj || "".equals(obj.toString())) {
			LogUtil.debug("登录用户不存在！！！！！");
			//url.contains("dd") ? response.sendRedirect(M_LOGIN_URL) : response.sendRedirect(LOGIN_URL);
			
			if (url.contains("mbl")) {
				 response.sendRedirect(M_LOGIN_URL);
			}
			else {
				response.sendRedirect(LOGIN_URL);
			}
			return false;
		}
		
		Gate gate = ((Gate)obj);
		String sessionId = request.getRequestedSessionId();
		String user = gate.getUsername();
		
		Map<String, Map<String, String>> sessionIdMap = MemoryData.getSessionIdMap();
		
		// 设置最后操作时间
		Map<String, String> userInfo = sessionIdMap.get(user);
		
		if (userInfo != null) {
			
			userInfo.put("lastDateTime", DateUtil.formatDateTime());
			userInfo.put("url", url);
			sessionIdMap.put(user, userInfo);
		}
		
		// 存在user信息，将其信息移除
		if (sessionIdMap.get(user) == null || !StringUtils.equals(sessionId, sessionIdMap.get(user).get("sessionId"))) {
						
			String str = "<script language='javascript'>alert('您的账号在其它地方登录！请注意安全！');"
					+ "window.top.location.href='"
					+ LOGIN_URL
					+ "';</script>";
			response.setContentType("text/html;charset=UTF-8");// 解决中文乱码
			PrintWriter writer = response.getWriter();
			writer.write(str);
			writer.flush();
			
			LogUtil.debug("用户已经在其它地方登录！！！！！");
//			sessionIdMap.put("data.message", "4");
//			response.sendRedirect(LOGIN_URL);
			return false; 
		} 
		
//		LogUtil.debug("当前登录用户："+((Gate)obj).getUsername());

		for(String key : sessionIdMap.keySet()) {
			Map<String, String> value = sessionIdMap.get(key);
			LogUtil.debug(key+":"+value);
		}

		/*Map ParameterMap =  request.getParameterMap();
		Map reqMap = new HashMap();
		Set<Map.Entry<String,String[]>> entry = ParameterMap.entrySet();
		Iterator<Map.Entry<String,String[]>> it = entry.iterator();
		while (it.hasNext()){
			Map.Entry<String,String[]>  me = it.next();
			String key = me.getKey();
			String value = me.getValue()[0];
			reqMap.put(key,value);
		}
		JSONObject queryString = JSONObject.fromObject(reqMap);//toJson(reqMap);
		System.out.println(queryString);*/

		return true;
	}
	
	@Override
	public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object object, Exception exception) {
		// TODO Auto-generated method stub
		System.out.println("afterCompletion>>>>>>>");
	}

	@Override
	public void postHandle(HttpServletRequest request, HttpServletResponse response, Object object, ModelAndView modelAndView) {
		// TODO Auto-generated method stub
		System.out.println("postHandle>>>>>>>");
	}
}