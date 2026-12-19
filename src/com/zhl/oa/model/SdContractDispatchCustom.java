package com.zhl.oa.model;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2024-04-01
 */
public class SdContractDispatchCustom extends SdContractDispatch {

  // 生产编号
  private String prodNo;
  // 制单人
  private String zdUser;
  // 符合人
  private String fhUser;

  private Integer batchCount;
  private Integer batchId;
  private Integer conLstatus;

  public Integer getConLstatus() {
    return conLstatus;
  }

  public void setConLstatus(Integer conLstatus) {
    this.conLstatus = conLstatus;
  }

  public Integer getBatchId() {
    return batchId;
  }

  public void setBatchId(Integer batchId) {
    this.batchId = batchId;
  }

  public Integer getBatchCount() {
    return batchCount;
  }

  public void setBatchCount(Integer batchCount) {
    this.batchCount = batchCount;
  }

  public String getFhUser() {
    return fhUser;
  }

  public void setFhUser(String fhUser) {
    this.fhUser = fhUser;
  }

  public String getProdNo() {
    return prodNo;
  }

  public void setProdNo(String prodNo) {
    this.prodNo = prodNo;
  }

  public String getZdUser() {
    return zdUser;
  }

  public void setZdUser(String zdUser) {
    this.zdUser = zdUser;
  }
}