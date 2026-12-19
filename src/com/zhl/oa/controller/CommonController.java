
// ~ Package Declaration
// ==================================================

package com.zhl.oa.controller;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.utils.BaseResult;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import org.apache.commons.io.FilenameUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Date;
import java.util.List;
import java.util.Map;

// ~ Comments
// ==================================================

/**
 * 公用类.
 *
 * <pre>
 * 历史纪录：
 * 2019年5月21日 张龙
 * 	新建档案
 * </pre>
 *
 * @author <pre>
 * SD
 * 	张龙
 * PG
 * 	张龙
 * UT
 *
 * MA
 * </pre>
 * @version $Rev$
 * <p>
 * <p/> $Id$
 */
@Controller
public class CommonController {

  // ~ Static Fields
  // ==================================================

  // ~ Fields
  // ==================================================

  @Autowired
  private CommonService commonService;

  // ~ Constructors
  // ==================================================

  // ~ Methods
  // ==================================================

  public static Gate getGate(HttpSession session) {

    return (Gate) session.getAttribute("gate");
  }

  @RequestMapping(value = "/initPic")
  public String initPic() {
    return "picture";
  }

  /**
   * 上传图片
   *
   * @param request
   * @param session
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/uploadImg", method = RequestMethod.POST)
  public BaseResult uploadImg(HttpServletRequest request, HttpSession session) {

    BaseResult baseResult = null;
    try {

      MultipartHttpServletRequest multipartHttpServletRequest = (MultipartHttpServletRequest) request;
      MultipartFile file = multipartHttpServletRequest.getFile("formFile");

      LogUtil.debug(file.getOriginalFilename());

      SdImagesCustom imagesCustom = new SdImagesCustom();
      imagesCustom.setInputStream(file.getInputStream());
      imagesCustom.setUploadUid(OaUtil.getUId(session));
      imagesCustom.setSuffix(FilenameUtils.getExtension(file.getOriginalFilename()));
      imagesCustom.setFileSize(file.getSize());

      baseResult = this.commonService.uploadImg(imagesCustom);
    } catch (IOException e) {
      e.printStackTrace();
    }
    return baseResult;
  }

  /**
   * 查看图片
   *
   * @param request
   * @param response
   */
  @RequestMapping(value = "/getImage")
  public void getImage(HttpServletRequest request, HttpServletResponse response) {

    FileInputStream fis = null;
    response.setContentType("image/jpg");

    // 缩略图标识
    String flag = request.getParameter("flag");
    String small = (flag != null && flag.equals("s")) ? "small_" : "";

    try {

      Integer id = 0;
      String idStr = request.getParameter("id");
      if (idStr != null) {
        id = Integer.valueOf(idStr);
        SdImagesCustom imagesCustom = this.commonService.getImageById(id);

        OutputStream outputStream = response.getOutputStream();
        File file = new File(imagesCustom.getPath() + File.separator + small + imagesCustom.getFileName());
        fis = new FileInputStream(file);

        byte[] bytes = new byte[fis.available()];
        fis.read(bytes);
        outputStream.write(bytes);
      }
    } catch (Exception e) {
      e.printStackTrace();
    } finally {
      if (fis != null) {
        try {
          fis.close();
        } catch (Exception e) {
          e.printStackTrace();
        }
      }
    }
  }

