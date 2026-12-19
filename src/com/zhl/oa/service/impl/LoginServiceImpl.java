/**
 *
 */
package com.zhl.oa.service.impl;

import com.alibaba.fastjson2.JSONObject;
import com.google.gson.JsonObject;
import com.sz1card1.sdk.Md5;
import com.zhl.oa.mapper.GateMapper;
import com.zhl.oa.mapper.SdRolesMapper;
import com.zhl.oa.mapper.custom.GateMapperCustom;
import com.zhl.oa.mapper.custom.ProductMapperCustom;
import com.zhl.oa.mapper.custom.SortonehyMapperCustom;
import com.zhl.oa.model.Gate;
import com.zhl.oa.model.SdRoles;
import com.zhl.oa.model.Sortonehy;
import com.zhl.oa.model.User;
import com.zhl.oa.service.LoginService;
import com.zhl.oa.utils.CardUtil;
import com.zhl.oa.utils.ErpUtil;
import com.zhl.oa.utils.LogUtil;

import java.util.HashMap;
import java.util.Map;

/**
 * @author Administrator
 */
public class LoginServiceImpl implements LoginService {

  private GateMapper gateMapper;
  private GateMapperCustom gateMapperCustom;
  private ProductMapperCustom productMapperCustom;
  private SdRolesMapper sdRolesMapper;
  private SortonehyMapperCustom sortonehyMapperCustom;

  public SortonehyMapperCustom getSortonehyMapperCustom() {
    return sortonehyMapperCustom;
  }

  public void setSortonehyMapperCustom(SortonehyMapperCustom sortonehyMapperCustom) {
    this.sortonehyMapperCustom = sortonehyMapperCustom;
  }

  public SdRolesMapper getSdRolesMapper() {
    return sdRolesMapper;
  }

  public void setSdRolesMapper(SdRolesMapper sdRolesMapper) {
    this.sdRolesMapper = sdRolesMapper;
  }

  public ProductMapperCustom getProductMapperCustom() {
    return productMapperCustom;
  }

  public void setProductMapperCustom(ProductMapperCustom productMapperCustom) {
    this.productMapperCustom = productMapperCustom;
  }

  public GateMapperCustom getGateMapperCustom() {
    return gateMapperCustom;
  }

  public void setGateMapperCustom(GateMapperCustom gateMapperCustom) {
    this.gateMapperCustom = gateMapperCustom;
  }

  public GateMapper getGateMapper() {
    return gateMapper;
  }

  public void setGateMapper(GateMapper gateMapper) {
    this.gateMapper = gateMapper;
  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl..service.LoginService#erpLogin(com.zhl..mapper.po.Users)
   */
  public Map<String, Object> erpLogin(User users) throws Exception {

    LogUtil.debug("账号：" + users.getErpUserName());
    LogUtil.debug("密码：" + users.getErpPassword());

    String json = "{session:\"******\", datas:[";
    json += " {id:\"user\", val:\"txt:" + users.getErpUserName() + "\"},"; // 用户名
    json += " {id:\"password\", val:\"txt:" + users.getErpPassword() + "\"}"; // 用户名密码
    // json += " {id:\"rndcode\", val:\"......\"}"; // 随机验证码
    json += "]}";

    // 返回信息
    Map<String, Object> datas = new HashMap<>();

    String result = ErpUtil.connetApi("/SYSA/mobilephone/login.asp", json);
    LogUtil.debug("result>>" + result); // 输出接口返回结果

    if (null == result) {
      datas.put("message", "连接erp接口失败，请联系系统管理员！！！");
    } else {

      JSONObject resultObject = JSONObject.parseObject(result);
      JSONObject bodyObject = resultObject.getJSONObject("body");

      if (bodyObject.containsKey("fail") && bodyObject.getJSONObject("fail").containsKey("message")) {

        datas.put("message", bodyObject.getJSONObject("fail").getString("message"));
      } else {

        // {"header":{"status":0,"message":"OK","language":"cn","session":"884670b42e50f3eeddf0dd32ce14c044a7df6c0416f38fa8091395eb77953aa2999d7a3f53af81cc5aa23f562c6c5df0f025aa0cec005d6a"},"body":{"action":"sys","model":"init","sys":{"info":{"floatbit":2,"moneybit":2,"disbit":2,"dismax":1,"hlbit":2,"mxbit":500,"remind":60,"isopenrecord":false,"ratebit":120,"uniqueName":"4a87257a11ecea63b217df06fd7bc080"},"trees":{"nodes":[{"id":"SystemManage","action":"_none","text":"系统操作","nodes":[{"id":"about","ico":"about","action":"_client","text":"关于","url":"100103","nodes":[],"deep":0}],"deep":0}],"deep":0},"homeurl":"mobilephone/home2.asp","exiturl":"mobilephone/logout.asp","helpurl":"mobilephone/cshelp/index.html","adseturl":"mobilephone/systemmanage/setadsearchfields.asp","uploadsmsurl":"mobilephone/uploadsms.asp","uploadcallurl":"mobilephone/uploadcall.asp?mode=mobile","gpssaveurl":"mobilephone/salesmanage/gps/add.asp","uploadgpsmap":"mobilephone/upload.asp?userid={@session}","data":"{
        // \"nloginregurl\":\"mobilephone/../../sysn/json/comm/loginReg.ashx\",
        // \"dhmanage\":0,\"savephone\":1}"}}}
        JSONObject headerObject = resultObject.getJSONObject("header");

        // 判断session key是否存在
        if (headerObject.containsKey("session")) {

          datas.put("sessionId", headerObject.getString("session"));
        }
      }
    }

    return datas;
  }

  public static void main(String[] args) throws Exception {
    LoginService loginService = new LoginServiceImpl();
    LogUtil.debug("返回的session >> " + loginService.erpLogin(new User()));
    loginService.cardLogin(new User());

  }

  /*
   * (non-Javadoc)
   *
   * @see com.zhl..service.LoginService#cardLogin(com.zhl..mapper.po.Users)
   */
  public Map<String, Object> cardLogin(User users) {

    Map<String, Object> memberInfo = new HashMap<>();
    memberInfo.put("cardId", "18054583567");
    memberInfo.put("password", "888888");

    JsonObject jsonObject = CardUtil.connectApi("MemberLogin", memberInfo);

    int status = jsonObject.get("status").getAsInt();
    String message = jsonObject.get("message").getAsString();
    LogUtil.debug("返回信息：" + jsonObject);
    LogUtil.debug("状态：" + status);
    LogUtil.debug("信息：" + message);

    return null;
  }

  /* (non-Javadoc)
   * @see com.zhl.oa.service.LoginService#getGate(com.zhl.oa.model.Gate)
   */
  @Override
  public Gate getGate(Gate gate1) {

    Gate gate = this.getGateMapperCustom().selectByUserName(gate1.getUsername().trim());
    if (null != gate) {

      if (!Md5.md5Digest(gate1.getPw().trim()).equals(gate.getPw())) {
        gate.setError("2"); // 密码错误！
      }
      return gate;
    } else {
      Gate errorGate = new Gate();
      errorGate.setError("1");
      return errorGate; // 账号不存在！
    }
  }

  /**
   * 根据用户id查询
   *
   * @param uid 用户id
   * @return
   */
  @Override
  public SdRoles getUserRoles(Integer uid) {
    return this.getSdRolesMapper().selectByPrimaryKey(uid);
  }

  /**
   * 查询usr所在部门
   * @param ord
   * @return
   */
  @Override
  public Sortonehy queryUsrDept(Integer ord) {
    return this.sortonehyMapperCustom.selectDept(ord);
  }

}
