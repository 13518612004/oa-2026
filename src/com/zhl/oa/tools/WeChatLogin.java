/*
package com.zhl.oa.tools;

import org.apache.logging.log4j.core.util.JsonUtils;

import java.net.URLEncoder;

public class WeChatLogin {

  private static final String APP_ID = "YOUR_APP_ID";
  private static final String APP_SECRET = "YOUR_APP_SECRET";

  public static void main(String[] args) throws Exception {
    // 示例：生成登录二维码
    String ticket = getQRCodeTicket();
    String url = "https://mp.weixin.qq.com/cgi-bin/showqrcode?ticket=" + URLEncoder.encode(ticket, "UTF-8");
    System.out.println(url);

    // 示例：获取用户信息
    String code = "YOUR_LOGIN_CODE"; // 通过扫描二维码获取的临时登录凭证code
    String accessToken = getAccessToken();
    UserInfo userInfo = getUserInfo(accessToken, code);
    System.out.println(userInfo.toString());
  }

  */
/**
   * 获取登录二维码的ticket
   *//*

  private static String getQRCodeTicket() throws Exception {
    String url = "https://api.weixin.qq.com/cgi-bin/qrcode/create?access_token=" + getAccessToken();
    String postData = "{\"expire_seconds\": 600, \"action_name\": \"QR_STR_SCENE\", \"action_info\": {\"scene\": {\"scene_str\": \"login\"}}}";
    String responseData = HttpUtils.post(url, postData);
    return JsonUtils.getString(responseData, "ticket");
  }

  */
/**
   * 获取访问令牌access_token
   *//*

  private static String getAccessToken() throws Exception {
    String url = "https://api.weixin.qq.com/cgi-bin/token?grant_type=client_credential&appid=" + APP_ID + "&secret=" + APP_SECRET;
    String responseData = HttpUtils.get(url);
    return JsonUtils.getString(responseData, "access_token");
  }

  */
/**
   * 获取用户信息
   *//*

  private static UserInfo getUserInfo(String accessToken, String code) throws Exception {
    String url = "https://api.weixin.qq.com/sns/jscode2session?appid=" + APP_ID + "&secret=" + APP_SECRET + "&js_code=" + code + "&grant_type=authorization_code";
    String responseData = HttpUtils.get(url);
  }
}
*/