  /**
   * 根据功能id查询上传的图片id
   *
   * @param json
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getImageIds", method = RequestMethod.POST)
  public List<Integer> getImageIds(@RequestBody JSONObject json) {
    Object funIdObj = json.get("funId");
    Object modelIdObj = json.get("modelId"); // 新增modelId zhl210331
//    boolean b = funIdObj.getClass() == Integer.class;
//    LogUtil.debug("判断是否为Integer："+b);
////    Integer funIdObj = json.getInt("funId");
//    Integer modelIdObj = json.getInt("modelId"); // 新增modelId zhl210331

    LogUtil.debug("查询图片json："+json);
    LogUtil.debug("查询图片json{funIdObj}："+funIdObj);
    Integer funId = 0;
    Integer modelId = 0;


//    LogUtil.debug("funIdObj判断空和null："+funIdObj);
//      LogUtil.debug("modelIdObj判断空和null："+modelIdObj);
//      funId = Integer.valueOf(funIdObj.toString());
//      modelId = Integer.valueOf(modelIdObj.toString());

      if ((funIdObj != null && funIdObj != "") && (modelIdObj != null && modelIdObj != "")) {
        LogUtil.debug("funIdObj判断空和null："+(funIdObj == "") + "-"+(funIdObj == null));
        LogUtil.debug("modelIdObj判断空和null："+(modelIdObj == "") + "-"+(modelIdObj == null));
        funId = Integer.valueOf(funIdObj.toString());
        modelId = Integer.valueOf(modelIdObj.toString());
        LogUtil.debug("查询图片json{funId}："+funId);
      }

//    if (funIdObj != "" && modelIdObj != "") {
//      LogUtil.debug("funIdObj判断空和null："+(funIdObj == "") + "-"+(funIdObj == null));
//      LogUtil.debug("modelIdObj判断空和null："+(modelIdObj == "") + "-"+(modelIdObj == null));
//      funId = Integer.valueOf(funIdObj.toString());
//      modelId = Integer.valueOf(modelIdObj.toString());
//    }
    LogUtil.debug("查询图片json{funId}："+funId);
    return  this.commonService.getImageIds(funId, modelId);
  }

  /**
   * 获取审批数量
   *
   * @param session
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/getSpCount", method = RequestMethod.POST)
  public Map<String, Object> getSpCount(HttpSession session) {
    return this.commonService.getSpCount(OaUtil.getUId(session));
  }

  /**
   * <pre>
   * description: 根据客户名查询客户
   * author: zhanglong
   * date: 2020/5/7 11:11
   * </pre>
   *
   * @param  object 客户名json
   * @return java.util.List<com.zhl.oa.model.Tel>
   **/
  @ResponseBody
  @RequestMapping(value = "/getCompany", method = RequestMethod.POST)
  public List<Tel> getCompany(@RequestBody JSONObject object) {
    return this.commonService.getCompany(object.getString("khmc"));
  }

  /**
   * 查询所有领料单位
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryLldw", method = RequestMethod.POST)
  public List<Sortonehy> queryLldw() {
    return this.commonService.queryLldw();
  }

  /**
   * 新增出门证
   * @param session
   * @param jsonObject
   */
  @ResponseBody
  @RequestMapping(value = "/createPass", method = RequestMethod.POST)
//  public String createPass(HttpSession session, @RequestBody com.alibaba.fastjson.JSONObject jsonObject) {
  public String createPass(HttpSession session, @RequestBody com.alibaba.fastjson2.JSONObject jsonObject) {
//    SdPass sdPass = com.alibaba.fastjson2.JSONObject.toJavaObject(jsonObject, SdPass.class);
    SdPass sdPass = jsonObject.toJavaObject(SdPass.class);
    sdPass.setCreateUser(OaUtil.getUname(session));
    sdPass.setDept(OaUtil.getDeptName(session));
    sdPass.setCreateDate(new Date());
    return commonService.createQueryPass(sdPass);
  }

