package com.zhl.oa.tools;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.util.EntityUtils;

import java.io.IOException;

public class Pachong2 {

  static void getIp(String ip) throws IOException {
    HttpClient client = new DefaultHttpClient();//new 一个容器（HttpClient模拟浏览器）
    HttpResponse httpResponse = null;
    String path ="https://qifu-api.baidubce.com/ip/geo/v1/district?ip="+ip;//目标网址
    HttpGet httpget = new HttpGet(path);//new 一个Get请求
    httpResponse = client.execute(httpget);//执行请求
    HttpEntity entity = httpResponse.getEntity();//获取返回实体
    String html = EntityUtils.toString(entity, "gb2312");//转化成字符串
    System.out.println(html);
    JSONObject jsonObject = JSON.parseObject(html);
    JSONObject data = jsonObject.getJSONObject("data");
    System.out.println(String.format("Ip：%s 国家：%s 省份:%s 地市：%s 区县：%s 运营商：%s", jsonObject.getString("ip"), data.getString("country"), data.getString("prov"), data.getString("city"), data.getString("district"), data.getString("isp")));
  }

  public static void main(String[] args) throws IOException {

//    getIp("49.7.4.30");
//    getIp("49.89.1.151");

//    getIp("112.38.101.19");
//    getIp("222.174.183.166");
    getIp("103.152.112.133");
//    getIp("49.7.4.30");
  }
}
