package com.zhl.oa.utils;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.util.EntityUtils;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/**
 * 分析IP地址
 */
public class GeAddr {

  public static String getInfo(String ip) {

    Map<String, String> map = new HashMap<>();

    LogUtil.debug("登录ip："+ip);
    if (ip.contains("192.168.") || ip.contains("127.0.") || ip.contains("0:0:0:")) {
      map.put("ip", ip);
      map.put("isp", "内网");
      map.put("addr", "公司本部");
      map.put("log", DateUtil.formatDateTime());
      return JSON.toJSONString(map);
    }

    try {
      // 创建一个容器（HttpClient模拟浏览器）
      HttpClient client = new DefaultHttpClient();
      HttpResponse httpResponse = null;
      // 目标网址
      String path = "https://qifu-api.baidubce.com/ip/geo/v1/district?ip="+ip;
      // 创建get请求
      HttpGet httpGet = new HttpGet(path);

      // 执行请求
      httpResponse = client.execute(httpGet);

      // 获取返回实体
      HttpEntity entity = httpResponse.getEntity();
      // 转化成字符串
      String html = EntityUtils.toString(entity, "gb2312");
      LogUtil.debug("获取的html："+html);
      JSONObject jsonObject = JSON.parseObject(html);
      JSONObject data = jsonObject.getJSONObject("data");

      String addr = data.getString("country") + " " + data.getString("prov") + " " + data.getString("city") + " " + data.getString("district");

      map.put("ip", jsonObject.getString("ip"));
      map.put("isp", data.getString("isp"));
      map.put("addr", addr);
      map.put("log", DateUtil.formatDateTime());
      String a = JSON.toJSONString(map);
      System.out.println(a);
      System.out.println(JSON.parseObject(a));
    } catch (IOException e) {
      e.printStackTrace();
    }
    return JSON.toJSONString(map);
  }

  public static String getIpInfo(String ip) throws IOException {

    // 模拟浏览器容器
    HttpClient client = new DefaultHttpClient();
    HttpResponse httpResponse = null;
    // 目标网址
//    String path = "http://192.168.0.4:8090/api/getIpInfo?ip="+ip;
 String path = PropUtil.getString("api.host")+ip;
    LogUtil.debug("哈哈Ip："+path);
    // 创建get请求
    HttpGet httpGet = new HttpGet(path);
    String ipInfo = "";
//    try {
      // 执行请求
      httpResponse = client.execute(httpGet);
      // 获取返回实体
      HttpEntity entity = httpResponse.getEntity();
      // 转化为字符串
      ipInfo = EntityUtils.toString(entity, "utf-8");
      LogUtil.debug("ipInfo："+ipInfo);
//    } catch (IOException e) {
//      e.printStackTrace();
//    }

    System.out.println("001哈哈");
    return ipInfo;
  }

  public static void main(String[] args) throws IOException {
//    getIpInfo("103.152.112.133");
    getIpInfo("58.57.62.115");
//    String a = "{ip=223.104.195.177, isp=中国移动, addr=中国 山东省 临沂市 }";
//    JSONObject jsonObject = JSON.parseObject(a);
//    System.out.println(jsonObject.getString("ip"));
  }
}
