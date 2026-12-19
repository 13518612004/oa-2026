package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.List;

/**
 * 预收Custom
 *
 * @author zhanglong
 * @date 2020-03-15
 */
public class SdYsCustom extends SdYs {

  // 结算状态
  private Integer js;
  private String idStr;

  // 调车id
  private Integer switchId;

  // 到账日期
  private String indateStr;
  // 上传的图片
  private String images;
  // 提报人
  private String createUser;
  // 账号名称
  private String bankName;
  // 客户名称
  private String companyName;
  // 用户权限
  private String role;
  // 用户权限ids
  private List<String> roleIds;
  // 审核人
  private String spName;
  // 审批结果
  private String spjg;
  // 主题for query
  private String titleQ;
  // 转账人for query
  private String zzrQ;
  // 到账日期开始 20201026
  private String indateBegin;
  // 到账日期结束 20201026
  private String indateEnd;
  // 是否有可用余额
  private String isKy;

  private int contractId;
  private BigDecimal dzmoney;
  private BigDecimal kymoney;
  private BigDecimal htdj;
  private BigDecimal djmx;
  private String contractNo;
  /**
   * 20220125 add
   */
  private String[] jzIds;

  private String ywDateBegin;
  private String ywDateEnd;
  private BigDecimal dj;
  private BigDecimal syMoney;
  private BigDecimal rzMoney;
  private String wxRemark;

  public String getWxRemark() {
    return wxRemark;
  }

  public void setWxRemark(String wxRemark) {
    this.wxRemark = wxRemark;
  }

  public BigDecimal getDj() {
    return dj;
  }

  public void setDj(BigDecimal dj) {
    this.dj = dj;
  }

  public BigDecimal getSyMoney() {
    return syMoney;
  }

  public void setSyMoney(BigDecimal syMoney) {
    this.syMoney = syMoney;
  }

  public BigDecimal getRzMoney() {
    return rzMoney;
  }

  public void setRzMoney(BigDecimal rzMoney) {
    this.rzMoney = rzMoney;
  }

  public String getYwDateBegin() {
    return ywDateBegin;
  }

  public void setYwDateBegin(String ywDateBegin) {
    this.ywDateBegin = ywDateBegin;
  }

  public String getYwDateEnd() {
    return ywDateEnd;
  }

  public void setYwDateEnd(String ywDateEnd) {
    this.ywDateEnd = ywDateEnd;
  }

  public String[] getJzIds() {
    return jzIds;
  }

  public void setJzIds(String[] jzIds) {
    this.jzIds = jzIds;
  }

  private int ysStatus; // 20220117 add

  public int getYsStatus() {
    return ysStatus;
  }

  public void setYsStatus(int ysStatus) {
    this.ysStatus = ysStatus;
  }

  public int getContractId() {
    return contractId;
  }

  public void setContractId(int contractId) {
    this.contractId = contractId;
  }

  public BigDecimal getDzmoney() {
    return dzmoney;
  }

  public void setDzmoney(BigDecimal dzmoney) {
    this.dzmoney = dzmoney;
  }

  @Override
  public BigDecimal getKymoney() {
    return kymoney;
  }

  @Override
  public void setKymoney(BigDecimal kymoney) {
    this.kymoney = kymoney;
  }

  public BigDecimal getHtdj() {
    return htdj;
  }

  public void setHtdj(BigDecimal htdj) {
    this.htdj = htdj;
  }

  public BigDecimal getDjmx() {
    return djmx;
  }

  public void setDjmx(BigDecimal djmx) {
    this.djmx = djmx;
  }

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
  }

  public String getIsKy() {
    return isKy;
  }

  public void setIsKy(String isKy) {
    this.isKy = isKy;
  }

  public String getIndateBegin() {
    return indateBegin;
  }

  public void setIndateBegin(String indateBegin) {
    this.indateBegin = indateBegin;
  }

  public String getIndateEnd() {
    return indateEnd;
  }

  public void setIndateEnd(String indateEnd) {
    this.indateEnd = indateEnd;
  }

  public Integer getSwitchId() {
    return switchId;
  }

  public void setSwitchId(Integer switchId) {
    this.switchId = switchId;
  }

  public String getTitleQ() {
    return titleQ;
  }

  public void setTitleQ(String titleQ) {
    this.titleQ = titleQ;
  }

  public String getZzrQ() {
    return zzrQ;
  }

  public void setZzrQ(String zzrQ) {
    this.zzrQ = zzrQ;
  }

  public String getSpjg() {
    return spjg;
  }

  public void setSpjg(String spjg) {
    this.spjg = spjg;
  }

  public String getSpName() {
    return spName;
  }

  public void setSpName(String spName) {
    this.spName = spName;
  }

  public String getRole() {
    return role;
  }

  public void setRole(String role) {
    this.role = role;
  }

  public String getCreateUser() {
    return createUser;
  }

  public void setCreateUser(String createUser) {
    this.createUser = createUser;
  }

  public String getBankName() {
    return bankName;
  }

  public void setBankName(String bankName) {
    this.bankName = bankName;
  }

  public String getCompanyName() {
    return companyName;
  }

  public void setCompanyName(String companyName) {
    this.companyName = companyName;
  }

  public String getImages() {
    return images;
  }

  public void setImages(String images) {
    this.images = images;
  }

  public String getIndateStr() {
    return indateStr;
  }

  public void setIndateStr(String indateStr) {
    this.indateStr = indateStr;
  }

  public List<String> getRoleIds() {
    return roleIds;
  }

  public void setRoleIds(List<String> roleIds) {
    this.roleIds = roleIds;
  }

  public Integer getJs() {
    return js;
  }

  public void setJs(Integer js) {
    this.js = js;
  }

  public String getIdStr() {
    return idStr;
  }

  public void setIdStr(String idStr) {
    this.idStr = idStr;
  }

  @Override
  public String toString() {
    return "SdYsCustom{" +
            "js=" + js +
            "switchId=" + switchId +
            ", indateStr='" + indateStr + '\'' +
            ", images='" + images + '\'' +
            ", createUser='" + createUser + '\'' +
            ", bankName='" + bankName + '\'' +
            ", companyName='" + companyName + '\'' +
            ", role='" + role + '\'' +
            ", roleIds=" + roleIds +
            ", spName='" + spName + '\'' +
            ", spjg='" + spjg + '\'' +
            ", titleQ='" + titleQ + '\'' +
            ", zzrQ='" + zzrQ + '\'' +
            ", indateBegin='" + indateBegin + '\'' +
            ", indateEnd='" + indateEnd + '\'' +
            ", isKy='" + isKy + '\'' +
            ", contractId=" + contractId +
            ", dzmoney=" + dzmoney +
            ", kymoney=" + kymoney +
            ", htdj=" + htdj +
            ", djmx=" + djmx +
            ", contractNo='" + contractNo + '\'' +
            '}';
  }
}