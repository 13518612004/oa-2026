package com.zhl.oa.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.SdDataFile;
import com.zhl.oa.service.CostService;
import com.zhl.oa.utils.*;
import org.apache.commons.io.FileUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 成本
 */
@Controller
@RequestMapping(value = "/cost")
public class CostController {

  @Autowired
  private CostService costService;

  @RequestMapping(value = "/init")
  public String init(Model model) {

    model.addAttribute("yearMonth", this.geLastMonthDate());
    return "cost/kuincost";
  }

  /**
   * 获取当前日期上月的年月字符
   * @return
   */
  private String geLastMonthDate() {
    Calendar calendar = Calendar.getInstance();
    calendar.add(Calendar.MONTH, -1);
    return DateUtil.formatYearMonth(calendar.getTime());
  }

  @ResponseBody
  @RequestMapping(value = "/uploadCostNew", method = RequestMethod.POST)
  public Map<String, Object> uploadCostNew(@RequestBody MultipartFile file, HttpSession session, HttpServletRequest request) {

//    this.costService.updateKuinCostNew();


    LogUtil.debug("成本年月：" + request.getParameter("yearMonth"));
    LogUtil.debug("文件名称为：" + file.getOriginalFilename());

    String msg = "";
    LogUtil.debug("文件大小：" + file.getSize());

    Map<String, Object> resultMap = new HashMap<>();
    try {

      if (file != null && file.getSize() > (40 * 1024 * 1024)) {
        msg = "请上传不得大于40M的文件！";
      } else {

        Map<String, Object> costData = new HashMap<>();

        costData.put("operator", OaUtil.getUser(session).getName());
        costData.put("ext", file.getOriginalFilename().substring(file.getOriginalFilename().lastIndexOf(".")));
        costData.put("file", file.getInputStream());
        costData.put("yearMonth", request.getParameter("yearMonth"));

        resultMap = this.costService.updateKuinCostNew(costData);
        LogUtil.debug("文件流：" + file.getInputStream());

      }
    } catch (IOException e) {
      e.printStackTrace();
      msg = "系统错误,导入失败！";
    }

    resultMap.put("msg", resultMap.get("msg")+msg);
    return resultMap;
  }

  /**
   * 上传上月的成品成本
   * @param file
   * @param session
   * @param request
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/uploadCost", method = RequestMethod.POST)
  public Map<String, Object> uploadCost(@RequestBody MultipartFile file, HttpSession session, HttpServletRequest request) {

    LogUtil.debug("成本年月：" + request.getParameter("yearMonth"));
    LogUtil.debug("文件名称为：" + file.getOriginalFilename());

    Map<String, Object> result = new HashMap<>();

    String msg = "";
    LogUtil.debug("文件大小：" + file.getSize());
    try {

      if (file != null && file.getSize() > (40 * 1024 * 1024)) {
        msg = "请上传不得大于40M的文件！";
      } else {

        Map<String, Object> costData = new HashMap<>();

        costData.put("operator", OaUtil.getUser(session).getName());
        costData.put("ext", file.getOriginalFilename().substring(file.getOriginalFilename().lastIndexOf(".")));
        costData.put("file", file.getInputStream());
        costData.put("yearMonth", request.getParameter("yearMonth"));

        Map<String, Object> resultMap = this.costService.updateKuinCost(costData);
        List<Map<String, Object>> diffDataList = (List<Map<String, Object>>) resultMap.get("diffDataList");

        String message = (String) resultMap.get("msg");

        if ("1".equals(message)) {
          msg = "入库成本导入成功！";
          result.put("msgCode", 1);
        } else if ("2".equals(message)) {
          msg = "录入成本价有误，请将下面报告明细提供给系统管理员！";
          result.put("msgCode", 2);
        } else {
          msg = message;
        }

        LogUtil.debug("文件流：" + file.getInputStream());

        result.put("diffDataList", diffDataList);
      }
    } catch (IOException e) {
      e.printStackTrace();
      msg = "系统错误,导入失败！";
    }

    result.put("msg", msg);
    return result;
  }

  /**
   * 初始化下盘件完成上传页面
   * @param model
   * @return
   */
  @RequestMapping(value = "/initXpj")
  public String initXpj(Model model) {
    model.addAttribute("yearMonth", this.geLastMonthDate());
    return "cost/xpjcost";
  }

