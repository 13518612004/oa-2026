package com.zhl.oa.utils.eqb;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.SdContractListCustom;
import com.zhl.oa.utils.CodeUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import com.zhl.oa.utils.PropUtil;
import org.apache.commons.codec.binary.Base64;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.io.*;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.nio.file.Files;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.text.MessageFormat;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

public class SendRequest {

  // 应用ID
  private static String appId = PropUtil.getString("eqb.appId");
  // 应用密钥
  private static String appKey = PropUtil.getString("eqb.appKey");
  // e签宝接口调用域名（模拟环境）
  private static String host = PropUtil.getString("eqb.host");


//  private static String appId = "7438987525";
//  private static String appKey = "e23769b3f01fd89d857034cc5b59f5cb";
  // e签宝接口调用域名（模拟环境）
//  private static String host = "https://smlopenapi.esign.cn";

  private final static String POST = "POST";
  private final static String GET = "GET";

  public static void main(String[] args) {
    /*// 应用ID
    String appId = "7438987525";
    // 应用密钥
    String appKey = "e23769b3f01fd89d857034cc5b59f5cb";
    // e签宝接口调用域名（模拟环境）
    String host = "https://smlopenapi.esign.cn";*/
    // e签宝接口调用域名（正式环境）
//  String host = "https://openapi.esign.cn";

    // 1、请求签名鉴权-POST请求获取文件id和上传地址
//    testPost(appId, appKey, host, "20231205001", "2024-02");

    // 请求签名鉴权-GET请求
//  String signFlowId = "e622498****ebf72d57dbb";
//  testGet(appId, appKey, host, signFlowId);

    // 读取文件信息
//    Map<String, Object> fileInfo = Tools.readFile();
//    System.out.println("文件信息："+ JSON.toJSONString(fileInfo));
//    System.out.println(Tools.getFileContentMD5((String) fileInfo.get("filePath")));

    // 上传文件
//    testPut("https://esignoss.esign.cn/1111564182/8e5235ac-fd1d-4af6-b891-81d70f34d110/output2.docx?Expires=1705825495&OSSAccessKeyId=STS.NTA34XP7pBZGdp7Z6Wwst2bor&Signature=GkkC4YxVAv3Dhlsc6T%2FIg4Sf2Ig%3D&callback-var=eyJ4OmZpbGVfa2V5IjoiJDhkYzhmZDliLTBiZjAtNDQ4ZS1hMTI2LTg0NDVmMmZmNjVjMCQyNzgwNTQyNDQifQ%3D%3D%0A&callback=eyJjYWxsYmFja1VybCI6Imh0dHA6Ly9zbWx0YXBpLnRzaWduLmNuL2FueWRvb3IvZmlsZS1zeXN0ZW0vY2FsbGJhY2svYWxpb3NzIiwiY2FsbGJhY2tCb2R5IjogIntcIm1pbWVUeXBlXCI6JHttaW1lVHlwZX0sXCJzaXplXCI6ICR7c2l6ZX0sXCJidWNrZXRcIjogJHtidWNrZXR9LFwib2JqZWN0XCI6ICR7b2JqZWN0fSxcImV0YWdcIjogJHtldGFnfSxcImZpbGVfa2V5XCI6JHt4OmZpbGVfa2V5fX0iLCJjYWxsYmFja0JvZHlUeXBlIjogImFwcGxpY2F0aW9uL2pzb24ifQ%3D%3D%0A&security-token=CAIS%2BAF1q6Ft5B2yfSjIr5f0eI7svehR9ZisZlaGvjYCe%2FxY3afEkDz2IHtKdXRvBu8Xs%2F4wnmxX7f4YlqB6T55OSAmcNZEoaCzKQLn4MeT7oMWQweEurv%2FMQBqyaXPS2MvVfJ%2BOLrf0ceusbFbpjzJ6xaCAGxypQ12iN%2B%2Fm6%2FNgdc9FHHPPD1x8CcxROxFppeIDKHLVLozNCBPxhXfKB0ca0WgVy0EHsPnvm5DNs0uH1AKjkbRM9r6ceMb0M5NeW75kSMqw0eBMca7M7TVd8RAi9t0t1%2FIVpGiY4YDAWQYLv0rda7DOltFiMkpla7MmXqlft%2BhzcgeQY0pc%2FRqAARn9KEqGukjfHLLTG7NpW6NeDm%2BdeB3NmEoF7UGY6XdslCsNgYuoCoqZd6q7qOdK%2FJ8zWpojV33TaLPYL2rbOShIEIhuSOXefdCDKcTC%2FaLCbib1RnH8ibzOAlgWaUcoCRF5PcqY5wMvjjd%2Fe654Y%2BB7cGt7TDlEh3qgvYTQucpFIAA%3D");
    // 查询上传状态
//    Tools.queryFile(host, "23d8af31cf1542d4a8ef2ee33a1fbc16", appId, appKey);

/*    for (int i = 0; i < 10; i++) {

      try {
        System.out.println("打印作业执行 " + (i + 1) + " 次");
        TimeUnit.SECONDS.sleep(2); // 暂停5秒
      } catch (InterruptedException e) {
        throw new RuntimeException(e);
      }
    }
    System.out.println("打印作业已停止。");*/

//    testQuerySignGet(host, appKey, appId, "4260a26a3c844acf9de9b8b99d44a977");
//    testQuerySignGet(host, appKey, appId, "2a998ac08acd40018dd56382303f562d");
//    testQuerySignGet(host, appKey, appId, "c1f3a76efe654d3cbb89789f950bdcb5");

    // 测试撤销
//    signRevokePost(host, appKey, appId, "62ed25e3b9e34b89bd02fda19e5d53a6", "需变更合同内容");
    // 查询签署进度
//    testQuerySignGet(host, appKey, appId, "c7627a38622b40c7af46bbf8c921a473");

//    JSONObject urlData = testGetDownload(appId, appKey, host, "bf7b2f25f80d4405a2f06cc8f73edde6");
/*    JSONObject urlData = testGetDownload("f0d319e5bf7c46f4bf717f90255cc4a5");
    if (urlData.getInteger("code") == CodeUtil.ZERO) {
      JSONObject data1 = urlData.getJSONObject("data");
      JSONArray data2 = data1.getJSONArray("files");
      JSONObject fileData = (JSONObject) data2.get(0);
      Tools.writeToFile(fileData.getString("downloadUrl"), fileData.getString("fileName"));
      System.out.println("下载完成！");
    }
    else {
      LogUtil.error("查无资料！");
    }*/

    JSONObject jsonObject = querySignUrl("e45f84cff81c42e9bf33274422c02347", "17862298056");
    LogUtil.debug(jsonObject);

//    revokeSign("52bceef001f0446ba46f3eeedb1c331b", "客户信息错误");
  }

