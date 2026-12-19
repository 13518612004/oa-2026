package com.zhl.oa.utils;

import javax.servlet.http.HttpServletRequest;

public class IpUtil {

  /**
   * 获取用户的真实IP地址，不使用request.getRemoteAddr()的原因是有可能用户使用了代理软件方式避免真实IP地址，
   * 可是，如果通过了多级反向代理，X-Forwarded-For的值不止一个，而是一串IP值
   *
   * @param request
   * @return ip
   */
  public static String getIpAddr(HttpServletRequest request) {

    String ip = request.getHeader("x-forwarded-for");
    LogUtil.debug("kk x-forwarded-for ip:" + ip);
    if (ip != null && ip.length() != 0 && !"unknown".equalsIgnoreCase(ip)) {
      // 多次反向代理后会有多个ip值，第一个ip才是真实ip
      if (ip.indexOf(",") != -1) {
        ip = ip.split(",")[0];
      }
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getHeader("Proxy-Client-IP");
      LogUtil.debug("Proxy-Client-IP ip:" + ip);
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getHeader("Proxy-Client-IP");
      LogUtil.debug("Proxy-Client-IP ip:" + ip);
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getHeader("WL-Proxy-Client-IP");
      LogUtil.debug("WL-Proxy-Client-IP ip:" + ip);
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getHeader("HTTP_CLIENT_IP");
      LogUtil.debug("HTTP_CLIENT_IP ip:" + ip);
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getHeader("HTTP_CLIENT_IP");
      LogUtil.debug("HTTP_CLIENT_IP ip:" + ip);
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getHeader("HTTP_X_FORWARDED_FOR");
      LogUtil.debug("HTTP_X_FORWARDED_FOR ip:" + ip);
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getHeader("X-Real-IP");
      LogUtil.debug("X-Real-IP ip:" + ip);
    }

    if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {

      ip = request.getRemoteAddr();
      LogUtil.debug("getRemoteAddr ip:" + ip);
    }

    LogUtil.debug("获取客户端ip："+ ip);
    return ip;
  }
}
