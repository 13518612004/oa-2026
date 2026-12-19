package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 预收使用
 */
public class SdYssyCustom extends SdYssy {

  // 银行账号
  private String bank;

  // 账号类型
  private int type1;

  // 原定金标识
  private Integer ydjFlag;

  // 预收到账日期
  private Date indate;

  // 预收使用明细id
  private Integer ylid;

  // 记账状态
  private Integer isuse;

  // 合同listId
  private Integer conListId;

  // 使用明细money
  private BigDecimal detailMoney;

  // 定金合计
  private BigDecimal dj;

  // 已选定金（**-**，**-**）
  private String yxdj;

  // 区域名称
  private String areaName;

  // 合同编号
  private String contractNo;

  // 预收使用提报人
  private String ysUser;

  // 客户
  private String companyName;

  // 转账人
  private String zzr;

  public String getBank() {
    return bank;
  }

  public void setBank(String bank) {
    this.bank = bank;
  }

  public Integer getYdjFlag() {
    return ydjFlag;
  }

  public void setYdjFlag(Integer ydjFlag) {
    this.ydjFlag = ydjFlag;
  }

  public Date getIndate() {
    return indate;
  }

  public void setIndate(Date indate) {
    this.indate = indate;
  }

  public BigDecimal getDj() {
    return dj;
  }

  public void setDj(BigDecimal dj) {
    this.dj = dj;
  }

  public String getYxdj() {
    return yxdj;
  }

  public void setYxdj(String yxdj) {
    this.yxdj = yxdj;
  }

  public String getCompanyName() {
    return companyName;
  }

  public void setCompanyName(String companyName) {
    this.companyName = companyName;
  }

  public String getZzr() {
    return zzr;
  }

  public void setZzr(String zzr) {
    this.zzr = zzr;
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

  public String getYsUser() {
    return ysUser;
  }

  public void setYsUser(String ysUser) {
    this.ysUser = ysUser;
  }

  public Integer getYlid() {
    return ylid;
  }

  public void setYlid(Integer ylid) {
    this.ylid = ylid;
  }

  public Integer getIsuse() {
    return isuse;
  }

  public void setIsuse(Integer isuse) {
    this.isuse = isuse;
  }

  public BigDecimal getDetailMoney() {
    return detailMoney;
  }

  public void setDetailMoney(BigDecimal detailMoney) {
    this.detailMoney = detailMoney;
  }

  public Integer getConListId() {
    return conListId;
  }

  public void setConListId(Integer conListId) {
    this.conListId = conListId;
  }

  @Override
  public String toString() {
    return "SdYssyCustom{" +
            "dj=" + dj +
            ", yxdj='" + yxdj + '\'' +
            ", areaName='" + areaName + '\'' +
            ", contractNo='" + contractNo + '\'' +
            ", ysUser='" + ysUser + '\'' +
            ", company='" + companyName + '\'' +
            ", zzr='" + zzr + '\'' +
            '}';
  }

  public int getType1() {
    return type1;
  }

  public void setType1(int type1) {
    this.type1 = type1;
  }
}