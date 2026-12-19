package com.zhl.oa.model;

import java.math.BigDecimal;

/**
 * null
 * 
 * @author zhanglong
 * 
 * @date 2026-08-31
 */
public class InvoiceApplyCustom extends InvoiceApply {

  private String idStr;
  private String contractNo;
  private String customer;
  private String createUser;
  private String roles;
  private int trans;
  private BigDecimal cjj;
  private BigDecimal dj;


  public String getIdStr() {
    return idStr;
  }

  public void setIdStr(String idStr) {
    this.idStr = idStr;
  }

  public BigDecimal getCjj() {
    return cjj;
  }

  public void setCjj(BigDecimal cjj) {
    this.cjj = cjj;
  }

  public BigDecimal getDj() {
    return dj;
  }

  public void setDj(BigDecimal dj) {
    this.dj = dj;
  }

  public int getTrans() {
    return trans;
  }

  public void setTrans(int trans) {
    this.trans = trans;
  }

  // 审核阶段名称
  private String checkStep;
  private String pname;

  public String getPname() {
    return pname;
  }

  public void setPname(String pname) {
    this.pname = pname;
  }

  public String getCheckStep() {
    return checkStep;
  }

  public void setCheckStep(String checkStep) {
    this.checkStep = checkStep;
  }

  public String getRoles() {
    return roles;
  }

  public void setRoles(String roles) {
    this.roles = roles;
  }

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
  }

  public String getCustomer() {
    return customer;
  }

  public void setCustomer(String customer) {
    this.customer = customer;
  }

  public String getCreateUser() {
    return createUser;
  }

  public void setCreateUser(String createUser) {
    this.createUser = createUser;
  }
}