  /**
   * 查询签署流程的签署状态
   * @param signFlowId 签署流程id
   * @return
   */
  public static JSONObject querySignStatus(String signFlowId) {
    return testQuerySignGet(host, appKey, appId, signFlowId);
  }

  /**
   * 发送签署
   *
   * @param contract
   * @return
   */
  public static JSONObject sendSign(SdContractListCustom contract) {
    JSONObject message = new JSONObject();
    // 1、请求签名鉴权-POST请求获取文件id和上传地址
    JSONObject jsonFileInfo = testPost(appId, appKey, host, contract.getContractNo(), contract.getYearMonth());


    // {"code":0,"data":{"fileUploadUrl":"https://esignoss.esign.cn/1111564182/b8419f0e-54e9-4eb3-85f2-6ea557368bcf/output2.docx?Expires=1708836371&OSSAccessKeyId=STS.NTm6igW9aBXUvb5jsZu3tFTBf&Signature=GhQLwv3q3R1syLnNXwuR3s%2FYAWY%3D&callback-var=eyJ4OmZpbGVfa2V5IjoiJDA3YWVjZDdmLTRhMTUtNDBlOC1hOGU1LWVmNDVhZDNmMzVlNSQyNTY4MjY2MzQwIn0%3D%0A&callback=eyJjYWxsYmFja1VybCI6Imh0dHA6Ly9zbWx0YXBpLnRzaWduLmNuL2FueWRvb3IvZmlsZS1zeXN0ZW0vY2FsbGJhY2svYWxpb3NzIiwiY2FsbGJhY2tCb2R5IjogIntcIm1pbWVUeXBlXCI6JHttaW1lVHlwZX0sXCJzaXplXCI6ICR7c2l6ZX0sXCJidWNrZXRcIjogJHtidWNrZXR9LFwib2JqZWN0XCI6ICR7b2JqZWN0fSxcImV0YWdcIjogJHtldGFnfSxcImZpbGVfa2V5XCI6JHt4OmZpbGVfa2V5fX0iLCJjYWxsYmFja0JvZHlUeXBlIjogImFwcGxpY2F0aW9uL2pzb24ifQ%3D%3D%0A&security-token=CAIS%2BAF1q6Ft5B2yfSjIr5fYfdPTuuZA9Zq%2BdESEjnMPebxYqZHphDz2IHtKdXRvBu8Xs%2F4wnmxX7f4YlqB6T55OSAmcNZEoJgvAbLb4MeT7oMWQweEurv%2FMQBqyaXPS2MvVfJ%2BOLrf0ceusbFbpjzJ6xaCAGxypQ12iN%2B%2Fm6%2FNgdc9FHHPPD1x8CcxROxFppeIDKHLVLozNCBPxhXfKB0ca0WgVy0EHsPnvm5DNs0uH1AKjkbRM9r6ceMb0M5NeW75kSMqw0eBMca7M7TVd8RAi9t0t1%2FIVpGiY4YDAWQYLv0rda7DOltFiMkpla7MmXqlft%2BhzcgeQY0pc%2FRqAAYleJI7IEZljSjOcvCh4kb%2B56LT7%2BbQeloWSoSQlko4jtZKOCnkrKALG63G2QCaDyDfpF9rB0TqJkjVU7MakJDUF72iwZHtI9MJPAoWu%2F0KcInLHxBu8YsUAWGBw0iaTOuHYokzkcsmbIQOysCv6QhuhrhoCpbVVueOf26XN%2Bzy4IAA%3D","fileId":"3c8d00a7d5b34824b7138451a6eb9e18"},"message":"成功"}
    // 若连接成功，则获取文件id和上传地址
    if (jsonFileInfo.getInteger("code") == 0) {
      LogUtil.debug("1》》》》》》获取上传地址完成。");
      JSONObject data = jsonFileInfo.getJSONObject("data");
      LogUtil.debug("上传路径：" + data.getString("fileUploadUrl"));
      String fileId = data.getString("fileId");
      LogUtil.debug("文件id：" + fileId);

      testPut(data.getString("fileUploadUrl"), contract.getContractNo());
      LogUtil.debug("2》》》》》》文件上传完成。");

      // 查询上传状态

      // 当返回的文件状态status值为 2 或 5 时，此文件才可以被应用到签署流程中。
      int fileStatus = 0;
      // 请求次数
      int count = 1;
      while (fileStatus != 5) {
        if (count == 10) {
          message.put("code", 1);
          message.put("data", "文件状态为："+fileStatus);
          LogUtil.debug("跳出循环。。。。。。。。。。。。。。。。。。。。。");
          break; // 跳出循环
        }
        try {
          TimeUnit.SECONDS.sleep(2);
          LogUtil.debug("查询请求次数："+ count);
        } catch (InterruptedException e) {
          throw new RuntimeException(e);
        }
        // 查询上传文件是否转化完毕
        JSONObject updateFileStatus = Tools.queryFile(host, fileId, appId, appKey);
        fileStatus = updateFileStatus.getJSONObject("data").getInteger("fileStatus");
        LogUtil.debug("3、》》》》》》文件转化状态为："+fileStatus);
        if (fileStatus == 5) {

          // 查询关键字位置
          JSONObject keywordPositions = queryKeywordPositions(data.getString("fileId"));
          LogUtil.debug("关键字位置:"+keywordPositions.toJSONString());
          if (keywordPositions.getInteger("code") != CodeUtil.ZERO) {
            message.put("code", CodeUtil.ONE);
            message.put("data", "获取签署位置异常！");
            return message;
          }

          // 提交签署
          String[] lxrxx = contract.getLxrxx().split("-");
//          JSONObject siginObject = testSignPost(host, appId, appKey, fileId, contract.getContractNo(), keywordPositions, "张龙", "17862298056", 0);
          JSONObject siginObject = testSignPost(host, appId, appKey, fileId, contract.getContractNo(), keywordPositions, contract.getCompanyName(), lxrxx[0], lxrxx[1], contract.getSignType());
//          JSONObject siginObject = testSignPost(host, appId, appKey, fileId, contract.getContractNo(), "秦昌龙", "19953824198", 3);
          // 获取签署状态
          if (siginObject.getInteger("code") == 0) {
            message.put("code", CodeUtil.ZERO);
            String signFlowId = siginObject.getJSONObject("data").getString("signFlowId");
            message.put("signFlowId", signFlowId);
            LogUtil.debug("4、》》》》》》文件上传完毕");
            // 查询签署状态(签署文件id)
            JSONObject querySign = testQuerySignGet(host, appKey, appId, signFlowId);
            JSONObject signData = querySign.getJSONObject("data");
            message.put("signRemark", signData.getString("signFlowDescription"));
            message.put("signStatus", signData.getString("signFlowStatus"));
            message.put("startTime", signData.getString("signFlowStartTime"));
            message.put("finishTime", signData.getString("signFlowFinishTime"));
          }
          else {
            message.put("code", siginObject.getInteger("code"));
            message.put("data", siginObject.getString("message"));
          }
        }
        count++;
      }
    }
    else {
      message.put("code", CodeUtil.ONE);
      message.put("data", "连接E签宝数据异常！");
    }
    return message;
  }

