package com.zhl.oa.model;

public class SdJsdetailCustom extends SdJsdetail {
  private String idStr;
  private String contractNo;
  private String contractIdStr;
  private String useMoney;
  private String title;
  private String status;
  private Integer wj;
  private Integer jsType;
  private String taxAmount;

  public Integer getJsType() {
    return jsType;
  }

  public void setJsType(Integer jsType) {
    this.jsType = jsType;
  }

  private SdContractListCustom contractList;

  public Integer getWj() {
    return wj;
  }

  public void setWj(Integer wj) {
    this.wj = wj;
  }

  public String getIdStr() {
    return idStr;
  }

  public void setIdStr(String idStr) {
    this.idStr = idStr;
  }

  public SdContractListCustom getContractList() {
    return contractList;
  }

  public void setContractList(SdContractListCustom contractList) {
    this.contractList = contractList;
  }

  public String getTitle() {
    return title;
  }

  public void setTitle(String title) {
    this.title = title;
  }

  public String getStatus() {
    return status;
  }

  public void setStatus(String status) {
    this.status = status;
  }

  public String getTaxAmount() {
    return taxAmount;
  }

  public void setTaxAmount(String taxAmount) {
    this.taxAmount = taxAmount;
  }

  public String getUseMoney() {
    return useMoney;
  }

  public void setUseMoney(String useMoney) {
    this.useMoney = useMoney;
  }

  public String getContractIdStr() {
    return contractIdStr;
  }

  public void setContractIdStr(String contractIdStr) {
    this.contractIdStr = contractIdStr;
  }

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
  }
}
