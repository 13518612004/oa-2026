package com.zhl.oa.tools;

import com.google.gson.Gson;
import org.apache.commons.httpclient.HttpClient;
import org.apache.commons.httpclient.methods.GetMethod;
import org.apache.http.HttpStatus;

import java.io.IOException;
import java.util.HashMap;

/**
 * 调用第三方接口
 */
public class SiteTrans {

  public static String getAddrAndIp(String ip) {
    HttpClient client = new HttpClient();
    GetMethod method = null;
    String result = "";

//    method = new GetMethod("http://localhost:8888/address?ip="+ip);
    method = new GetMethod("https://www.ipshudi.com/"+ip+".htm");
//    method.setParams("ip", "192.168.0.2");
    try {
      client.executeMethod(method);
      // 相应成功
      if (method.getStatusCode() == HttpStatus.SC_OK) {
        // 调用返回结果
        result = method.getResponseBodyAsString();
      }
      else {
        // 不成功组装结果
        HashMap<String, Object> map = new HashMap<>();
        Gson gson = new Gson();
        map.put("addr", "无数据");
        map.put("ip", ip);
        result = gson.toJson(map);
      }
    } catch (IOException e) {
      e.printStackTrace();
    }
    return result;
  }

  public static void main(String[] args) {
    String addrAndIp = getAddrAndIp("223.104.195.132");
//    String addrAndIp = getAddrAndIp("39.144.211.212");
    System.out.println(addrAndIp);
  }
}