  // 公共请求头
  public static LinkedHashMap<String, String> pubHeader(String method, String host, String myUrl, String appKey, String appId) throws Exception {

    // GET请求时ContentMD5为""
    String contentMD5 = "";

    // 构建待签名字符串
//    String method = myMethod;
    String accept = "*/*";
    String contentType = "application/json; charset=UTF-8";
    String url = myUrl;
    String date = "";
    String headers = "";

    StringBuffer sb = new StringBuffer();
    sb.append(method).append("\n")
            .append(accept).append("\n")
            .append(contentMD5).append("\n")
            .append(contentType).append("\n")
            .append(date).append("\n");
    if ("".equals(headers)) {
      sb.append(headers).append(url);
    } else {
      sb.append(headers).append("\n").append(url);
    }

    // 构建参与请求签名计算的明文
    String plaintext = sb.toString();
    // 计算请求签名值
    String reqSignature = null;
    LinkedHashMap<String, String> header = new LinkedHashMap<String, String>();
    reqSignature = SendRequest.doSignatureBase64(plaintext, appKey);

    LogUtil.debug("计算请求签名值：" + reqSignature);
    // 构建请求头
    header.put("X-Tsign-Open-App-Id", appId);
    header.put("X-Tsign-Open-Auth-Mode", "Signature");
    header.put("X-Tsign-Open-Ca-Timestamp", String.valueOf(System.currentTimeMillis()));
    header.put("Accept", accept);
    header.put("Content-Type", contentType);
    header.put("X-Tsign-Open-Ca-Signature", reqSignature);
    header.put("Content-MD5", "");

    return header;
  }

