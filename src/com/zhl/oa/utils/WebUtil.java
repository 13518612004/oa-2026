/**
 * 
 */
package com.zhl.oa.utils;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

/**
 * web常用
 * @author zhangl 2019-04-02
 *
 */
public class WebUtil {

	/***
	 * 获取客户端ip地址(可以穿透代理)
	 * 
	 * @param request
	 * @return
	 */
	public static String getClientIpAddress(HttpServletRequest request) {
		String ips ="";
		for (String header : HEADERS_TO_TRY) {
			String ip = request.getHeader(header);
			LogUtil.debug("外ip>>>>>"+ip);
			if (ip != null && ip.length() != 0 && !"unknown".equalsIgnoreCase(ip)) {
				//return ip;
				LogUtil.debug("内ip>>>>>"+ip);
			}
		}
		LogUtil.debug("ips>>>>>"+ips);
		return request.getRemoteAddr();
	}

	private static final String[] HEADERS_TO_TRY = { 
      "X-Forwarded-For",
      "Proxy-Client-IP",
      "WL-Proxy-Client-IP",
      "HTTP_X_FORWARDED_FOR",
      "HTTP_X_FORWARDED",
      "HTTP_X_CLUSTER_CLIENT_IP",
      "HTTP_CLIENT_IP",
      "HTTP_FORWARDED_FOR",
      "HTTP_FORWARDED",
      "HTTP_VIA",
      "REMOTE_ADDR",
      "X-Real-IP"};
	
	public static List<Map<String, Object>> userList = new ArrayList<Map<String,Object>>();
	
	public static void main(String[] args) {

		Map<String, String> map = new HashMap<String, String>();
		map.put("1", "one");
		map.put("2", "tow");
		map.put("3", "three");
		System.out.println(map.keySet().size());
	}
}
