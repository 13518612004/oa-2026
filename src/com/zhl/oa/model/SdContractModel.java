package com.zhl.oa.model;

/**
 * 用户查看合同列表的数据回传
 */
public class SdContractModel {

  private int contractId;
  private int conListId;
  private int type;
  private int status;
  private int cstatus;
  private int typeId;
  private int companyId;
  private int trans;
  private int salesStatus;
  private int version;
  private int qualityJd;
  private int finalQuality;
  private String person;
  private String gcysName;
  private String contractNo;
  private String conNo;

  public String getConNo() {
    return conNo;
  }

  public void setConNo(String conNo) {
    this.conNo = conNo;
  }

  public int getQualityJd() {
    return qualityJd;
  }

  public void setQualityJd(int qualityJd) {
    this.qualityJd = qualityJd;
  }

  public int getFinalQuality() {
    return finalQuality;
  }

  public void setFinalQuality(int finalQuality) {
    this.finalQuality = finalQuality;
  }

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
  }

  public int getContractId() {
    return contractId;
  }

  public void setContractId(int contractId) {
    this.contractId = contractId;
  }

  public int getConListId() {
    return conListId;
  }

  public void setConListId(int conListId) {
    this.conListId = conListId;
  }

  public int getType() {
    return type;
  }

  public void setType(int type) {
    this.type = type;
  }

  public int getStatus() {
    return status;
  }

  public void setStatus(int status) {
    this.status = status;
  }

  public int getCstatus() {
    return cstatus;
  }

  public void setCstatus(int cstatus) {
    this.cstatus = cstatus;
  }

  public int getTypeId() {
    return typeId;
  }

  public void setTypeId(int typeId) {
    this.typeId = typeId;
  }

  public int getCompanyId() {
    return companyId;
  }

  public void setCompanyId(int companyId) {
    this.companyId = companyId;
  }

  public int getTrans() {
    return trans;
  }

  public void setTrans(int trans) {
    this.trans = trans;
  }

  public int getSalesStatus() {
    return salesStatus;
  }

  public void setSalesStatus(int salesStatus) {
    this.salesStatus = salesStatus;
  }

  public int getVersion() {
    return version;
  }

  public void setVersion(int version) {
    this.version = version;
  }

  public String getPerson() {
    return person;
  }

  public void setPerson(String person) {
    this.person = person;
  }

  public String getGcysName() {
    return gcysName;
  }

  public void setGcysName(String gcysName) {
    this.gcysName = gcysName;
  }
}
