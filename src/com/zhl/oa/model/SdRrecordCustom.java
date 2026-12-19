package com.zhl.oa.model;

import java.util.List;

/**
 * 公司返利备案
 *
 * @author zhangl
 * @date 2021-03-26
 */
public class SdRrecordCustom extends SdRrecord {

  /**
   * 个人返利list
   */
  private String[] personList;

  /**
   * 新国标返利
   * 230715add
   */
  private String xbfl;

  /**
   * 整车返利
   */
  private String zcfl;
  /**
   * 单车返利
   */
  private String dcfl;
  /**
   * 上装返利
   */
  private String szfl;
  /**
   * 公司名称
   */
  private String companyName;
  /**
   * 区域名称
   */
  private String areaName;
  /**
   * 常用联系人
   */
  private String pame;
  /**
   * 联系人电话
   */
  private String mobile;
  /**
   * 个人返利list
   */
  private List<SdRrecordPersonCustom> rrPersonList;

  /**
   * 销售人员
   */
  private String salesUser;

  /**
   * 个人权限
   */
  private SdRoles sdRoles;

  /**
   * 新增人员
   */
  private String createUids;

  /**
   * 当前审批人
   */
  private String auditName;

  /**
   * 审批人标识，propKey
   */
  private String spFlag;
  /**
   * 查询待我审核标识
   */
  private Integer spr;
  /**
   * 当前登录者
   */
  private Integer LoginUid;
  /**
  * 暂存备案状态
   */
  private Integer paramState;
  /**
   * 暂存审批标识
   */
  private Integer paramSpr;

  public Integer getParamState() {
    return paramState;
  }

  public void setParamState(Integer paramState) {
    this.paramState = paramState;
  }

  public Integer getParamSpr() {
    return paramSpr;
  }

  public void setParamSpr(Integer paramSpr) {
    this.paramSpr = paramSpr;
  }

  public Integer getLoginUid() {
    return LoginUid;
  }

  public void setLoginUid(Integer loginUid) {
    LoginUid = loginUid;
  }

  public Integer getSpr() {
    return spr;
  }

  public void setSpr(Integer spr) {
    this.spr = spr;
  }

  public String getSpFlag() {
    return spFlag;
  }

  public void setSpFlag(String spFlag) {
    this.spFlag = spFlag;
  }

  public String getAuditName() {
    return auditName;
  }

  public void setAuditName(String auditName) {
    this.auditName = auditName;
  }

  public String getCreateUids() {
    return createUids;
  }

  public void setCreateUids(String createUids) {
    this.createUids = createUids;
  }

  public SdRoles getSdRoles() {
    return sdRoles;
  }

  public void setSdRoles(SdRoles sdRoles) {
    this.sdRoles = sdRoles;
  }

  public String getSalesUser() {
    return salesUser;
  }

  public void setSalesUser(String salesUser) {
    this.salesUser = salesUser;
  }

  public List<SdRrecordPersonCustom> getRrPersonList() {
    return rrPersonList;
  }

  public void setRrPersonList(List<SdRrecordPersonCustom> rrPersonList) {
    this.rrPersonList = rrPersonList;
  }

  public String getPame() {
    return pame;
  }

  public void setPame(String pame) {
    this.pame = pame;
  }

  public String getMobile() {
    return mobile;
  }

  public void setMobile(String mobile) {
    this.mobile = mobile;
  }

  public String getCompanyName() {
    return companyName;
  }

  public void setCompanyName(String companyName) {
    this.companyName = companyName;
  }

  public String getAreaName() {
    return areaName;
  }

  public void setAreaName(String areaName) {
    this.areaName = areaName;
  }

  public String[] getPersonList() {
    return personList;
  }

  public void setPersonList(String[] personList) {
    this.personList = personList;
  }

  public String getZcfl() {
    return zcfl;
  }

  public void setZcfl(String zcfl) {
    this.zcfl = zcfl;
  }

  public String getDcfl() {
    return dcfl;
  }

  public void setDcfl(String dcfl) {
    this.dcfl = dcfl;
  }

  public String getSzfl() {
    return szfl;
  }

  public void setSzfl(String szfl) {
    this.szfl = szfl;
  }

  public String getXbfl() {
    return xbfl;
  }

  public void setXbfl(String xbfl) {
    this.xbfl = xbfl;
  }
}