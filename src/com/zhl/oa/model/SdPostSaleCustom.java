package com.zhl.oa.model;

import java.util.List;

/**
 * @ProjectName: oa
 * @Package: com.zhl.oa.model
 * @ClassName: SdPostSaleCustom
 * @Author: zhangl
 * @Description:
 * @Date: 2021/8/20 8:48
 */
public class SdPostSaleCustom extends SdPostSale {

  private String psNoHead;

  // 权限对象
  private SdRoles sdRoles;

  // 查看权限
  private List xlrList;

  // 备注信息
  private String remark;
  // 名称串
  private String pjname;
  // 型号串
  private String pjtype;
  // 数量串
  private String count;
  // 价格串
  private String price;
  // 是否协助串
  private String isXz;
  // 挂车样式
  private String gcysName;
  // 车厢颜色
  private String cxysName;
  // 大梁颜色
  private String dlysName;
  // 状态名称
  private String statusName;
  // 变更状态名称
  private String updateStatusName;
  // 销售人员
  private String saleUser;
  // 同id
  private Integer ps;
  // 审批标识
  private Integer spStatus;
  // 登记完成人
  private String completeName;
  // 结算人
  private String checkName;
  // 制单人
  private String createUser;
  // 当前审批人
  private String dqspr;
  private String pgUser;
  private String lastStatusName;

  public String getLastStatusName() {
    return lastStatusName;
  }

  public void setLastStatusName(String lastStatusName) {
    this.lastStatusName = lastStatusName;
  }

  public String getPgUser() {
    return pgUser;
  }

  public void setPgUser(String pgUser) {
    this.pgUser = pgUser;
  }

  public String getDqspr() {
    return dqspr;
  }

  public void setDqspr(String dqspr) {
    this.dqspr = dqspr;
  }

  public String getCompleteName() {
    return completeName;
  }

  public void setCompleteName(String completeName) {
    this.completeName = completeName;
  }

  public String getCheckName() {
    return checkName;
  }

  public void setCheckName(String checkName) {
    this.checkName = checkName;
  }

  public String getCreateUser() {
    return createUser;
  }

  public void setCreateUser(String createUser) {
    this.createUser = createUser;
  }

  public List getXlrList() {
    return xlrList;
  }

  public void setXlrList(List xlrList) {
    this.xlrList = xlrList;
  }

  public Integer getSpStatus() {
    return spStatus;
  }

  public void setSpStatus(Integer spStatus) {
    this.spStatus = spStatus;
  }

  public Integer getPs() {
    return ps;
  }

  public void setPs(Integer ps) {
    this.ps = ps;
  }

  public String getUpdateStatusName() {
    return updateStatusName;
  }

  public void setUpdateStatusName(String updateStatusName) {
    this.updateStatusName = updateStatusName;
  }

  public String getSaleUser() {
    return saleUser;
  }

  public void setSaleUser(String saleUser) {
    this.saleUser = saleUser;
  }

  public SdRoles getSdRoles() {
    return sdRoles;
  }

  public void setSdRoles(SdRoles sdRoles) {
    this.sdRoles = sdRoles;
  }

  public String getStatusName() {
    return statusName;
  }

  public void setStatusName(String statusName) {
    this.statusName = statusName;
  }

  public String getDlysName() {
    return dlysName;
  }

  public void setDlysName(String dlysName) {
    this.dlysName = dlysName;
  }

  public String getGcysName() {
    return gcysName;
  }

  public void setGcysName(String gcysName) {
    this.gcysName = gcysName;
  }

  public String getCxysName() {
    return cxysName;
  }

  public void setCxysName(String cxysName) {
    this.cxysName = cxysName;
  }

  public String getIsXz() {
    return isXz;
  }

  public void setIsXz(String isXz) {
    this.isXz = isXz;
  }

  public String getRemark() {
    return remark;
  }

  public void setRemark(String remark) {
    this.remark = remark;
  }

  public String getPjname() {
    return pjname;
  }

  public void setPjname(String pjname) {
    this.pjname = pjname;
  }

  public String getPjtype() {
    return pjtype;
  }

  public void setPjtype(String pjtype) {
    this.pjtype = pjtype;
  }

  public String getCount() {
    return count;
  }

  public void setCount(String count) {
    this.count = count;
  }

  public String getPrice() {
    return price;
  }

  public void setPrice(String price) {
    this.price = price;
  }

  public String getPsNoHead() {
    return psNoHead;
  }

  public void setPsNoHead(String psNoHead) {
    this.psNoHead = psNoHead;
  }
}
