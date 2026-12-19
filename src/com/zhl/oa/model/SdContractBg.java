package com.zhl.oa.model;

import java.util.Date;

/**
 * 合同变更
 *
 * @author zhl
 * @date 2019-12-22
 */
public class SdContractBg {
  private Integer id;

  private Integer contractId;

  private Integer contListId;

  private Integer version;

  private Integer type;

  private String fqr;

  private String xsnq;

  private String xszj;

  private String zjl;

  private String ggry;

  private String scry;

  private Date sqdate;

  private Date tgdate;

  public Integer getId() {
    return id;
  }

  @Override
  public String toString() {
    return "SdContractBg{" +
            "id=" + id +
            ", contractId=" + contractId +
            ", contListId=" + contListId +
            ", version=" + version +
            ", type=" + type +
            ", fqr='" + fqr + '\'' +
            ", xsnq='" + xsnq + '\'' +
            ", xszj='" + xszj + '\'' +
            ", zjl='" + zjl + '\'' +
            ", ggry='" + ggry + '\'' +
            ", scry='" + scry + '\'' +
            ", sqdate=" + sqdate +
            ", tgdate=" + tgdate +
            '}';
  }

  public void setId(Integer id) {
    this.id = id;
  }

  public Integer getContractId() {
    return contractId;
  }

  public void setContractId(Integer contractId) {
    this.contractId = contractId;
  }

  public Integer getContListId() {
    return contListId;
  }

  public void setContListId(Integer contListId) {
    this.contListId = contListId;
  }

  public Integer getType() {
    return type;
  }

  public void setType(Integer type) {
    this.type = type;
  }

  public String getFqr() {
    return fqr;
  }

  public void setFqr(String fqr) {
    this.fqr = fqr;
  }

  public String getXsnq() {
    return xsnq;
  }

  public void setXsnq(String xsnq) {
    this.xsnq = xsnq;
  }

  public String getXszj() {
    return xszj;
  }

  public void setXszj(String xszj) {
    this.xszj = xszj;
  }

  public String getZjl() {
    return zjl;
  }

  public void setZjl(String zjl) {
    this.zjl = zjl;
  }

  public String getGgry() {
    return ggry;
  }

  public void setGgry(String ggry) {
    this.ggry = ggry;
  }

  public String getScry() {
    return scry;
  }

  public void setScry(String scry) {
    this.scry = scry;
  }

  public Date getSqdate() {
    return sqdate;
  }

  public void setSqdate(Date sqdate) {
    this.sqdate = sqdate;
  }

  public Date getTgdate() {
    return tgdate;
  }

  public void setTgdate(Date tgdate) {
    this.tgdate = tgdate;
  }

  public Integer getVersion() {
    return version;
  }

  public void setVersion(Integer version) {
    this.version = version;
  }
}