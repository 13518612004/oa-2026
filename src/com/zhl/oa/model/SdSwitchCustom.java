package com.zhl.oa.model;

import java.util.List;

/**
 * @ClassName SdSwitchCustom
 * @Description 调车
 * @Author zhangl
 * @Date 2020/4/19
 * @Version 1.0
 **/
public class SdSwitchCustom extends SdSwitch {

  private String oldAreaName;
  private String newAreaName;
  private String oldCompanyName;
  private String newCompanyName;
  private String oldPersonName;
  private String newPersonName;
  private String createName;
  private String updateName;
  private double priceNum;

  // 合同号
  private String contractNo;

  // 调车人
  private String name;

  // 已选定金
  private String yxdj;

  // 权限范围
  private List<String> roles;

  // 审批日期起始
  private String bSpdate;
  // 审批日期结束
  private String eSpdate;

  public String getOldAreaName() {
    return oldAreaName;
  }

  public void setOldAreaName(String oldAreaName) {
    this.oldAreaName = oldAreaName;
  }

  public String getNewAreaName() {
    return newAreaName;
  }

  public void setNewAreaName(String newAreaName) {
    this.newAreaName = newAreaName;
  }

  public String getOldCompanyName() {
    return oldCompanyName;
  }

  public void setOldCompanyName(String oldCompanyName) {
    this.oldCompanyName = oldCompanyName;
  }

  public String getNewCompanyName() {
    return newCompanyName;
  }

  public void setNewCompanyName(String newCompanyName) {
    this.newCompanyName = newCompanyName;
  }

  public String getOldPersonName() {
    return oldPersonName;
  }

  public void setOldPersonName(String oldPersonName) {
    this.oldPersonName = oldPersonName;
  }

  public String getNewPersonName() {
    return newPersonName;
  }

  public void setNewPersonName(String newPersonName) {
    this.newPersonName = newPersonName;
  }

  public String getCreateName() {
    return createName;
  }

  public void setCreateName(String createName) {
    this.createName = createName;
  }

  public String getUpdateName() {
    return updateName;
  }

  public void setUpdateName(String updateName) {
    this.updateName = updateName;
  }

  public String getName() {
    return name;
  }

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
  }

  public void setName(String name) {
    this.name = name;
  }

  public List<String> getRoles() {
    return roles;
  }

  public void setRoles(List<String> roles) {
    this.roles = roles;
  }

  public String getYxdj() {
    return yxdj;
  }

  public void setYxdj(String yxdj) {
    this.yxdj = yxdj;
  }

  public String getbSpdate() {
    return bSpdate;
  }

  public void setbSpdate(String bSpdate) {
    this.bSpdate = bSpdate;
  }

  public String geteSpdate() {
    return eSpdate;
  }

  public void seteSpdate(String eSpdate) {
    this.eSpdate = eSpdate;
  }

  public double getPriceNum() {
    return priceNum;
  }

  public void setPriceNum(double priceNum) {
    this.priceNum = priceNum;
  }
}