  /**
   * 根据合同号查询出门证
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/queryCmz", method = RequestMethod.POST)
  public SdPass quereyCmz(@RequestBody JSONObject jsonObject) {
    return this.commonService.queryCmzByNo(jsonObject.getString("contractNo"));
  }

  /**
   * 修改出门证信息
   * @param session
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/updateCmzPrt", method = RequestMethod.POST)
  public String updateCmzPrt(HttpSession session, @RequestBody com.alibaba.fastjson.JSONObject jsonObject) {
    SdPassCustom sdPassCustom = new SdPassCustom();
    sdPassCustom.setOrd(jsonObject.getInteger("passOrd"));
    sdPassCustom.setUname(OaUtil.getUname(session));
    BaseResult br = this.commonService.updateCmzPrt(sdPassCustom);
    return com.alibaba.fastjson.JSONObject.toJSONString(br);
  }

//  public static void main(String[] args) {
//    JSONObject json = new JSONObject();
//    json.put("aa", "999");
//    LogUtil.debug(json.get("eee"));
//    String in = json.getString("aa");
//    if (StringUtils.isNotEmpty(in)) {
//      LogUtil.debug("数字："+Integer.valueOf(in));
//    }
//    LogUtil.debug("aa是："+in);
//
//
//    JsonObject object=new JsonObject();
//    JsonArray array=new JsonArray();
//    JsonObject lan1=new JsonObject();
//    lan1.addProperty("type", 1);
//    lan1.addProperty("timing", "40:20");
//    lan1.addProperty("time", "2016-06-23 13:44:40");
//    lan1.addProperty("price", "40.20");
//    lan1.addProperty("mainprice", "40.20");
//    lan1.addProperty("productname", "香薰SOD密 润肤奶膏身体乳");
//    array.add(lan1);
//    JsonObject lan2=new JsonObject();
//    lan2.addProperty("type", 2);
//    lan2.addProperty("time", "2017-06-23 13:44:40");
//    lan2.addProperty("timing", "22:10");
//    lan2.addProperty("price", "22.10");
//    lan2.addProperty("mainprice", "22.10");
//    lan2.addProperty("productname", "男女夏季补水祛痘淡印芦荟膏");
//    array.add(lan2);
//
//    JsonObject lan3=new JsonObject();
//    lan3.addProperty("type", 3);
//    lan3.addProperty("time", "2018-06-23 13:44:40");
//    lan3.addProperty("timing", "41:30");
//    lan3.addProperty("price", "41.30");
//    lan3.addProperty("mainprice", "41.30");
//    lan3.addProperty("productname", "精美剪刀一把");
//    array.add(lan3);
//    object.add("data", array);
//
//    //LogUtil.debug(lan2.getAsString());
//    LogUtil.debug("object="+object+"");
//
//    JsonObject lan4 = new JsonObject();
//    lan4.addProperty("aa", 1000);
//    LogUtil.debug("lan4:"+lan4.toString());
//    //LogUtil.debug("int:"+lan4.getAsInt());
//  }

  @RequestMapping(value = "/sgt/login", method = RequestMethod.GET)
  public String sgtLogin(Model model, HttpServletRequest request, HttpServletResponse response, String sn) {
    Cookie[] cookies = request.getCookies();
    if (null == cookies) {
      System.out.println("没有cookie！");
    }
    else {
      for (Cookie cookie : cookies
           ) {
        if (cookie.getName().equals("userName")) {
          model.addAttribute("userName", cookie.getValue());
        }
        else if (cookie.getName().equals("phone")) {
          model.addAttribute("phone", cookie.getValue());
        }
        else if (cookie.getName().equals("sn") && sn.equals(cookie.getValue())){
          model.addAttribute("flag", true);
        }
        System.out.println("酷名称：cookieName:"+cookie.getName() + ",cookieValue:"+cookie.getValue());
      }
    }

    Cookie cookie = new Cookie("sn", sn);
    cookie.setPath("/"); // 设置作用域
    cookie.setMaxAge(30*60*60*24); // 设置存在时间30天
    response.addCookie(cookie); // 将cookie添加到response的cookie数组中返回给客户端
    return "common/m_sgt_login";
  }

  /**
   *
   * @return
   */
  @RequestMapping(value = "/sgt/getQuan")
  public String sgtGetQuan(HttpServletRequest request, HttpServletResponse response, String userName, String phone) {

    System.out.println("姓名："+userName);
    System.out.println("电话："+phone);
    Cookie[] cookies = request.getCookies();
    if (null == cookies) {
      System.out.println("没有cookie！！！");
    }
    else {
      for (Cookie cookie: cookies
           ) {
        System.out.println("酷信息：cookieName:"+cookie.getName()+", cookieValue:"+cookie.getValue());
      }
    }
    int maxAge = 30*60*60*24;
    Cookie cookie = new Cookie("userName", userName);
    cookie.setMaxAge(maxAge);
    cookie.setPath("/");
    response.addCookie(cookie);

    Cookie cookie2 = new Cookie("phone", phone);
    cookie2.setMaxAge(maxAge);
    cookie2.setPath("/");
    response.addCookie(cookie2);

    return "common/m_sgt_quan";
  }
}