  /**
   * 查询签署状态 (signFlowStatus)
   * 0 - 草稿
   * 1 - 签署中
   * 2 - 完成
   * 3 - 撤销
   * 5 - 过期（签署截至日期到期后触发）
   * 7 - 拒签
   * @param host
   * @param appKey
   * @param appId
   */
  public static JSONObject testQuerySignGet(String host, String appKey, String appId, String signFlowId) {
    String myUrl = "/v3/sign-flow/" + signFlowId + "/detail";
    String getAllUrl = host + myUrl;

    // 发送POST请求
    String result = null;
    try {
      // 获取请求头
      LinkedHashMap<String, String> header = pubHeader("GET", host, myUrl, appKey, appId);
      HashMap<String, Object> query = new HashMap<String, Object>();
//       query.put("signFlowId", "b7774fd246f6409ca88d2b191d6f2efb");
      LogUtil.debug("访问URL：" + getAllUrl);
      LogUtil.debug("请求头：" + header);
      result = HTTPHelper.sendGet(getAllUrl, query, header, "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("查询签署状态--请求返回信息： " + resultObj.toString());
      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      LogUtil.debug(msg);
      return JSON.parseObject("\"code\":\"1\", \"message\": 查询签署状态" + msg);
    }

  }

  /**
   * （精简版）基于文件发起签署
   *
   * @param host
   * @param appId
   * @param appKey
   * @param fileId
   * @param fileName
   * @param keywordPositions
   * @param customer
   * @param mobile
//   * @param signType 签署类型 0：个人 3：经办人
   * @param signType 签署类型 1：公司（经办人） 2：个人
   * @return
   */
  public static JSONObject testSignPost(String host, String appId, String appKey, String fileId, String fileName, JSONObject keywordPositions, String company, String customer, String mobile, int signType) {
    String postUrl = "/v3/sign-flow/create-by-file";
    String postAllUrl = host + postUrl;
    try {

      // 请求Body体数据
      String reqBodyData = (signType == 1) ? SignJson.getCompanyJson(fileId, fileName, keywordPositions, company, mobile, customer)
              : SignJson.getPersonJson(fileId, fileName, keywordPositions, customer, mobile);


      /*// 签署文件列表
      JSONArray docs = new JSONArray();
      JSONObject doc = new JSONObject();
//      doc.put("fileId", "a0a7319b95624047943191792ee4246a");
      doc.put("fileId", fileId);
//      doc.put("fileName", "销售合同20240121");
      doc.put("fileName", fileName);
      docs.add(doc);

      JSONObject signFlowConfig = new JSONObject();
      signFlowConfig.put("signFlowTitle", "首达汽车销售合同签署");
      signFlowConfig.put("autoFinish", true);

      JSONArray signers = new JSONArray();
      JSONObject signer = new JSONObject();

      JSONObject noticeConfig = new JSONObject();
      // 设置签署方的通知方式(默认不通知) 1 短信通知 2 邮件通知
      noticeConfig.put("noticeTypes", "1");
      signer.put("noticeConfig", noticeConfig);
      // 签署方类型，0 - 个人，1 - 机构，2 - 法定代表人，3 - 经办人签
      signer.put("signerType", signType);


      // 个人审批
      if (signType == 0) {
        // 个人签署方信息
//        JSONObject psnSignerInfo = new JSONObject();
//        // 个人账号标识（手机号或邮箱）
//        psnSignerInfo.put("psnAccount", mobile);
//        // 签署人信息
//        JSONObject psnInfo = new JSONObject();
//        psnInfo.put("psnName", customer);
//        psnSignerInfo.put("psnInfo", psnInfo);
//        signer.put("psnSignerInfo", psnSignerInfo);

      }
      // 代理人审批
      else if (signType == 3) {
        JSONObject signer0 = new JSONObject();
        JSONObject signConfig0 = new JSONObject();
//        设置签署方的签署顺序
        signConfig0.put("signOrder", 1);
        signer0.put("signConfig", signConfig0);
        signer0.put("signerType", 1);

        JSONObject normalSignFieldConfig0 = new JSONObject();
        normalSignFieldConfig0.put("signFieldStyle", 1);
        JSONObject signFieldPosition0 = new JSONObject();
        signFieldPosition0.put("positionPage", "1");
        signFieldPosition0.put("positionX", "500");
        signFieldPosition0.put("positionY", "700");
        normalSignFieldConfig0.put("signFieldPosition", signFieldPosition0);
        JSONObject signField0 = new JSONObject();
        JSONArray signFields0 = new JSONArray();
        signField0.put("normalSignFieldConfig", normalSignFieldConfig0);
        // 开发者自定义业务编号
        signField0.put("customBizNum", fileName);
        signField0.put("fileId", fileId);
        signFields0.add(signField0);
        signer0.put("signFields", signFields0);
        signers.add(signer0);

        JSONObject signConfig = new JSONObject();
        signConfig.put("signOrder", 1);
        signer.put("signConfig", signConfig);

        JSONObject orgSignerInfo = new JSONObject();
        orgSignerInfo.put("orgName", "山东首达汽车制造有限公司");
//        orgSignerInfo.put("orgSignerInfo", "临沂欧崛贸易有限公司");

        // 机构经办人信息
        JSONObject transactorInfo = new JSONObject();
        // 经办人账号标识，手机号或邮箱
        transactorInfo.put("psnAccount", mobile);
        // 经办人身份信息
        JSONObject psnInfo = new JSONObject();
        psnInfo.put("psnName", customer);
        transactorInfo.put("psnInfo", psnInfo);
        orgSignerInfo.put("transactorInfo", transactorInfo);
        signer.put("orgSignerInfo", orgSignerInfo);
      }
      else {
        throw new Exception("无法找到审批类型");
      }

      JSONArray signFields = new JSONArray();
      JSONObject signField = new JSONObject();
      // 开发者自定义业务编号
      signField.put("customBizNum", fileName);
      signField.put("fileId", fileId);

      JSONObject normalSignFieldConfig = new JSONObject();
      normalSignFieldConfig.put("signFieldStyle", 1);
      JSONObject signFieldPosition = new JSONObject();
      signFieldPosition.put("positionPage", "1");
      signFieldPosition.put("positionX", "500");
      signFieldPosition.put("positionY", "700");
      normalSignFieldConfig.put("signFieldPosition", signFieldPosition);
      signField.put("normalSignFieldConfig", normalSignFieldConfig);
      signFields.add(signField);
      signer.put("signFields", signFields);
      signers.add(signer);

      // 构建请求Body体
      JSONObject reqBodyObj = new JSONObject();
      reqBodyObj.put("docs", docs);
      reqBodyObj.put("signFlowConfig", signFlowConfig);
      reqBodyObj.put("signers", signers);
*/

//      String reqBodyData = SignJson.getCompanyJson(fileId, fileName, keywordPositions);
//      LogUtil.debug("签署--请求body体数据：" + JSON.toJSONString(reqBodyData));
      LogUtil.debug("签署--请求body体数据>>>>：" + reqBodyData);

      // 发送POST请求
      String result = HTTPHelper.sendPOST(postAllUrl, reqBodyData, pubHeader(POST, host, postUrl, appKey, appId), "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("签署--请求返回信息： " + resultObj.toString());
      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      LogUtil.debug(msg);
      return JSON.parseObject("\"code\":\"1\", \"message\": " + msg);
    }
  }

  /***
   * 请求签名鉴权-POST请求
   *
   * @param appId
   * @param appKey
   * @param host
   * @return JSONObject
   */
  public static JSONObject testPost(String appId, String appKey, String host, String contractNo, String yearMonth) {
    // 计算签名拼接的url
    String postUrl = "/v3/files/file-upload-url";
    // 完整的请求地址
    String postAllUrl = host + postUrl;

    try {
      // 文件目录
      String path = PropUtil.getString("eqb.contract.path") + OaUtil.getContractNoYear(contractNo) + "\\";
      // 读取合同文件
      Map<String, Object> fileInfo = Tools.readFile(path, contractNo);

      // 构建请求Body体
      JSONObject reqBodyObj = new JSONObject();
      reqBodyObj.put("contentMd5", Tools.getFileContentMD5((String) fileInfo.get("filePath")));
      reqBodyObj.put("contentType", "application/octet-stream");
      reqBodyObj.put("convertToPDF", "true");
      reqBodyObj.put("fileName", fileInfo.get("fileName"));
      reqBodyObj.put("fileSize", fileInfo.get("fileSize"));
      //reqBodyObj.put("convertToHTML", "false");

      // 请求Body体数据
      String reqBodyData = reqBodyObj.toString();
      // 对请求Body体内的数据计算ContentMD5
      String contentMD5 = doContentMD5(reqBodyData);
      LogUtil.debug("请求body数据:" + reqBodyData);
      LogUtil.debug("body的md5值：" + contentMD5);
//
//      // 构建待签名字符串
//      String method = "POST";
//      String accept = "*/*";
//      String contentType = "application/json";
//      String url = postUrl;
//      String date = "";
//      String headers = "";
//
//      StringBuffer sb = new StringBuffer();
//      sb.append(method).append("\n").append(accept).append("\n").append(contentMD5).append("\n")
//              .append(contentType).append("\n").append(date).append("\n");
//      if ("".equals(headers)) {
//        sb.append(headers).append(url);
//      } else {
//        sb.append(headers).append("\n").append(url);
//      }
//
//      // 构建参与请求签名计算的明文
//      String plaintext = sb.toString();
//      // 计算请求签名值
//      String reqSignature = doSignatureBase64(plaintext, appKey);
//      System.out.println("计算请求签名值:" + reqSignature);
//
//      // 获取时间戳(精确到毫秒)
//      long timeStamp = timeStamp();
//
//      // 构建请求头
//      LinkedHashMap<String, String> header = new LinkedHashMap<String, String>();
//      header.put("X-Tsign-Open-App-Id", appId);
//      header.put("X-Tsign-Open-Auth-Mode", "Signature");
//      header.put("X-Tsign-Open-Ca-Timestamp", String.valueOf(timeStamp));
//      header.put("Accept", accept);
//      header.put("Content-Type", contentType);
//      header.put("X-Tsign-Open-Ca-Signature", reqSignature);
//      header.put("Content-MD5", contentMD5);

      // 发送POST请求
      String result = HTTPHelper.sendPOST(postAllUrl, reqBodyData, pubHeader(POST, host, postUrl, appKey, appId), "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("请求返回信息： " + resultObj.toString());
      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      LogUtil.debug(msg);
      return JSON.parseObject("\"code\":\"1\", \"message\": " + msg);
    }
  }


  /***
   * 请求签名鉴权-GET请求
   *
   * @param appId
   * @param appKey
   * @param host
   */

  public static void testGet(String appId, String appKey, String host, String signFlowId) {
    // 计算签名拼接的url
    String getUrl = "/v3/sign-flow/" + signFlowId + "/detail";
    // 完整的请求地址
    String getAllUrl = host + getUrl;

    try {
      HashMap<String, Object> query = new HashMap<String, Object>();

      // 发送POST请求
      String result = HTTPHelper.sendGet(getAllUrl, query, pubHeader(GET, host, getUrl, appKey, appId), "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("请求返回信息： " + resultObj.toString());
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      LogUtil.debug(msg);
    }
  }

  /**
   * 获取下载文件链接
   * @param signFlowId
   * @return JSONObject
   */
  public static JSONObject getDownload(String signFlowId) {
    // 计算签名拼接的url
    String getUrl = "/v3/sign-flow/" + signFlowId + "/file-download-url";
    // 完整的请求地址
    String getAllUrl = host + getUrl;

    JSONObject resultObj = new JSONObject();

    try {
      HashMap<String, Object> query = new HashMap<String, Object>();
      // 发送POST请求
      String result = HTTPHelper.sendGet(getAllUrl, query, pubHeader("GET", host, getUrl, appKey, appId), "UTF-8");
      resultObj = JSONObject.parseObject(result);
      LogUtil.debug("请求返回信息： " + resultObj.toString());

      if (resultObj.getInteger("code") == CodeUtil.ZERO) {
        JSONObject data1 = resultObj.getJSONObject("data");
        JSONArray data2 = data1.getJSONArray("files");
        JSONObject fileData = (JSONObject) data2.get(0);
        Tools.writeToFile(fileData.getString("downloadUrl"), fileData.getString("fileName"));
        LogUtil.debug("下载完成！");
      }
      else {
        resultObj.put("code", 1);
        resultObj.put("data", "查无资料！");
        LogUtil.error(resultObj.getString("data"));
      }

      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      LogUtil.debug(msg);
      resultObj.put("code", 1);
      resultObj.put("data", msg);

      return resultObj;
    }
  }


  /***
   *
   * @param str 待计算的消息
   * @return MD5计算后摘要值的Base64编码(ContentMD5)
   * @throws Exception 加密过程中的异常信息
   */
  public static String doContentMD5(String str) throws Exception {
    byte[] md5Bytes = null;
    MessageDigest md5 = null;
    String contentMD5 = null;
    try {
      md5 = MessageDigest.getInstance("MD5");
      // 计算md5函数
      md5.update(str.getBytes("UTF-8"));
      // 获取文件MD5的二进制数组（128位）
      md5Bytes = md5.digest();
      // 把MD5摘要后的二进制数组md5Bytes使用Base64进行编码（而不是对32位的16进制字符串进行编码）
      contentMD5 = new String(Base64.encodeBase64(md5Bytes), "UTF-8");
    } catch (NoSuchAlgorithmException e) {
      String msg = MessageFormat.format("不支持此算法: {0}", e.getMessage());
      Exception ex = new Exception(msg);
      ex.initCause(e);
      throw ex;
    } catch (UnsupportedEncodingException e) {
      String msg = MessageFormat.format("不支持的字符编码: {0}", e.getMessage());
      Exception ex = new Exception(msg);
      ex.initCause(e);
      throw ex;
    }
    return contentMD5;
  }

  /***
   * 计算请求签名值
   *
   * @param message 待计算的消息
   * @param secret 密钥
   * @return HmacSHA256计算后摘要值的Base64编码
   * @throws Exception 加密过程中的异常信息
   */
  public static String doSignatureBase64(String message, String secret) throws Exception {
    String algorithm = "HmacSHA256";
    Mac hmacSha256;
    String digestBase64 = null;
    try {
      hmacSha256 = Mac.getInstance(algorithm);
      byte[] keyBytes = secret.getBytes("UTF-8");
      byte[] messageBytes = message.getBytes("UTF-8");
      hmacSha256.init(new SecretKeySpec(keyBytes, 0, keyBytes.length, algorithm));
      // 使用HmacSHA256对二进制数据消息Bytes计算摘要
      byte[] digestBytes = hmacSha256.doFinal(messageBytes);
      // 把摘要后的结果digestBytes使用Base64进行编码
      digestBase64 = new String(Base64.encodeBase64(digestBytes), "UTF-8");
    } catch (NoSuchAlgorithmException e) {
      String msg = MessageFormat.format("不支持此算法: {0}", e.getMessage());
      Exception ex = new Exception(msg);
      ex.initCause(e);
      throw ex;
    } catch (UnsupportedEncodingException e) {
      String msg = MessageFormat.format("不支持的字符编码: {0}", e.getMessage());
      Exception ex = new Exception(msg);
      ex.initCause(e);
      throw ex;
    } catch (InvalidKeyException e) {
      String msg = MessageFormat.format("无效的密钥规范: {0}", e.getMessage());
      Exception ex = new Exception(msg);
      ex.initCause(e);
      throw ex;
    }
    return digestBase64;
  }

  /***
   * 获取时间戳(毫秒级)
   *
   * @return 毫秒级时间戳, 如 1578446909000
   */
  public static long timeStamp() {
    long timeStamp = System.currentTimeMillis();
    return timeStamp;
  }

  /**
   * put上传文件
   *
   * @param urlStr
   */
  public static void testPut(String urlStr, String contractNo) {
    try {
      // 设置请求的URL
      URL url = new URL(urlStr);
      // 创建HttpURLConnection对象
      HttpURLConnection conn = (HttpURLConnection) url.openConnection();
      // 设置请求方法为PUT
      conn.setRequestMethod("PUT");
      // 允许向服务器发送数据
      conn.setDoOutput(true);
      // 读取文件并将其转换为字节数据
      String path = PropUtil.getString("eqb.contract.path") + OaUtil.getContractNoYear(contractNo) + "\\" + contractNo + ".docx";
      File file = new File(path);
      InputStream inputStream = Files.newInputStream(file.toPath());
      byte[] fileBytes = new byte[(int) file.length()];
      inputStream.read(fileBytes);
      inputStream.close();
      // 设置头部信息
      conn.setRequestProperty("Content-Type", "application/octet-stream");
      conn.setRequestProperty("Content-MD5", Tools.getFileContentMD5(path));
      // 获取输出流
      OutputStream outputStream = conn.getOutputStream();
      // 将文件字节数组写入输出流
      outputStream.write(fileBytes);
      outputStream.flush();
      outputStream.close();
      // 获取响应状态码
      int responseCode = conn.getResponseCode();
      // 读取响应数据
      BufferedReader reader;
      if (responseCode == HttpURLConnection.HTTP_OK) {
        reader = new BufferedReader(new InputStreamReader(conn.getInputStream()));
      } else {
        reader = new BufferedReader(new InputStreamReader(conn.getErrorStream()));
      }

      // 将响应数据打印出来
      String line;
      StringBuilder response = new StringBuilder();
      while ((line = reader.readLine()) != null) {
        response.append(line);
      }
      reader.close();

      LogUtil.debug("Response Code: " + responseCode);
      LogUtil.debug("Response Body: " + response.toString());
      LogUtil.debug("返回数据getResponseMessage：" + conn.getResponseMessage());
    } catch (MalformedURLException e) {
      throw new RuntimeException(e);
    } catch (IOException e) {
      throw new RuntimeException(e);
    }
  }

  /**
   * 撤销签署
   * @param host
   * @param appId
   * @param appKey
   * @param signFlowId 签署流程id
   * @param revokeReason 撤销原因
   * @return
   */
  public static JSONObject signRevokePost(String host, String appId, String appKey, String signFlowId, String revokeReason) {
    String postUrl = "/v3/sign-flow/" + signFlowId + "/revoke";
    String postAllUrl = host + postUrl;

    try {
      // 构建请求Body体
      JSONObject reqBodyObj = new JSONObject();
      reqBodyObj.put("signFlowId", signFlowId);
      reqBodyObj.put("revokeReason", revokeReason);

      // 请求Body体数据
      String reqBodyData = reqBodyObj.toString();
      LogUtil.debug("签署撤销--请求body体数据：" + JSON.toJSONString(reqBodyData));

      // 发送POST请求
      String result = HTTPHelper.sendPOST(postAllUrl, reqBodyData, pubHeader(POST, host, postUrl, appKey, appId), "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("签署撤销--请求返回信息： " + resultObj.toString());
      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("撤销--请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      LogUtil.debug(msg);
      return JSON.parseObject("\"code\":\"1\", \"message\": " + msg);
    }
  }

  /**
   * 查询盖章区域坐标
   * @param fileId
   * @return
   */
  public static JSONObject queryKeywordPositions(String fileId) {

    String postUrl = "/v3/files/"+fileId+"/keyword-positions";
    String postAllUrl = host + postUrl;
    try {
      // 构建请求Body体
      JSONObject reqBodyObj = new JSONObject();
      reqBodyObj.put("fileId", fileId);
      JSONArray keywords = new JSONArray();
      keywords.add("(供方)委托代理人");
      keywords.add("(需方)委托代理人");
      reqBodyObj.put("keywords", keywords);

      // 请求Body体数据
      String reqBodyData = reqBodyObj.toString();
      LogUtil.debug("查询关键字位置--请求body体数据>>>>：" + reqBodyData);

      // 发送POST请求
      String result = HTTPHelper.sendPOST(postAllUrl, reqBodyData, pubHeader(POST, host, postUrl, appKey, appId), "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("签署--请求返回信息： " + resultObj.toString());
      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      LogUtil.debug(msg);
      return JSON.parseObject("\"code\":\"1\", \"message\": " + msg);
    }
  }


  /**
   * 获取签署链接
   * @param signFlowId
   * @param mobile
   * @return
   */
  public static JSONObject querySignUrl(String signFlowId, String mobile) {

    String postUrl = "/v3/sign-flow/"+signFlowId+"/sign-url";
    String postAllUrl = host + postUrl;
    try {
      // 请求Body体数据
      String reqBodyData = "{\n" +
              "  \"signFlowId\": \""+ signFlowId +"\",\n" +
              "  \"clientType\": \"ALL\",\n" +
              "  \"needLogin\": true,\n" +
              "  \"operator\": {\n" +
              "    \"psnAccount\": \""+mobile+"\"\n" +
              "  },\n" +
              "  \"urlType\": 2\n" +
              "}";

      // 请求Body体数据
//      String reqBodyData = reqBodyObj.toString();
      LogUtil.debug("查询关键字位置--请求body体数据>>>>：" + reqBodyData);

      // 发送POST请求
      String result = HTTPHelper.sendPOST(postAllUrl, reqBodyData, pubHeader(POST, host, postUrl, appKey, appId), "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("查询签署链接--请求返回信息： " + resultObj.toString());
      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      return JSON.parseObject("\"code\":\"1\", \"message\": " + msg);
    }
  }

  /**
   * 撤销签署中的签署
   * @param signFlowId
   * @param revokeReason
   * @return
   */
  public static JSONObject revokeSign(String signFlowId, String revokeReason) {

    String postUrl = "/v3/sign-flow/"+signFlowId+"/revoke";
    String postAllUrl = host + postUrl;
    try {
      // 请求Body体数据
      String reqBodyData = "{\n" +
//              "  \"signFlowId\": \""+ signFlowId +"\",\n" +
              "  \"revokeReason\": \""+revokeReason+"\"\n" +
              "}";
      LogUtil.debug("查询关键字位置--请求body体数据>>>>：" + reqBodyData);

      // 发送POST请求
      String result = HTTPHelper.sendPOST(postAllUrl, reqBodyData, pubHeader(POST, host, postUrl, appKey, appId), "UTF-8");
      JSONObject resultObj = JSONObject.parseObject(result);
      LogUtil.debug("撤销签署--请求返回信息： " + resultObj.toString());
      return resultObj;
    } catch (Exception e) {
      e.printStackTrace();
      String msg = MessageFormat.format("请求签名鉴权方式调用接口出现异常: {0}", e.getMessage());
      return JSON.parseObject("\"code\":\"1\", \"message\": " + msg);
    }
  }
}