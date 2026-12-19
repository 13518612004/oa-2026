package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 *
 * @autho zhanglong
 *
 * @date 2020-04-19
 */
public class SdSwitch {
  private Integer id;

  private Integer contractId;

  private Integer oldArea;

  private Integer newArea;

  private Integer oldCompany;

  private Integer newCompany;

  private Integer oldPerson;

  private Integer newPerson;

  private String oldKhmc;

  private String newKhmc;

  private String oldTel;

  private String newTel;

  private BigDecimal oldDj;

  private BigDecimal newDj;

  private String oldFl;

  private String newFl;

  private String oldGrfl;

  private String newGrfl;

  private String oldYearmonth;

  private String newYearmonth;

  private Integer oldSaleUid;

  private Integer newSaleUid;

  private Integer lastTcstatus;

  private Integer lastSalesStatus;

  private String bz;

  private Integer type;

  private Integer status;

  private Integer version;

  private Integer spUid;

  private String spbz;

  private Date spDate;

  private Integer createUid;

  private Date createDate;

  private Integer updateUid;

  private Date updateDate;

  public Integer getId() {
    return id;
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

  public Integer getOldArea() {
    return oldArea;
  }

  public void setOldArea(Integer oldArea) {
    this.oldArea = oldArea;
  }

  public Integer getNewArea() {
    return newArea;
  }

  public void setNewArea(Integer newArea) {
    this.newArea = newArea;
  }

  public Integer getOldCompany() {
    return oldCompany;
  }

  public void setOldCompany(Integer oldCompany) {
    this.oldCompany = oldCompany;
  }

  public Integer getNewCompany() {
    return newCompany;
  }

  public void setNewCompany(Integer newCompany) {
    this.newCompany = newCompany;
  }

  public Integer getOldPerson() {
    return oldPerson;
  }

  public void setOldPerson(Integer oldPerson) {
    this.oldPerson = oldPerson;
  }

  public Integer getNewPerson() {
    return newPerson;
  }

  public void setNewPerson(Integer newPerson) {
    this.newPerson = newPerson;
  }

  public String getOldKhmc() {
    return oldKhmc;
  }

  public void setOldKhmc(String oldKhmc) {
    this.oldKhmc = oldKhmc == null ? null : oldKhmc.trim();
  }

  public String getNewKhmc() {
    return newKhmc;
  }

  public void setNewKhmc(String newKhmc) {
    this.newKhmc = newKhmc == null ? null : newKhmc.trim();
  }

  public String getOldTel() {
    return oldTel;
  }

  public void setOldTel(String oldTel) {
    this.oldTel = oldTel == null ? null : oldTel.trim();
  }

  public String getNewTel() {
    return newTel;
  }

  public void setNewTel(String newTel) {
    this.newTel = newTel == null ? null : newTel.trim();
  }

  public BigDecimal getOldDj() {
    return oldDj;
  }

  public void setOldDj(BigDecimal oldDj) {
    this.oldDj = oldDj;
  }

  public BigDecimal getNewDj() {
    return newDj;
  }

  public void setNewDj(BigDecimal newDj) {
    this.newDj = newDj;
  }

  public String getOldFl() {
    return oldFl;
  }

  public void setOldFl(String oldFl) {
    this.oldFl = oldFl == null ? null : oldFl.trim();
  }

  public String getNewFl() {
    return newFl;
  }

  public void setNewFl(String newFl) {
    this.newFl = newFl == null ? null : newFl.trim();
  }

  public String getOldYearmonth() {
    return oldYearmonth;
  }

  public void setOldYearmonth(String oldYearmonth) {
    this.oldYearmonth = oldYearmonth == null ? null : oldYearmonth.trim();
  }

  public String getNewYearmonth() {
    return newYearmonth;
  }

  public void setNewYearmonth(String newYearmonth) {
    this.newYearmonth = newYearmonth == null ? null : newYearmonth.trim();
  }

  public Integer getOldSaleUid() {
    return oldSaleUid;
  }

  public void setOldSaleUid(Integer oldSaleUid) {
    this.oldSaleUid = oldSaleUid;
  }

  public Integer getNewSaleUid() {
    return newSaleUid;
  }

  public void setNewSaleUid(Integer newSaleUid) {
    this.newSaleUid = newSaleUid;
  }

  public Integer getLastTcstatus() {
    return lastTcstatus;
  }

  public void setLastTcstatus(Integer lastTcstatus) {
    this.lastTcstatus = lastTcstatus;
  }

  public String getBz() {
    return bz;
  }

  public void setBz(String bz) {
    this.bz = bz == null ? null : bz.trim();
  }

  public Integer getType() {
    return type;
  }

  public void setType(Integer type) {
    this.type = type;
  }

  public Integer getStatus() {
    return status;
  }

  public void setStatus(Integer status) {
    this.status = status;
  }

  public Integer getVersion() {
    return version;
  }

  public void setVersion(Integer version) {
    this.version = version;
  }

  public Integer getSpUid() {
    return spUid;
  }

  public void setSpUid(Integer spUid) {
    this.spUid = spUid;
  }

  public String getSpbz() {
    return spbz;
  }

  public void setSpbz(String spbz) {
    this.spbz = spbz == null ? null : spbz.trim();
  }

  public Date getSpDate() {
    return spDate;
  }

  public void setSpDate(Date spDate) {
    this.spDate = spDate;
  }

  public Integer getCreateUid() {
    return createUid;
  }

  public void setCreateUid(Integer createUid) {
    this.createUid = createUid;
  }

  public Date getCreateDate() {
    return createDate;
  }

  public void setCreateDate(Date createDate) {
    this.createDate = createDate;
  }

  public Integer getUpdateUid() {
    return updateUid;
  }

  public void setUpdateUid(Integer updateUid) {
    this.updateUid = updateUid;
  }

  public Date getUpdateDate() {
    return updateDate;
  }

  public void setUpdateDate(Date updateDate) {
    this.updateDate = updateDate;
  }

  public String getOldGrfl() {
    return oldGrfl;
  }

  public void setOldGrfl(String oldGrfl) {
    this.oldGrfl = oldGrfl;
  }

  public String getNewGrfl() {
    return newGrfl;
  }

  public void setNewGrfl(String newGrfl) {
    this.newGrfl = newGrfl;
  }

  public Integer getLastSalesStatus() {
    return lastSalesStatus;
  }

  public void setLastSalesStatus(Integer lastSalesStatus) {
    this.lastSalesStatus = lastSalesStatus;
  }
}