  /**
   * 上传上月完成下盘件合同号
   * @param file
   * @param session
   * @param request
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/uploadConNos", method = RequestMethod.POST)
  public BaseResult uploadConNos(@RequestBody MultipartFile file, HttpSession session, HttpServletRequest request) {

    Map<String, Object> costData = this.commonCostData(file, session, request);
    return this.costService.uploadConNos(costData);

//    LogUtil.debug("文件大小：" + file.getSize());
//    BaseResult resultMap = new BaseResult();
//    try {
//
//      if (null != file && file.getSize() > (40 * 1024 * 1024)) {
//        resultMap.setMsg("请上传不得大于40M的文件！");
//      } else {
//        Map<String, Object> costData = new HashMap<>();
//        costData.put("createUser", OaUtil.getUser(session).getOrd());
//        costData.put("ext", file.getOriginalFilename().substring(file.getOriginalFilename().lastIndexOf(".")));
//        costData.put("file", file.getInputStream());
//        costData.put("yearMonth", request.getParameter("uploadDate"));
//        resultMap = this.costService.uploadConNos(costData);
//      }
//    } catch (IOException e) {
//      e.printStackTrace();
//      resultMap.setStatus(false);
//      resultMap.setMsg("系统读取错误,导入失败！");
//    }
//    return resultMap;
  }

  /**
   * 生成上传数据公共方法
   * @param file
   * @param session
   * @param request
   * @return
   */
  private Map<String, Object> commonCostData(MultipartFile file, HttpSession session, HttpServletRequest request) {
    LogUtil.debug("文件大小：" + file.getSize());
    BaseResult resultMap = new BaseResult();
    Map<String, Object> costData = new HashMap<>();
    try {
      if (null != file && file.getSize() > (40 * 1024 * 1024)) {
        resultMap.setMsg("请上传不得大于40M的文件！");
      } else {
        costData.put("createUser", OaUtil.getUser(session).getOrd());
        costData.put("ext", file.getOriginalFilename().substring(file.getOriginalFilename().lastIndexOf(".")));
        costData.put("file", file.getInputStream());
        costData.put("yearMonth", request.getParameter("uploadDate"));
      }
    } catch (IOException e) {
      e.printStackTrace();
      resultMap.setStatus(false);
      resultMap.setMsg("系统读取错误,导入失败！");
    }
    return costData;
  }

  /**
   * 下载下盘完成Excel文件
   * @param request
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/downloadXpj", method = RequestMethod.POST)
  public ResponseEntity<byte[]> downloadXpj(HttpServletRequest request, @RequestBody JSONObject jsonObject) {
    return this.geExcelData(jsonObject, "sc.xpjwc.type");
  }

  /**
   * 下载提车完成Excel文件
   * @param request
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/downloadTc", method = RequestMethod.POST)
  public ResponseEntity<byte[]> downloadTc(HttpServletRequest request, @RequestBody JSONObject jsonObject) {
    return this.geExcelData(jsonObject, "sc.tcwc.type");
  }

  /**
   * 获取文件公共方法
   * @param jsonObject
   * @param typeKey
   * @return
   */
  private ResponseEntity<byte[]> geExcelData(JSONObject jsonObject, String typeKey) {
    SdDataFile sdDataFile = JSONObject.parseObject(jsonObject.toString(), SdDataFile.class);
    sdDataFile.setType(Integer.valueOf(PropUtil.getString(typeKey)));
    sdDataFile.setDel(CodeUtil.ONE);
    LogUtil.debug(JSON.toJSONString(sdDataFile));
    // http头信息
    HttpHeaders headers = new HttpHeaders();
    try {
      String address = this.costService.queryFileName(sdDataFile);
      File file = new File(address);
      String[] datas = address.split("\\\\");
      String fileName = JSON.toJSONString(datas[datas.length-1]);
      fileName = new String(fileName.getBytes(), "UTF-8");

      // 设置编码， 文件名称加密3次
      headers.setContentDispositionFormData("attachment", OaBs.encodeRandom(fileName, 3));
      // MediaType:互联网媒介类型 contentType：具体请求中的媒体类型信息
      headers.setContentType(MediaType.APPLICATION_OCTET_STREAM);
      return new ResponseEntity<byte[]>(FileUtils.readFileToByteArray(file), headers, HttpStatus.CREATED);
    } catch (Exception e) {
      e.printStackTrace();
    }
    return null;
  }

  /**
   * 初始化下盘件完成上传页面
   * @param model
   * @return
   */
  @RequestMapping(value = "/initTcWc")
  public String initTcWc(Model model) {
    model.addAttribute("yearMonth", this.geLastMonthDate());
    return "cost/tichewc";
  }

  /**
   * 上传提车合同号
   * @param file
   * @param session
   * @param request
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/uploadTcConNos", method = RequestMethod.POST)
  public BaseResult uploadTcConNos(@RequestBody MultipartFile file, HttpSession session, HttpServletRequest request) {
    Map<String, Object> costData = this.commonCostData(file, session, request);
    return this.costService.uploadTcConNos(costData);
  }

  public String query() {

    return null;
  }

  public static void main(String[] args) {
    String a = "D:\\OaSystem\\xpjwc\\下盘件完成220702.xlsx";
    System.out.println(a);
    System.out.println(JSON.toJSONString(a.split("\\\\")));
  }
}
