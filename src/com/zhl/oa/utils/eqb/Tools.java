package com.zhl.oa.utils.eqb;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import com.zhl.oa.utils.PropUtil;
import org.apache.commons.codec.binary.Base64;

import java.io.*;
import java.net.URL;
import java.nio.channels.Channels;
import java.nio.channels.ReadableByteChannel;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

public class Tools {

  /***
   * 计算文件的Content-MD5
   * @param filePath 文件路径
   * @return
   */
  public static String getFileContentMD5(String filePath) {
    // 获取文件MD5的二进制数组（128位）
    byte[] bytes = getFileMD5Bytes128(filePath);
    // 对文件MD5的二进制数组进行base64编码
    return new String(Base64.encodeBase64(bytes));
  }

  /***
   * 获取文件MD5-二进制数组（128位）
   *
   * @param filePath
   * @return
   * @throws IOException
   */
  public static byte[] getFileMD5Bytes128(String filePath) {
    FileInputStream fis = null;
    byte[] md5Bytes = null;
    try {
      File file = new File(filePath);
      fis = new FileInputStream(file);
      MessageDigest md5 = MessageDigest.getInstance("MD5");
      byte[] buffer = new byte[1024];
      int length = -1;
      while ((length = fis.read(buffer, 0, 1024)) != -1) {
        md5.update(buffer, 0, length);
      }
      md5Bytes = md5.digest();
      fis.close();
    } catch (FileNotFoundException e) {
      System.out.println(e.getMessage());
      e.printStackTrace();
    } catch (NoSuchAlgorithmException e) {
      System.out.println(e.getMessage());
      e.printStackTrace();
    } catch (IOException e) {
      System.out.println(e.getMessage());
      e.printStackTrace();
    }
    return md5Bytes;
  }

  /**
   * 读取文件名称、大小
   * @return
   * @param contractNo 合同号
   */
  public static Map<String, Object> readFile(String filepath, String contractNo) {
//    String filePath = "E:\\workspace\\ideal_workspace\\sdsdsd\\pro\\Eqianbao\\output2.docx";
    String filePath = filepath + contractNo + ".docx";
    File file = new File(filePath);

    String fileName = file.getName();
    long fileSize = file.length();

//    double fileSizeMB = (double) fileSize / (1024 * 1024);

    System.out.println("File Name: " + fileName);
    System.out.println("File Size (in bytes): " + fileSize);
//    System.out.println("File Size (in MB): " + fileSizeMB);

    Map<String, Object> map = new HashMap<>();
    map.put("fileName", fileName);
    map.put("fileSize", fileSize);
    map.put("filePath", filePath);
    return map;
  }

  /**
   * 查询上传文件状态
   * @param host
   * @param fileId
   * @param appId
   * @param appKey
   * @return
   */
  public static JSONObject queryFile(String host, String fileId, String appId, String appKey) {
    String getUrl = "/v3/files/" + fileId;
    String getAllUrl = host + getUrl;

    // GET请求时ContentMD5为""
    String contentMD5 = "";

    // 构建待签名字符串
    String method = "GET";
    String accept = "*/*";
    String contentType = "application/json; charset=UTF-8";
    String url = getUrl;
    String date = "";
    String headers = "";

    StringBuffer sb = new StringBuffer();
    sb.append(method).append("\n").append(accept).append("\n").append(contentMD5).append("\n")
            .append(contentType).append("\n").append(date).append("\n");
    if ("".equals(headers)) {
      sb.append(headers).append(url);
    } else {
      sb.append(headers).append("\n").append(url);
    }

    // 构建参与请求签名计算的明文
    String plaintext = sb.toString();
    // 计算请求签名值
    String reqSignature = null;
    try {
      reqSignature = SendRequest.doSignatureBase64(plaintext, appKey);
    } catch (Exception e) {
      throw new RuntimeException(e);
    }
    System.out.println("计算请求签名值：" + reqSignature);

    // 构建请求头
    LinkedHashMap<String, String> header = new LinkedHashMap<String, String>();
    header.put("X-Tsign-Open-App-Id", appId);
    header.put("X-Tsign-Open-Auth-Mode", "Signature");
    header.put("X-Tsign-Open-Ca-Timestamp", String.valueOf(System.currentTimeMillis()));
    header.put("Accept", accept);
    header.put("Content-Type", contentType);
    header.put("X-Tsign-Open-Ca-Signature", reqSignature);
    header.put("Content-MD5", "");

    HashMap<String, Object> query = new HashMap<String, Object>();
    // query.put("orgIDCardNum", "9100*****0004");
    // query.put("orgIDCardType", "CRED_ORG_USCC");

    // 发送POST请求
    String result = null;
    try {
      result = HTTPHelper.sendGet(getAllUrl, query, header, "UTF-8");
    } catch (Exception e) {
      throw new RuntimeException(e);
    }
    JSONObject resultObj = JSONObject.parseObject(result);
    LogUtil.debug("查询上传文件--请求返回信息： " + resultObj.toString());
    return resultObj;
  }

  /**
   * 下载签署文件
   * @param fileUrl
   * @param fileName
   */
  public static void writeToFile(String fileUrl, String fileName) {
    try {
      URL url = new URL(fileUrl);
//      String targetFilePath = "C:\\Users\\username\\Desktop\\example.pdf";
      String targetFilePath = PropUtil.getString("eqb.contract.path") + OaUtil.getContractNoYear(fileName) + "\\"+ fileName;
      downloadPdfFromUrl(url, targetFilePath);
      System.out.println("PDF file downloaded successfully to " + targetFilePath);
    } catch (IOException e) {
      e.printStackTrace();
    }
  }

  /**
   * 下载文件
   * @param url
   * @param targetFilePath
   * @throws IOException
   */
  public static void downloadPdfFromUrl(URL url, String targetFilePath) throws IOException {
    ReadableByteChannel rbc = Channels.newChannel(url.openStream());
    FileOutputStream fos = new FileOutputStream(targetFilePath);
    fos.getChannel().transferFrom(rbc, 0, Long.MAX_VALUE);
    fos.close();
    rbc.close();
  }
}
