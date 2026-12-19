package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2023-12-15
 */
public class SdTcyyCustom extends SdTcyy {

  private Date pgDate;
  private String pgStatus;
  private String createUser;
  // 预约提车日期
  private String tcrqStr;
  private String areaName;
  private String contractNo;
  private String gcys;
  private int trans;
  private int conListId;
  private String companyName;
  private String salesUser;
  private int zpstatus;
  private String yyDateB;
  private String yyDateE;
  private String pgDateB;
  private String pgDateE;
  private String inku;
  private String ckName;
  // 维修备注
  private String wxRemark;
  private String orderBy;
  private String ad;
  private String typeName;

  public String getTypeName() {
    return typeName;
  }

  public void setTypeName(String typeName) {
    this.typeName = typeName;
  }

  public String getAd() {
    return ad;
  }

  public void setAd(String ad) {
    this.ad = ad;
  }

  public String getOrderBy() {
    return orderBy;
  }

  public void setOrderBy(String orderBy) {
    this.orderBy = orderBy;
  }

  public String getWxRemark() {
    return wxRemark;
  }

  public void setWxRemark(String wxRemark) {
    this.wxRemark = wxRemark;
  }

  public String getCkName() {
    return ckName;
  }

  public void setCkName(String ckName) {
    this.ckName = ckName;
  }

  public String getInku() {
    return inku;
  }

  public void setInku(String inku) {
    this.inku = inku;
  }

  public String getYyDateB() {
    return yyDateB;
  }

  public void setYyDateB(String yyDateB) {
    this.yyDateB = yyDateB;
  }

  public String getYyDateE() {
    return yyDateE;
  }

  public void setYyDateE(String yyDateE) {
    this.yyDateE = yyDateE;
  }

  public String getPgDateB() {
    return pgDateB;
  }

  public void setPgDateB(String pgDateB) {
    this.pgDateB = pgDateB;
  }

  public String getPgDateE() {
    return pgDateE;
  }

  public void setPgDateE(String pgDateE) {
    this.pgDateE = pgDateE;
  }

  public int getZpstatus() {
    return zpstatus;
  }

  public void setZpstatus(int zpstatus) {
    this.zpstatus = zpstatus;
  }

  public int getConListId() {
    return conListId;
  }

  public void setConListId(int conListId) {
    this.conListId = conListId;
  }

  public String getAreaName() {
    return areaName;
  }

  public void setAreaName(String areaName) {
    this.areaName = areaName;
  }

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
  }

  public String getGcys() {
    return gcys;
  }

  public void setGcys(String gcys) {
    this.gcys = gcys;
  }

  public int getTrans() {
    return trans;
  }

  public void setTrans(int trans) {
    this.trans = trans;
  }

  public String getPgStatus() {
    return pgStatus;
  }

  public void setPgStatus(String pgStatus) {
    this.pgStatus = pgStatus;
  }

  public String getCompanyName() {
    return companyName;
  }

  public void setCompanyName(String companyName) {
    this.companyName = companyName;
  }

  public String getSalesUser() {
    return salesUser;
  }

  public void setSalesUser(String salesUser) {
    this.salesUser = salesUser;
  }

  public String getTcrqStr() {
    return tcrqStr;
  }

  public void setTcrqStr(String tcrqStr) {
    this.tcrqStr = tcrqStr;
  }

  public String getCreateUser() {
    return createUser;
  }

  public void setCreateUser(String createUser) {
    this.createUser = createUser;
  }

  public Date getPgDate() {
    return pgDate;
  }

  public void setPgDate(Date pgDate) {
    this.pgDate = pgDate;
  }
}