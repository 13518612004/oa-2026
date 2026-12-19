package com.zhl.oa.model;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2024-01-07
 */
public class SdShpgdCustom extends SdShpgd {

  private String createUser;
  private String contractNo;
  private String psNo;
  private String address;
  private String ggxx;
  private String gcys;
  private String cxys;
  private String dlys;
  private String UpdateUser;
  private String sysDate;

  public String getSysDate() {
    return sysDate;
  }

  public void setSysDate(String sysDate) {
    this.sysDate = sysDate;
  }

  public String getUpdateUser() {
    return UpdateUser;
  }

  public void setUpdateUser(String updateUser) {
    UpdateUser = updateUser;
  }

  public String getGgxx() {
    return ggxx;
  }

  public void setGgxx(String ggxx) {
    this.ggxx = ggxx;
  }

  public String getGcys() {
    return gcys;
  }

  public void setGcys(String gcys) {
    this.gcys = gcys;
  }

  public String getCxys() {
    return cxys;
  }

  public void setCxys(String cxys) {
    this.cxys = cxys;
  }

  public String getDlys() {
    return dlys;
  }

  public void setDlys(String dlys) {
    this.dlys = dlys;
  }

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
  }

  public String getPsNo() {
    return psNo;
  }

  public void setPsNo(String psNo) {
    this.psNo = psNo;
  }

  public String getAddress() {
    return address;
  }

  public void setAddress(String address) {
    this.address = address;
  }

  public String getCreateUser() {
    return createUser;
  }

  public void setCreateUser(String createUser) {
    this.createUser = createUser;
  }
}