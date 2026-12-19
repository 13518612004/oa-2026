
// ~ Package Declaration
// ==================================================

package com.zhl.interceptor;

import com.zhl.oa.model.Gate;
import com.zhl.oa.model.SdVisit;
import com.zhl.oa.service.impl.CommonServiceImpl;
import com.zhl.oa.utils.DateUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.WebUtil;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

// ~ Comments
// ==================================================

/**
 * SessionFilter.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月8日 张龙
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
public class SessionFilter implements Filter {

	// ~ Static Fields
	// ==================================================
	
	private static final String M_LOGIN_URL = "/oa/m";

	// ~ Fields
	// ==================================================

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

	/*
	 * 2019年7月8日 zhangl
	 * 
	 * @see javax.servlet.Filter#init(javax.servlet.FilterConfig)
	 */
	@Override
	public void init(FilterConfig filterConfig) {

		// TODO Auto-generated method stub

	}

	/*
	 * 2019年7月8日 zhangl
	 * 
	 * @see javax.servlet.Filter#doFilter(javax.servlet.ServletRequest, javax.servlet.ServletResponse,
	 * javax.servlet.FilterChain)
	 */
	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
		throws IOException, ServletException {
		LogUtil.debug(">>>>>>>>>>>>>> SessionFilter:>>"+ DateUtil.formatDateTime());

		// TODO Auto-generated method stub
		HttpServletRequest httpRequest = (HttpServletRequest) request;
		HttpServletResponse httpResponse = (HttpServletResponse) response;
		String loginUrl = httpRequest.getContextPath() + "/erpLogin";
		
		String url = httpRequest.getRequestURI();
//		LogUtil.debug("URL>>>>"+url);
		LogUtil.debug("我的URL>>>>"+httpRequest.getRequestURL());

		HttpSession session = httpRequest.getSession();
//		LogUtil.debug("我的登录id>>>>"+ OaUtil.getUId(session));

//		// 手机端登录返回手机登录页面
//		if (url.contains("mbl") && httpRequest.getSession(false) == null) {
//			httpResponse.sendRedirect(M_LOGIN_URL);
//		}

		LogUtil.debug("httpRequest.getSession>>>"+ httpRequest.getSession().getAttribute("gate"));
		LogUtil.debug("sessionId:"+httpRequest.getSession().getId());

    CommonServiceImpl commonService = new CommonServiceImpl();
    SdVisit visit = new SdVisit();
    visit.setUri(url);
    visit.setSessionId(httpRequest.getSession().getId());
    visit.setVisitDate(DateUtil.formatDateTimes());
    Object obj = session.getAttribute("gate");
    if (obj != null) {
      Gate gate = (Gate) obj;
      visit.setUsername(gate.getUsername());
      visit.setName(gate.getName());
      LogUtil.debug("打印gate："+gate.toString());
      LogUtil.debug("新增访问准备。。。。");

			visit.setIp(WebUtil.getClientIpAddress(httpRequest));
//      commonService.recordDoFilter(visit);
//      RecortVisitImpl vi = new RecortVisitImpl();
//      vi.recordVist(visit);
    }
    else {
      LogUtil.debug("没有登录信息！");
    }
//    commonService.recordDoFilter(httpRequest.getSession().getId());



		// =4:oa；=5：oa/m
		if (!(url.contains("erpLogin") || (url.length() == 4) || (url.length() == 5)) && httpRequest.getSession(false) == null) {//erpLogin是我的登录页的路径
			String str = "<script language='javascript'>alert('会话过期,请重新登录');"
					+ "window.top.location.href='"
					+ loginUrl
					+ "';</script>";
			httpResponse.setContentType("text/html;charset=UTF-8");// 解决中文乱码
			PrintWriter writer = httpResponse.getWriter();
			writer.write(str);
			writer.flush();

			LogUtil.debug(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>系统超时信息："+str);
			return;
		}
		chain.doFilter(httpRequest, httpResponse);
	}

	/*
	 * 2019年7月8日 zhangl
	 * 
	 * @see javax.servlet.Filter#destroy()
	 */
	@Override
	public void destroy() {

		// TODO Auto-generated method stub
		LogUtil.debug(">>>>>>>>>>> 超时啦超时啦！！！");

	}

}
